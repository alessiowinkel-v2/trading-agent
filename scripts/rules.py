#!/usr/bin/env python3
"""Rule amendments - the ONLY way the agent changes its own rules.

The agent may tune the strategy, but never by editing a file by hand: every change goes
through this script, which checks hard limits, rate limits and the evidence fields, edits
the file, records the change in memory/RULES.json + memory/RULES-CHANGELOG.md and tells
the user. The hard limits live HERE (scripts/ is not committed by routines), so the agent
cannot amend its way past them.

  python3 scripts/rules.py status                        tunable params + limits, drift, reviews due
  python3 scripts/rules.py check                         exit 0 if every param is inside its hard limits
  python3 scripts/rules.py set PARAM VALUE --evidence "..." --expect "..." [--review-days 14]
  python3 scripts/rules.py keep ID --note "..."          close a review: the change stays
  python3 scripts/rules.py revert ID --reason "..."      close a review: restore the old value
  python3 scripts/rules.py watchlist add SYM SECTOR_ETF "Name" --evidence "..."
  python3 scripts/rules.py watchlist remove SYM --evidence "..."
  python3 scripts/rules.py event add YYYY-MM-DD FOMC|CPI|NFP --source "..."
  python3 scripts/rules.py adopt --reason "..."          USER: log a hand edit of the params block

Agent amendments are only accepted between Friday's close and Monday's open (the weekly
review), on a paper account, and while memory/RULES-FROZEN.flag does not exist.
Exit 0 = done. Exit 3 = REFUSED (the message says why; a refusal is final, never work around it).
"""

import argparse
import datetime as dt
import hashlib
import json
import os
import re
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import tlib  # noqa: E402

RULES_JSON = os.path.join(tlib.MEM, "RULES.json")
CHANGELOG = os.path.join(tlib.MEM, "RULES-CHANGELOG.md")
STRATEGY = os.path.join(tlib.MEM, "TRADING-STRATEGY.md")
WATCHLIST = os.path.join(tlib.MEM, "WATCHLIST.md")
EVENTS = os.path.join(tlib.MEM, "EVENTS.md")
FROZEN = os.path.join(tlib.MEM, "RULES-FROZEN.flag")

# ---------------------------------------------------------------- hard limits
# name: (lowest, highest, largest single step, "int"|"num"). The agent may move a value
# inside [lowest, highest] by at most one step per amendment. Only the user edits this table.
TUNABLE = {
    "core_target_base": (0.60, 0.85, 0.05, "num"),
    "core_target_min": (0.40, 0.70, 0.05, "num"),
    "core_target_max": (0.70, 0.90, 0.05, "num"),
    "core_band": (0.02, 0.10, 0.02, "num"),
    "core_riskoff_target": (0.20, 0.60, 0.10, "num"),
    "core_fill_idle": (0, 1, 1, "int"),
    "regime_confirm_days": (2, 10, 2, "int"),
    "sat_max_positions": (0, 4, 1, "int"),
    "sat_max_positions_riskoff": (0, 3, 1, "int"),
    "sat_max_pct": (0.10, 0.20, 0.03, "num"),
    "sat_min_pct": (0.05, 0.12, 0.02, "num"),
    "sat_total_max": (0.20, 0.45, 0.05, "num"),
    "sat_sector_max_positions": (1, 3, 1, "int"),
    "sat_sector_max_pct": (0.15, 0.35, 0.05, "num"),
    "sat_price_max_pct": (0.10, 0.20, 0.03, "num"),
    "entries_per_day": (1, 3, 1, "int"),
    "entries_per_week": (1, 5, 1, "int"),
    "min_adv_usd": (20000000, 200000000, 25000000, "int"),
    "chase_r5_max": (0.08, 0.25, 0.05, "num"),
    "chase_atr_mult": (1.0, 3.0, 0.5, "num"),
    "sector_rank_max": (3, 11, 2, "int"),
    "rs63_override": (0.0, 0.15, 0.03, "num"),
    "stop_min": (0.04, 0.10, 0.01, "num"),
    "stop_max": (0.07, 0.15, 0.02, "num"),
    "stop_atr_mult": (1.0, 3.5, 0.5, "num"),
    "reward_risk_min": (1.0, 3.0, 0.5, "num"),
    "earnings_buffer_days": (2, 10, 2, "int"),
    "max_spread": (0.003, 0.02, 0.005, "num"),
    "max_ref_deviation": (0.01, 0.05, 0.01, "num"),
    "ks11_loss_streak": (2, 5, 1, "int"),
    "ks11_cooldown_days": (2, 10, 2, "int"),
    "ks11_min_loss": (0.0, 0.05, 0.01, "num"),
    "sector_loss_streak": (2, 4, 1, "int"),
    "sector_cooldown_days": (3, 20, 5, "int"),
}
# Safety limits: the agent may only make these STRICTER. name: (direction, hard end, step, type)
TIGHTEN_ONLY = {
    "ks1_daily_dd": ("down", 0.015, 0.01, "num"),
    "ks2_weekly_dd": ("down", 0.03, 0.02, "num"),
    "ks3_total_dd": ("down", 0.08, 0.03, "num"),
    "ks4_position_max": ("down", 0.12, 0.03, "num"),
    "pdt_max_daytrades": ("down", 0, 1, "int"),
    "cash_min": ("up", 0.15, 0.03, "num"),
}
# Loosest value a tighten-only param may ever hold (checked on every run by KS-12).
TIGHTEN_CEILING = {"ks1_daily_dd": 0.03, "ks2_weekly_dd": 0.07, "ks3_total_dd": 0.15, "ks4_position_max": 0.20,
                   "pdt_max_daytrades": 1, "cash_min": 0.05}
# User only: the agent never moves its own goalposts or its identity checks.
LOCKED = {
    "core_symbol": "the core instrument is the user's choice",
    "deploy_floor": "health metric the agent is graded on",
    "deploy_floor_riskoff": "health metric the agent is graded on",
    "ks3_core_target": "what a KS-3 halt sells down to",
    "ks9_equity_low": "account identity check",
    "ks9_equity_high": "account identity check",
}
MAX_PARAM_CHANGES_PER_WEEK = 2
PARAM_COOLDOWN_DAYS = 14
MAX_WATCHLIST_CHANGES_30D = 5
MIN_EVIDENCE, MIN_EXPECT = 40, 20
LEVERAGED = re.compile(r"\b(2x|3x|-1x|ultra|ultrapro|leveraged|inverse|short|bear|bull 3)\b", re.I)
LEVERAGED_TICKERS = {"TQQQ", "SQQQ", "QLD", "QID", "SSO", "SDS", "SPXL", "SPXS", "SPXU", "UPRO", "SOXL", "SOXS",
                     "TNA", "TZA", "UVXY", "SVXY", "VXX", "TECL", "TECS", "FAS", "FAZ", "LABU", "LABD", "SH", "PSQ"}


class Refused(Exception):
    pass


# ------------------------------------------------------------------- helpers
def fmt(v, typ):
    if typ == "int":
        return str(int(round(float(v))))
    return ("%.4f" % float(v)).rstrip("0").rstrip(".")


def spec(name):
    """(lowest, highest, step, type) for a tunable or tighten-only param, else None."""
    if name in TUNABLE:
        return TUNABLE[name]
    if name in TIGHTEN_ONLY:
        direction, end, step, typ = TIGHTEN_ONLY[name]
        ceil = TIGHTEN_CEILING[name]
        return (min(end, ceil), max(end, ceil), step, typ)
    return None


def params_hash(P=None):
    P = P if P is not None else tlib.params()
    canon = "\n".join("%s=%s" % (k, ("%.6f" % v) if isinstance(v, float) else v) for k, v in sorted(P.items()))
    return hashlib.sha256(canon.encode()).hexdigest()[:16]


def violations(P):
    """Every way the params block breaks a hard limit. Empty list = safe to trade on."""
    out = []
    for name in list(TUNABLE) + list(TIGHTEN_ONLY):
        lo, hi, _, typ = spec(name)
        v = P.get(name)
        if not isinstance(v, float):
            out.append("%s is missing or not a number" % name)
        elif v < lo - 1e-9 or v > hi + 1e-9:
            out.append("%s=%s outside hard limits %s..%s" % (name, fmt(v, typ), fmt(lo, typ), fmt(hi, typ)))
        elif typ == "int" and abs(v - round(v)) > 1e-9:
            out.append("%s=%s must be a whole number" % (name, v))
    for name in LOCKED:
        if name not in P:
            out.append("%s is missing" % name)
    if out:
        return out
    g = P.get
    rel = [
        (g("core_target_min") <= g("core_target_base") <= g("core_target_max"), "core_target_min <= core_target_base <= core_target_max"),
        (g("ks3_core_target") <= g("core_riskoff_target") <= g("core_target_max"), "ks3_core_target <= core_riskoff_target <= core_target_max"),
        (g("sat_min_pct") < g("sat_max_pct") <= g("ks4_position_max"), "sat_min_pct < sat_max_pct <= ks4_position_max"),
        (g("sat_max_pct") <= g("sat_total_max"), "sat_max_pct <= sat_total_max"),
        (g("sat_price_max_pct") <= g("ks4_position_max"), "sat_price_max_pct <= ks4_position_max"),
        (g("core_target_min") + g("sat_total_max") + g("cash_min") <= 1 + 1e-9, "core_target_min + sat_total_max + cash_min <= 100%"),
        (g("stop_min") <= g("stop_max"), "stop_min <= stop_max"),
        (g("sat_max_positions_riskoff") <= g("sat_max_positions"), "sat_max_positions_riskoff <= sat_max_positions"),
        (g("entries_per_day") <= g("entries_per_week"), "entries_per_day <= entries_per_week"),
        (g("deploy_floor_riskoff") <= g("deploy_floor"), "deploy_floor_riskoff <= deploy_floor"),
    ]
    return ["relation broken: " + msg for ok, msg in rel if not ok]


def load():
    if not os.path.exists(RULES_JSON):
        return {"version": 1, "params_hash": None, "amendments": []}
    with open(RULES_JSON, encoding="utf-8") as f:
        return json.load(f)


def drift(R=None):
    """Reason text if the params block differs from the last logged state, else ''."""
    R = R if R is not None else load()
    if not R.get("params_hash"):
        return "memory/RULES.json has no baseline yet (run: python3 scripts/rules.py adopt --reason ...)"
    if R["params_hash"] != params_hash():
        return "params block was edited outside scripts/rules.py (run: python3 scripts/rules.py adopt --reason ...)"
    return ""


def mode():
    return "PAPER" if "paper-api" in os.environ.get("ALPACA_ENDPOINT", "paper-api") else "LIVE"


def in_window(now_et):
    """Friday 16:00 ET -> Monday 09:00 ET: the weekly review, market closed."""
    wd, hm = now_et.weekday(), now_et.hour * 60 + now_et.minute
    return (wd == 4 and hm >= 16 * 60) or wd in (5, 6) or (wd == 0 and hm < 9 * 60)


def guard_agent(R):
    """Conditions every agent amendment must meet."""
    if os.path.exists(FROZEN):
        raise Refused("memory/RULES-FROZEN.flag exists - the user has frozen rule changes")
    if mode() != "PAPER":
        raise Refused("live account - rule changes are the user's (edit the file, then `rules.py adopt`)")
    if not in_window(tlib.et_now()):
        raise Refused("rule changes are only accepted in the weekly review (Friday 16:00 ET to Monday 09:00 ET); "
                      "now is %s ET" % tlib.et_now().strftime("%a %Y-%m-%d %H:%M"))
    d = drift(R)
    if d:
        raise Refused(d)
    bad = violations(tlib.params())
    if bad:
        raise Refused("params block already breaks a hard limit - the user must fix it first: " + "; ".join(bad))


def next_id(R):
    return "A%03d" % (len(R["amendments"]) + 1)


def set_param_in_file(name, value_text):
    with open(STRATEGY, encoding="utf-8") as f:
        text = f.read()
    m = re.search(r"```params\n(.*?)```", text, re.S)
    if not m:
        raise Refused("TRADING-STRATEGY.md has no ```params block")
    block, n = re.subn(r"(?m)^(%s:[ \t]*)([^\s#]+)" % re.escape(name), lambda mm: mm.group(1) + value_text, m.group(1), count=1)
    if n != 1:
        raise Refused("%s is not a line in the params block" % name)
    with open(STRATEGY, "w", encoding="utf-8", newline="\n") as f:
        f.write(text[:m.start(1)] + block + text[m.end(1):])


def save(R):
    R["params_hash"] = params_hash()
    with open(RULES_JSON, "w", encoding="utf-8", newline="\n") as f:
        json.dump(R, f, indent=1, sort_keys=True)
        f.write("\n")
    lines = ["# Rules changelog (generated by scripts/rules.py - do not edit)", "",
             "Every change to the params block, WATCHLIST.md and EVENTS.md, newest first. `open` = still under review.",
             "Undo one: `python3 scripts/rules.py revert <ID> --reason \"...\"`. Freeze all agent changes: commit `memory/RULES-FROZEN.flag`.",
             "", "| ID | Date | By | Change | Status | Review on |", "|---|---|---|---|---|---|"]
    for a in reversed(R["amendments"]):
        lines.append("| %s | %s | %s | %s | %s | %s |" % (a["id"], a["date"], a["by"], a["change"], a["status"],
                                                        a.get("review_on") or "-"))
    for a in reversed(R["amendments"]):
        lines += ["", "## %s - %s (%s, %s)" % (a["id"], a["change"], a["date"], a["by"]),
                  "- Evidence: %s" % a.get("evidence", "-"), "- Expected effect: %s" % a.get("expect", "-")]
        if a.get("closed_on"):
            lines.append("- Closed %s as %s: %s" % (a["closed_on"], a["status"], a.get("note", "-")))
    with open(CHANGELOG, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines) + "\n")


def notify(msg, alert=False):
    if os.environ.get("RULES_NO_NOTIFY") == "1":
        return True
    cmd = [tlib._bash(), os.path.join(tlib.ROOT, "scripts", "notify.sh")] + (["--alert"] if alert else []) + [msg]
    return subprocess.run(cmd, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL).returncode == 0


def record(R, by, kind, change, evidence, expect="-", review_days=None, **extra):
    today = tlib.et_today()
    a = {"id": next_id(R), "date": today.isoformat(), "by": by, "kind": kind, "change": change,
         "evidence": evidence.strip(), "expect": expect.strip(),
         "status": "open" if review_days else "logged",
         "review_on": (today + dt.timedelta(days=review_days)).isoformat() if review_days else None}
    a.update(extra)
    R["amendments"].append(a)
    save(R)
    return a


def done(a, alert=False):
    ok = notify("RULE CHANGE %s (%s): %s | why: %s | undo: python3 scripts/rules.py revert %s"
                % (a["id"], a["by"], a["change"], a["evidence"][:300], a["id"]), alert)
    print("AMENDED %s: %s%s" % (a["id"], a["change"], "" if ok else " | NOTIFY FAILED (add notify=FAILED to the commit subject)"))
    if a.get("review_on"):
        print("REVIEW_ON=%s (the weekly review on or after this date must run `keep` or `revert`)" % a["review_on"])


def days_ago(date_text):
    return (tlib.et_today() - dt.date.fromisoformat(date_text)).days


# ------------------------------------------------------------------ commands
def apply_param(R, name, value, by, evidence, expect, review_days, enforce=True):
    """Validate and apply one param change. enforce=False skips step/rate limits (setup by the user's session)."""
    if name in LOCKED:
        raise Refused("%s is user-only (%s)" % (name, LOCKED[name]))
    sp = spec(name)
    if not sp:
        raise Refused("%s is not an amendable param (see `rules.py status`)" % name)
    lo, hi, step, typ = sp
    P = tlib.params()
    old = P.get(name)
    if not isinstance(old, float):
        raise Refused("%s has no numeric value in the params block" % name)
    try:
        new = float(value)
    except ValueError:
        raise Refused("value %r is not a number" % value)
    if typ == "int" and abs(new - round(new)) > 1e-9:
        raise Refused("%s must be a whole number" % name)
    if abs(new - old) < 1e-12:
        raise Refused("%s is already %s" % (name, fmt(old, typ)))
    if new < lo - 1e-9 or new > hi + 1e-9:
        raise Refused("%s=%s is outside the hard limits %s..%s" % (name, fmt(new, typ), fmt(lo, typ), fmt(hi, typ)))
    if name in TIGHTEN_ONLY and enforce:
        direction = TIGHTEN_ONLY[name][0]
        if (direction == "down" and new > old) or (direction == "up" and new < old):
            raise Refused("%s is a safety limit: the agent may only make it stricter (%s)" % (name, direction))
    if enforce:
        if abs(new - old) > step + 1e-9:
            raise Refused("%s: step %s -> %s is larger than the maximum %s per amendment"
                          % (name, fmt(old, typ), fmt(new, typ), fmt(step, typ)))
        if len(evidence.strip()) < MIN_EVIDENCE:
            raise Refused("--evidence needs dates and numbers from the logs or a backtest (at least %d characters)" % MIN_EVIDENCE)
        if len(expect.strip()) < MIN_EXPECT:
            raise Refused("--expect needs the measurable effect you will check at the review (at least %d characters)" % MIN_EXPECT)
        week = [a for a in R["amendments"] if a["kind"] == "param" and a["by"] == "agent" and days_ago(a["date"]) < 7]
        if len(week) >= MAX_PARAM_CHANGES_PER_WEEK:
            raise Refused("already %d param changes in the last 7 days (max %d)" % (len(week), MAX_PARAM_CHANGES_PER_WEEK))
        recent = [a for a in R["amendments"] if a.get("param") == name and days_ago(a["date"]) < PARAM_COOLDOWN_DAYS]
        if recent:
            raise Refused("%s was changed %s (%s); wait %d days between changes of one param, or `revert %s`"
                          % (name, recent[-1]["date"], recent[-1]["id"], PARAM_COOLDOWN_DAYS, recent[-1]["id"]))
        still_open = [a for a in R["amendments"] if a.get("param") == name and a["status"] == "open"]
        if still_open:
            raise Refused("%s still has an open review (%s) - `keep` or `revert` it first" % (name, still_open[-1]["id"]))
    trial = dict(P)
    trial[name] = new
    bad = violations(trial)
    if bad:
        raise Refused("; ".join(bad))
    set_param_in_file(name, fmt(new, typ))
    return record(R, by, "param", "%s %s -> %s" % (name, fmt(old, typ), fmt(new, typ)), evidence, expect, review_days,
                  param=name, old=old, new=new)


def cmd_set(args):
    R = load()
    guard_agent(R)
    done(apply_param(R, args.param, args.value, "agent", args.evidence, args.expect, args.review_days))


def find(R, aid):
    a = next((x for x in R["amendments"] if x["id"] == aid.upper()), None)
    if not a:
        raise Refused("no amendment %s" % aid)
    return a


def cmd_keep(args):
    R = load()
    guard_agent(R)
    a = find(R, args.id)
    if a["status"] != "open":
        raise Refused("%s is %s, not open" % (a["id"], a["status"]))
    if len(args.note.strip()) < MIN_EXPECT:
        raise Refused("--note needs the measured result vs the expected effect (at least %d characters)" % MIN_EXPECT)
    a.update(status="kept", closed_on=tlib.et_today().isoformat(), note=args.note.strip())
    save(R)
    print("KEPT %s: %s" % (a["id"], a["change"]))


def cmd_revert(args):
    R = load()
    guard_agent(R)
    a = find(R, args.id)
    if a["kind"] != "param" or a["status"] not in ("open", "kept", "logged"):
        raise Refused("%s cannot be reverted by script (kind %s, status %s)" % (a["id"], a["kind"], a["status"]))
    name, typ = a["param"], spec(a["param"])[3]
    cur = tlib.params().get(name)
    if abs(cur - a["new"]) > 1e-9:
        raise Refused("%s is now %s, not the %s that %s set - a later change superseded it" % (name, fmt(cur, typ), fmt(a["new"], typ), a["id"]))
    trial = dict(tlib.params())
    trial[name] = a["old"]
    bad = violations(trial)
    if bad:
        raise Refused("; ".join(bad))
    set_param_in_file(name, fmt(a["old"], typ))
    a.update(status="reverted", closed_on=tlib.et_today().isoformat(), note=args.reason.strip())
    b = record(R, "agent", "revert", "%s %s -> %s (revert of %s)" % (name, fmt(a["new"], typ), fmt(a["old"], typ), a["id"]),
               args.reason, param=name, old=a["new"], new=a["old"])
    done(b)


def cmd_adopt(args):
    R = load()
    P = tlib.params()
    bad = violations(P)
    if bad:
        raise Refused("cannot adopt - hard limits broken: " + "; ".join(bad))
    if R.get("params_hash") == params_hash(P):
        raise Refused("nothing to adopt - the params block matches the last logged state")
    a = record(R, "user", "adopt", "params block edited by hand (hash %s)" % params_hash(P), args.reason)
    done(a, alert=True)


def cmd_watchlist(args):
    R = load()
    guard_agent(R)
    sym = args.symbol.upper()
    recent = [a for a in R["amendments"] if a["kind"] == "watchlist" and days_ago(a["date"]) < 30]
    if len(recent) >= MAX_WATCHLIST_CHANGES_30D:
        raise Refused("already %d watchlist changes in the last 30 days (max %d)" % (len(recent), MAX_WATCHLIST_CHANGES_30D))
    if len(args.evidence.strip()) < MIN_EVIDENCE:
        raise Refused("--evidence needs the reason with numbers (at least %d characters)" % MIN_EVIDENCE)
    with open(WATCHLIST, encoding="utf-8") as f:
        lines = f.read().split("\n")
    listed = {t for t, _, _ in tlib.watchlist()}
    if args.action == "add":
        if not re.match(r"^[A-Z][A-Z.]{0,5}$", sym):
            raise Refused("%s is not a plain US ticker" % sym)
        if sym in listed or sym in tlib.SECTOR_ETFS or sym == tlib.params()["core_symbol"]:
            raise Refused("%s is already in the universe" % sym)
        if args.sector not in tlib.SECTOR_ETFS:
            raise Refused("sector must be one of %s" % " ".join(tlib.SECTOR_ETFS))
        name = (args.name or "").replace("|", "/").strip()
        if not name:
            raise Refused("a company name is required")
        if sym in LEVERAGED_TICKERS or LEVERAGED.search(name):
            raise Refused("%s looks like a leveraged/inverse product - never allowed" % sym)
        try:
            bars, feed = tlib.bars_multi([sym], 260)
        except tlib.AlpacaError as e:
            raise Refused("could not load bars for %s: %s" % (sym, str(e)[:120]))
        b = bars.get(sym, [])
        adv = tlib.adv_usd(b, 20)
        if len(b) < 200:
            raise Refused("%s has only %d daily bars (needs 200: no recent IPOs, SMA200 must exist)" % (sym, len(b)))
        if feed != "iex" and (adv or 0) < tlib.params()["min_adv_usd"]:
            raise Refused("%s ADV20 $%.0fM is below min_adv_usd $%.0fM" % (sym, (adv or 0) / 1e6, tlib.params()["min_adv_usd"] / 1e6))
        rows = [i for i, ln in enumerate(lines) if re.match(r"^\|\s*[A-Z][A-Z.]{0,5}\s*\|\s*XL", ln)]
        if not rows:
            raise Refused("WATCHLIST.md has no table rows to append to")
        same = [i for i in rows if re.match(r"^\|\s*[A-Z.]+\s*\|\s*%s\s*\|" % args.sector, lines[i])]
        at = (same[-1] if same else rows[-1]) + 1
        aid = next_id(R)
        lines.insert(at, "| %s | %s | %s | | %s | added by the agent (%s) |" % (sym, args.sector, name, tlib.et_today(), aid))
        change = "watchlist + %s (%s, %s)" % (sym, args.sector, name)
    else:
        if sym not in listed:
            raise Refused("%s is not in WATCHLIST.md" % sym)
        state = {}
        if os.path.exists(os.path.join(tlib.MEM, "STATE.json")):
            with open(os.path.join(tlib.MEM, "STATE.json"), encoding="utf-8") as f:
                state = json.load(f)
        if sym in (state.get("positions") or {}):
            raise Refused("%s is held - close the position first" % sym)
        lines = [ln for ln in lines if not re.match(r"^\|\s*%s\s*\|" % re.escape(sym), ln)]
        change = "watchlist - %s" % sym
    with open(WATCHLIST, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines))
    done(record(R, "agent", "watchlist", change, args.evidence))


def cmd_event(args):
    R = load()
    guard_agent(R)
    try:
        d = dt.date.fromisoformat(args.date)
    except ValueError:
        raise Refused("date must be YYYY-MM-DD")
    if d <= tlib.et_today() or d.weekday() >= 5:
        raise Refused("%s must be a future weekday" % d)
    if args.type in tlib.events_on(d):
        raise Refused("%s %s is already listed" % (d, args.type))
    if len(args.source.strip()) < 12:
        raise Refused("--source needs the official calendar it came from (federalreserve.gov / bls.gov)")
    with open(EVENTS, encoding="utf-8") as f:
        lines = f.read().split("\n")
    rows = [i for i, ln in enumerate(lines) if re.match(r"^\|\s*\d{4}-\d{2}-\d{2}\s*\|", ln)]
    if not rows:
        raise Refused("EVENTS.md has no table rows")
    later = [i for i in rows if lines[i].split("|")[1].strip() > d.isoformat()]
    at = later[0] if later else rows[-1] + 1
    aid = next_id(R)
    lines.insert(at, "| %s | %s | added by the agent (%s): %s |" % (d, args.type, aid, args.source.replace("|", "/").strip()))
    with open(EVENTS, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines))
    done(record(R, "agent", "event", "event + %s %s" % (d, args.type), args.source))


def cmd_status(_args):
    R, P = load(), tlib.params()
    today = tlib.et_today()
    print("RULES STATUS %s ET | %s | window %s | frozen %s" % (
        tlib.et_now().strftime("%Y-%m-%d %H:%M"), mode(), "OPEN" if in_window(tlib.et_now()) else "closed",
        "YES" if os.path.exists(FROZEN) else "no"))
    bad = violations(P)
    print("HARD_LIMITS=%s" % ("ok" if not bad else "BROKEN: " + "; ".join(bad)))
    print("DRIFT=%s" % (drift(R) or "none"))
    week = [a for a in R["amendments"] if a["kind"] == "param" and a["by"] == "agent" and (today - dt.date.fromisoformat(a["date"])).days < 7]
    wl = [a for a in R["amendments"] if a["kind"] == "watchlist" and (today - dt.date.fromisoformat(a["date"])).days < 30]
    print("BUDGET param changes %d/%d this week | watchlist changes %d/%d in 30 days" % (
        len(week), MAX_PARAM_CHANGES_PER_WEEK, len(wl), MAX_WATCHLIST_CHANGES_30D))
    due = [a for a in R["amendments"] if a["status"] == "open" and a.get("review_on") and a["review_on"] <= today.isoformat()]
    pending = [a for a in R["amendments"] if a["status"] == "open" and a not in due]
    print("REVIEWS_DUE=%s" % ("none" if not due else ""))
    for a in due:
        print("  %s %s | set %s by %s | expected: %s -> decide now: keep or revert" % (a["id"], a["change"], a["date"], a["by"], a["expect"]))
    print("UNDER_REVIEW=%s" % ("none" if not pending else "; ".join("%s %s (review %s)" % (a["id"], a["change"], a["review_on"]) for a in pending)))
    print("| Param | Value | Hard limits | Max step | Note |")
    print("|---|---|---|---|---|")
    last = {}
    for a in R["amendments"]:
        if a.get("param"):
            last[a["param"]] = a
    for name in list(TUNABLE) + list(TIGHTEN_ONLY):
        lo, hi, step, typ = spec(name)
        v = P.get(name)
        note = "stricter only (%s)" % TIGHTEN_ONLY[name][0] if name in TIGHTEN_ONLY else ""
        a = last.get(name)
        if a:
            left = PARAM_COOLDOWN_DAYS - (today - dt.date.fromisoformat(a["date"])).days
            note = (note + " " if note else "") + "last %s %s%s" % (a["id"], a["date"], ", cooldown %dd" % left if left > 0 else "")
        print("| %s | %s | %s..%s | %s | %s |" % (name, fmt(v, typ) if isinstance(v, float) else v, fmt(lo, typ), fmt(hi, typ), fmt(step, typ), note))
    print("USER_ONLY: %s; graduation criteria; PROJECT-CONTEXT.md; scripts/; routines/" % ", ".join(LOCKED))


def cmd_check(_args):
    bad = violations(tlib.params())
    print("HARD_LIMITS=%s" % ("ok" if not bad else "BROKEN: " + "; ".join(bad)))
    sys.exit(1 if bad else 0)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    sub.add_parser("status").set_defaults(fn=cmd_status)
    sub.add_parser("check").set_defaults(fn=cmd_check)
    s = sub.add_parser("set")
    s.add_argument("param")
    s.add_argument("value")
    s.add_argument("--evidence", required=True)
    s.add_argument("--expect", required=True)
    s.add_argument("--review-days", type=int, default=14, choices=range(7, 43), metavar="7..42")
    s.set_defaults(fn=cmd_set)
    s = sub.add_parser("keep")
    s.add_argument("id")
    s.add_argument("--note", required=True)
    s.set_defaults(fn=cmd_keep)
    s = sub.add_parser("revert")
    s.add_argument("id")
    s.add_argument("--reason", required=True)
    s.set_defaults(fn=cmd_revert)
    s = sub.add_parser("adopt")
    s.add_argument("--reason", required=True)
    s.set_defaults(fn=cmd_adopt)
    s = sub.add_parser("watchlist")
    s.add_argument("action", choices=["add", "remove"])
    s.add_argument("symbol")
    s.add_argument("sector", nargs="?", default="")
    s.add_argument("name", nargs="?", default="")
    s.add_argument("--evidence", required=True)
    s.set_defaults(fn=cmd_watchlist)
    s = sub.add_parser("event")
    s.add_argument("action", choices=["add"])
    s.add_argument("date")
    s.add_argument("type", choices=["FOMC", "CPI", "NFP"])
    s.add_argument("--source", required=True)
    s.set_defaults(fn=cmd_event)
    args = ap.parse_args()
    sys.stdout.reconfigure(encoding="utf-8", newline="\n")
    try:
        args.fn(args)
    except Refused as e:
        print("REFUSED: %s" % e)
        sys.exit(3)


if __name__ == "__main__":
    main()
