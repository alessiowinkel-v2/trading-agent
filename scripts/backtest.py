#!/usr/bin/env python3
"""Evidence for rule changes to the core sleeve - computed, never estimated.

  python3 scripts/backtest.py regime                          current regime/core params vs the alternatives below
  python3 scripts/backtest.py regime --riskoff 0.40           ... plus a proposed risk-off core target
  python3 scripts/backtest.py regime --confirm 5 --base 0.80  ... or confirmation days / risk-on core weight

Replays SPY daily closes (about 10 years) through the regime rule: risk-off after N closes
below the 200-day SMA, risk-on after N closes above; the core weight changes at the next open.
Prints return per year, max drawdown and the number of flips for the whole period and for each
half, so a change that only helps in one half is visible.

What it is NOT: satellites, dividends, interest on cash, spreads and whole-share rounding are
ignored, and one decade is one sample. Use it to compare variants, not to predict returns.
Exit 2 = bars unavailable.
"""

import argparse
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import tlib  # noqa: E402


def simulate(bars, confirm, w_on, w_off, lo, hi):
    """Equity path over bars[lo:hi] (indices into bars; needs 200 bars before lo for the SMA)."""
    c = [b["c"] for b in bars]
    o = [b["o"] for b in bars]
    state, sign, run = "on", 0, 0
    # warm the state machine up on everything before lo, exactly as tlib.regime replays history
    eq, peak, mdd, flips, off_days = 1.0, 1.0, 0.0, 0, 0
    episodes, out_px = [], None
    for i in range(199, hi - 1):
        sma = sum(c[i - 199:i + 1]) / 200
        s = 1 if c[i] > sma else -1
        run = run + 1 if s == sign else 1
        sign = s
        new = state
        if run >= confirm:
            new = "on" if sign > 0 else "off"
        if i + 1 >= lo:
            w_old = w_on if state == "on" else w_off
            w_new = w_on if new == "on" else w_off
            eq *= (1 + w_old * (o[i + 1] / c[i] - 1)) * (1 + w_new * (c[i + 1] / o[i + 1] - 1))
            peak = max(peak, eq)
            mdd = min(mdd, eq / peak - 1)
            if new != state:
                flips += 1
                if new == "off":
                    out_px = o[i + 1]
                elif out_px:
                    episodes.append(o[i + 1] / out_px - 1)
                    out_px = None
            if new == "off":
                off_days += 1
        state = new
    n = hi - 1 - max(lo - 1, 199)
    years = n / 252.0
    return {"cagr": eq ** (1 / years) - 1 if years > 0 else 0, "mdd": mdd, "flips": flips,
            "off": off_days / n if n else 0, "episodes": episodes}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("cmd", choices=["regime"])
    ap.add_argument("--confirm", type=int)
    ap.add_argument("--riskoff", type=float)
    ap.add_argument("--base", type=float)
    ap.add_argument("--bars", type=int, default=2600)
    args = ap.parse_args()
    sys.stdout.reconfigure(encoding="utf-8", newline="\n")
    P = tlib.params()
    try:
        bars, feed = tlib.bars_multi(["SPY"], args.bars)
    except tlib.AlpacaError as e:
        print("BACKTEST FAILED: %s" % e)
        sys.exit(2)
    spy = bars.get("SPY", [])
    if len(spy) < 260:
        print("BACKTEST FAILED: only %d SPY bars" % len(spy))
        sys.exit(2)
    cur = (int(P["regime_confirm_days"]), P["core_target_base"], P["core_riskoff_target"])
    prop = (args.confirm or cur[0], args.base if args.base is not None else cur[1],
            args.riskoff if args.riskoff is not None else cur[2])
    rows = [("current rules", cur)]
    if prop != cur:
        rows.append(("PROPOSED", prop))
    rows += [("no regime rule (always %.0f%%)" % (cur[1] * 100), (10 ** 9, cur[1], cur[1])),
             ("SPY buy and hold", (10 ** 9, 1.0, 1.0))]
    lo, hi = 200, len(spy)
    mid = (lo + hi) // 2
    print("BACKTEST regime | SPY %s -> %s (%d sessions, feed %s) | split-adjusted prices, no dividends/interest/costs"
          % (spy[lo]["t"][:10], spy[-1]["t"][:10], hi - lo, feed))
    print("| Variant | confirm | risk-on | risk-off | Return/yr | Max DD | Flips | Days risk-off | 1st half ret / DD | 2nd half ret / DD |")
    print("|---|---|---|---|---|---|---|---|---|---|")
    res = {}
    for name, (cf, w_on, w_off) in rows:
        full = simulate(spy, cf, w_on, w_off, lo, hi)
        h1 = simulate(spy, cf, w_on, w_off, lo, mid)
        h2 = simulate(spy, cf, w_on, w_off, mid, hi)
        res[name] = full
        print("| %s | %s | %.0f%% | %.0f%% | %s | %s | %d | %.0f%% | %s / %s | %s / %s |" % (
            name, "-" if cf > 999 else cf, w_on * 100, w_off * 100, tlib.fmt_pct(full["cagr"], 2), tlib.fmt_pct(full["mdd"], 1),
            full["flips"], full["off"] * 100, tlib.fmt_pct(h1["cagr"], 2), tlib.fmt_pct(h1["mdd"], 1),
            tlib.fmt_pct(h2["cagr"], 2), tlib.fmt_pct(h2["mdd"], 1)))
    ep = res["current rules"]["episodes"]
    if ep:
        print("Risk-off episodes under the current confirm days: %d completed; SPY was higher at re-entry than at exit in %d "
              "(median move while out %s)" % (len(ep), sum(1 for x in ep if x > 0), tlib.fmt_pct(sorted(ep)[len(ep) // 2], 1)))
    if "PROPOSED" in res:
        a, b = res["current rules"], res["PROPOSED"]
        print("PROPOSED vs current: return/yr %s, max DD %s (negative = deeper), flips %+d"
              % (tlib.fmt_pct(b["cagr"] - a["cagr"], 2), tlib.fmt_pct(b["mdd"] - a["mdd"], 1), b["flips"] - a["flips"]))


if __name__ == "__main__":
    main()
