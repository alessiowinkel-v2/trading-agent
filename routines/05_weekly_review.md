# Weekly Review Routine

| | |
|---|---|
| Schedule | Friday 18:07 ET (after the EOD routine) — runs even on a market holiday |
| Cron | `CRON_TZ=America/New_York 7 18 * * 5` (UTC fallback `7 23 * * 5` = Fri 19:07 EDT / 18:07 EST) |
| Model | claude-sonnet-5-5 |
| Tools | Bash, Read, Write, Edit, Glob, Grep, WebSearch, WebFetch |
| Purpose | Honest report card: stats vs SPY, cadence, execution fidelity, pipeline health, graduation progress — and the one place the agent reviews and changes its own rules. |

## Paste block (the routine's prompt)

```
Routine: weekly. This is a fresh clone of alessiowinkel-v2/trading-agent; all commits go to main.
1. Read routines/COMMON.md, then routines/05_weekly_review.md. Follow its STEPs in order.
2. Never skip STEP 0 (preflight), the review, or the commit.
If either file is missing: bash scripts/notify.sh --alert "weekly: routine files missing" and stop.
```

## STEPs

**STEP 0 — Preflight** per COMMON.md (`bash scripts/preflight.sh weekly`). This routine never skips for a holiday.

**STEP 1 — Read**: the COMMON reading list, `memory/TRADING-STRATEGY.md` ("Changing the rules" and the graduation section), `bash scripts/memtail.sh memory/LESSONS.md 6` (suggested rule changes), `bash scripts/memtail.sh memory/RESEARCH-LOG.md 5`, `bash scripts/memtail.sh memory/TRADE-LOG.md 15`, `bash scripts/memtail.sh memory/WEEKLY-REVIEW.md 1`.

**STEP 2 — Numbers**: `python3 scripts/ks.py --week --write-state` (this is also the only place a latched KS-2 can clear) and `bash scripts/watchdog.sh grid <MONDAY>`. Paste both. You do not compute returns, drawdowns or win rates yourself.

**STEP 2b — News sleeve** (read-only): `bash scripts/memtail.sh memory/NEWS-SCORECARD.md 1`. Paste its header block (GATE line, counts) and the "Tradeable buckets" table (or `none`) into a `### News sleeve` section of the review. `(no memory/NEWS-SCORECARD.md)` is fine before the scorer has run. It does not affect the grade until Phase 5 of `plans/news-sleeve/PLAN.md`.

**STEP 2c — Rules status**: `python3 scripts/rules.py status`. Paste every line above the param table. `DRIFT` not `none` or `HARD_LIMITS` not `ok` → make no rule changes this week and use `--alert` in STEP 7.

**STEP 3 — Count from this week's records** (cite dates):
- planned orders (PLAN lines + CORE_ACTION orders) vs orders with an outcome line vs fills; stops verified in the same session / satellite fills
- research days with ≥2 candidates from ≥2 sectors, or with every rejection's failing gate listed
- any skip or "block" reason that is not one of the gates or an EVENTS.md day — each one is a rule violation

**STEP 4 — Grade** one letter, A–F, and apply the caps:
- a PASS candidate existed on an eligible day with free slots, yet 0 entries this week → at most C
- `EODs below their regime floor` (WEEK STATS) is 2 or more → at most C−
- any planned order without an outcome line, or any satellite without a same-session stop → at most D
- a cadence cell that is MISSING or ABORTED → at most C
- `DRIFT` not `none` (a rule edited outside `rules.py`), or a review that was due and not decided → at most D
Grade the process the user can verify, not the P&L. One honest sentence why. Grade first, change rules second: a rule change never touches this week's grade.

**STEP 4b — Rules** (the only place rules change; every command is `python3 scripts/rules.py …`, and `REFUSED` is final):
1. **Decide every review that is due.** For each `REVIEWS_DUE` line: compare what the logs show since the change with its expected effect (dates and numbers from TRADE-LOG / `ks.py --week`, never from memory), then `keep <ID> --note "<measured result>"` or `revert <ID> --reason "<measured result>"`. If the situation the change was made for never occurred, `keep` it and say "untested". Worse than before → `revert`.
2. **New changes: 0, 1 or 2. Zero is the normal week.** Sources: LESSONS entries with a suggested rule change, and this week's caps. A change is allowed only if all of these hold:
   - the problem shows up at least 3 times in the logs (cite the dates), or — for `core_*` and `regime_confirm_days` — `python3 scripts/backtest.py regime --riskoff|--confirm|--base <value>` supports it in both halves (paste the table);
   - it is a param in the `rules.py status` table; anything else (a new gate, a new order type, a script fix) is a **change request**: describe it in the review for the user, do nothing else;
   - you can name the number you will check at the review date.
   Then: `set <param> <value> --evidence "<dates, numbers, backtest line>" --expect "<measurable effect>"`. One param per problem. Never change a rule because of one trade, one day, or to lift this week's grade.
3. **Watchlist** (≤5 changes per 30 days): `watchlist add <SYM> <SECTOR_ETF> "<Name>" --evidence "…"` / `watchlist remove <SYM> --evidence "…"`.
4. **Events runway**: if the last date in EVENTS.md is less than 8 weeks after `DATE`, fetch the official calendars (federalreserve.gov, bls.gov) and add each date with `event add <YYYY-MM-DD> <FOMC|CPI|NFP> --source "<url>"`. Only dates you read on the official page; if you cannot open it, write a change request instead.
5. Run `python3 scripts/rules.py status` again and paste the `UNDER_REVIEW` line into the review.

**STEP 5 — Write** the review into memory/WEEKLY-REVIEW.md using the template at the top of that file. Graduation checklist: all 11 items with ✅/🟡/❌ and one line of evidence. `### Rule changes`: one line per `AMENDED`/`KEPT`/`REFUSED` result from STEP 4b (or "none"), then `### Change requests for the user`: anything that needs code or is user-only. Leave the `Reviewed:` line for the user.

**STEP 6 — Lessons**: append at most 2 new dated entries to memory/LESSONS.md (format at the top of that file) — only genuinely new insights, not repeats.

**STEP 7 — Notify** (always, ≤10 lines): `bash scripts/notify.sh "Week ending <DATE>: grade <X> | bot ±X% vs SPY ±X% (phase ±X% vs ±X%) | max DD X% | entries N, closed N (W/L) | cadence <all OK | gaps> | graduation N/11 | rules: <IDs changed/kept/reverted or none> | please review and add 'Reviewed: <date>'"`. `rules.py` has already sent one message per change.

**STEP 8 — Commit**: `bash scripts/gitpush.sh "weekly <DATE>: OK - grade <X>, rules <IDs or none>"`.
