# Trade Log

Append-only. Every market-open, midday and EOD run adds one dated record — including "no trade" and "skipped" runs, so a missing record always means a failed run.
Numbers are copied from `scripts/ks.py` output, never computed by hand. Read with `bash scripts/memtail.sh memory/TRADE-LOG.md 3`. Phase 1 log: `memory/archive/phase1-2026/TRADE-LOG.md`.

## Record formats

```
### YYYY-MM-DD — Market-Open Decision (run HH:MM ET)
Preflight: exit N | EVENT_TODAY=… | PAUSED=…
KS: ORDERS_ALLOWED=… BUYS_ALLOWED=… SAT_ENTRIES_ALLOWED=… SAT_SLOTS=… | failing: none
Core: CORE_ACTION=… → order <id> (core-YYYY-MM-DD) <status>, filled <qty> @ <price> | or HOLD/DONE_TODAY/BLOCKED (reason)
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| SYM | 123.45 | PASS | PASS | PASS | PASS | FAIL (ask +3.4%) | SKIP | - | - | - |
New positions: SYM n sh @ fill, trailing stop x.x% (order id, verified status), target $X, thesis: one line from today's research.
Health: run HH:MM ET | preflight=N | mode=PAPER | ks=<n failing> | notify=ok|FAILED

### YYYY-MM-DD — Midday (run HH:MM ET)
KS: … | Maintenance: ORPHAN/TIGHTEN/TRIM actions with order ids, or none
Exits: SYM n sh @ price (reason, order id) or none | Retries: SYM … or none
Health: …

### YYYY-MM-DD — EOD Snapshot (Day N, Weekday)
(paste the block printed by `python3 scripts/ks.py --eod --write-state`)
KS failing: none | Notes: 1–3 sentences, plain English.
Health: …
```

---

## 2026-10-27 — Phase 1b Day 0 baseline
**Portfolio:** $2,000.00 target after the paper reset | **Positions:** none | **Phase P&L:** $0.00
Day 1 market-open buys the core (SPYM) to target; satellites follow from the pre-market screen.

### 2026-10-27 — market-open: SKIPPED (market closed at run time)
Preflight: exit 31 | NOW_ET=2026-10-27 16:00 | MARKET_OPEN=no | EVENT_TODAY=none | PAUSED=no. No orders placed; run fired after the close (schedule/timezone mismatch?). Core not bought today.
Health: run 16:00 ET | preflight=31 | mode=PAPER | ks=n/a | notify=n/a | perplexity=n/a

### 2026-10-27 — midday: SKIPPED (market closed at run time)
- Preflight exit 31: NOW_ET 16:02, market closed (close 16:00). No orders, no maintenance.
Health: run 16:02 ET | preflight=31 | mode=PAPER | ks=n/a | notify=ok | perplexity=n/a

### 2026-10-27 - EOD Snapshot (Day 0, Tuesday)
**Portfolio:** $2,000.00 | **Cash:** $2,000.00 (100.0%) | **Invested:** 0.0% (floor 70%, days below: 1) | **Day P&L:** $0.00 (+0.00%) | **Phase P&L:** $0.00 (+0.00%) | **SPY today:** +0.56% | **SPY phase:** +0.00% | **Regime:** risk-on

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| - | - | - | - | - | - | - | - | - |

**Fills today:** none

KS failing: none
MISSING_COMMITS: none
**Notes:** No positions; market-open and midday both ran after the close and skipped, so the core SPYM was not bought today (ks.py: BUY 17 SPYM, target 75%). SPY +0.56% vs flat account. Tomorrow 2026-10-28 is FOMC (blocks new satellites; core buy still allowed).
Health: run 16:37 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-10-28 — Market-Open Decision (run 10:26 ET)
Preflight: exit 0 | EVENT_TODAY=FOMC | PAUSED=no (run fired 14:26 UTC, scheduled 14:12)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=2 | failing: none
Core: CORE_ACTION=BUY 17 SPYM limit 90.80 → order 2b8a256f-a8c9-429c-b8fc-c9ddd0282816 (core-2026-10-28) filled, 17 @ 90.71
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| XLE | 68.21 | PASS | PASS | PASS | FAIL (FOMC) | PASS | SKIP | - | - | - |
| JNJ | 268.73 | PASS | PASS | PASS | FAIL (FOMC) | FAIL (spread 3.45%, ask +3.0%) | SKIP | - | - | - |
| KO | 91.18 | PASS | PASS | PASS | FAIL (FOMC) | PASS | SKIP | - | - | - |
New positions: none (satellites blocked by FOMC; carried to next non-event session, refs must be re-screened).
Health: run 10:26 ET | preflight=0 | mode=PAPER | ks=0 failing | notify=ok | perplexity=n/a

### 2026-10-28 — Midday (run 13:11 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=2 | failing: none | Maintenance: none
Core: CORE_ACTION=DONE_TODAY (core-2026-10-28 filled) | Satellites held: none (no gap exits, no thesis checks)
Exits: none | Retries: XLE, JNJ, KO dropped for today (EVENT_TODAY=FOMC, G10 FAIL); refs re-screened next non-event session. No orders placed.
Health: run 13:11 ET | preflight=0 | mode=PAPER | ks=0 failing | notify=n/a | perplexity=n/a

### 2026-10-28 - EOD Snapshot (Day 1, Wednesday)
**Portfolio:** $1,998.98 | **Cash:** $457.93 (22.9%) | **Invested:** 77.1% (floor 70%, days below: 0) | **Day P&L:** $-1.02 (-0.05%) | **Phase P&L:** $-1.02 (-0.05%) | **SPY today:** +0.34% | **SPY phase:** +0.34% | **Regime:** risk-on

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 17 | 90.71 | 90.65 | +0.1% | $-1.02 (-0.1%) | 77.1% | - |

**Fills today:** buy 17 SPYM @ 90.71 (core-2026-10-28)

KS failing: none
MISSING_COMMITS: none
**Notes:** Core SPYM bought (17 sh); satellites blocked by FOMC, no orders otherwise. Trailing SPY by 0.39pp on the day (core filled at the 10:26 ET limit, 25% cash). Tomorrow: no blocking event (next is NFP 2026-11-06); XLE/JNJ/KO need re-screening.
Health: run 16:38 ET | preflight=0 | mode=PAPER | ks=0 failing | notify=ok | perplexity=n/a

### 2026-10-29 — Market-Open Decision (run 10:22 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=1 | failing: none
Core: first check CORE_ACTION=HOLD (77.1% vs target 75.0%). After the XLE fill the target fell to 64.7% (77.1% outside band), ks.py re-check printed SELL 3 SPYM → order 51c94cea-0115-4174-812d-c214dc13ce5f (core-2026-10-29) filled 3 @ 90.543333. Core now 14 sh (63.5%), DONE_TODAY.
| Candidate | Ref | G1 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| XLE | 68.45 | PASS | PASS | PASS | PASS | PASS | BUY 3 | 2724744a-fcc2-4fdb-9d4c-c5fa8273b556 | 3 @ 68.776667 | f301574d-382b-4e97-82d7-8c73cbbc8d85 (new) |
| JNJ | 271.04 | PASS | FAIL (qty 0) | FAIL (no slot) | PASS | FAIL (spread 4.54%) | SKIP | - | - | - |
| KO | 91.73 | PASS | FAIL (qty 0) | FAIL (no slot) | PASS | PASS | SKIP | - | - | - |
| NUE | 271.79 | PASS | FAIL (qty 0) | FAIL (no slot) | PASS | FAIL (spread 5.09%) | SKIP | - | - | - |
New positions: XLE 3 sh @ 68.776667, trailing stop 7.0% (f301574d, status new), target $78.03, thesis: rank-1 sector, oil leadership (WTI >$101), above SMA50>SMA200. Risk: XOM earnings 10-30.
Note: KO/JNJ/NUE skipped on slots/sizing after XLE; slots were 1 (week 2/3, today 2/2 incl. core buy).
Health: run 10:22 ET | preflight=0 | mode=PAPER | ks=0 failing | notify=ok | perplexity=n/a

### 2026-10-29 — Midday (run 13:13 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none (ks.py MAINTENANCE=none)
Anomaly: 2 unplanned open buy orders found, created 07:59 UTC (pre-routine, not in any plan): `test-2026-10-29-dup` (buy 1 SPYM limit $1, id faad1776-f400-4a1d-bab6-ea1ac1b7a9c1) and `sat-2026-10-29-WMT-extra` (buy 1 WMT limit $104.03, id 3c39e7ea-40e1-4651-b053-432371df8bd2; a fill would be an unplanned satellite with no stop). Both cancelled, order-get status `canceled`. Source unknown — user to check.
Gap/thesis: XLE $68.395 vs stop 64.07235 (trailing 7%, f301574d status new); change_today -0.0008; newsfeed XLE none. No gap exit.
Exits: none | Retries: none (core DONE_TODAY; JNJ/KO/NUE dropped at open, SAT_SLOTS=0)
Health: run 13:13 ET | preflight=0 | mode=PAPER | ks=0 failing | notify=ok | perplexity=n/a

### 2026-10-29 - EOD Snapshot (Day 2, Thursday)
**Portfolio:** $1,992.64 | **Cash:** $523.22 (26.3%) | **Invested:** 73.7% (floor 70%, days below: 0) | **Day P&L:** $-10.58 (-0.53%) | **Phase P&L:** $-7.36 (-0.37%) | **SPY today:** -0.38% | **SPY phase:** -0.04% | **Regime:** risk-on

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 14 | 90.71 | 90.16 | -0.8% | $-7.70 (-0.6%) | 63.3% | - |
| XLE | satellite | 3 | 68.78 | 69.06 | +0.9% | $0.85 (+0.4%) | 10.4% | trailing_stop 7%/hwm 68.895 (f301574d) |

**Fills today:** buy 3 XLE @ 68.78 (sat-2026-10-29-XLE); sell 3 SPYM @ 90.54 (core-2026-10-29)

KS failing: none
MISSING_COMMITS: none
**Notes:** Lagged SPY on the day (-0.53% vs -0.38%) mostly from the core sale at a lower price and SPYM -0.8%; XLE +0.9% with stop live. Midday anomaly (2 unplanned pre-routine buy orders, cancelled) remains unexplained — user to check. Tomorrow: no EVENTS.md entry, no blocking event; XOM earnings 10-30 is an XLE risk, not a block.
Health: run 16:38 ET | preflight=0 | mode=PAPER | ks=0 failing | notify=ok | perplexity=n/a

### 2026-10-30 — Market-Open Decision (run 10:18 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=2 | failing: none
Core: initial CORE_ACTION=HOLD (in band). After PG+KO fills, satellites 28.4% → target 55.0% vs 63.0% held (out of band) → CORE_ACTION=SELL 2 SPYM → order 461b52fd-f67c-46fa-97a4-c0b271f79f8b (core-2026-10-30) filled 2 @ 89.26
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| PG | 160.59 | PASS | PASS | PASS | PASS | PASS (spread 0.06%) | BUY | 7b15bf39-3352-44d9-8a64-087666749451 | 1 @ 163.28 | 440e2534-a313-404b-b1ca-2616ac32b092 (new) |
| PM | 208.50 | PASS | PASS | PASS | PASS | FAIL (spread 5.06%) | SKIP | - | - | - |
| KO | 92.82 | PASS | PASS | PASS | PASS | PASS (spread 0.02%) | BUY | a3f3d4e9-8f0e-4693-b3df-592de9b6144e | 2 @ 94.525 | 47621c1f-34bb-4218-8573-47070c831607 (new) |
New positions: PG 1 sh @ 163.28, trailing stop 7.0% (440e2534, new), target $183.07, thesis: Q1 beat, broker upgrades, XLP rank 3 above SMA50>SMA200.
New positions: KO 2 sh @ 94.525, trailing stop 7.0% (47621c1f, new), target $105.81, thesis: Q3 beat, FY26 EPS guide raised, XLP rank 3.
Note: sector XLP now 2 satellites; SPYM trimmed 14→12 to rebalance core to the satellite-adjusted target.
Health: run 10:18 ET | preflight=0 | mode=PAPER | ks=0 failing | notify=ok | perplexity=n/a

### 2026-10-30 — Midday (run 13:08 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none
Stops: KO 47621c1f, PG 440e2534, XLE f301574d all live; no price below stop level. Newsfeed 6h (KO,PG,XLE): 0 signals. No satellite down ≥4% (KO +1.9%, PG +1.6%, XLE +1.5%).
Exits: none | Retries: core DONE_TODAY (core-2026-10-30 filled); PM re-checked → VERDICT SKIP (G9 no slots/XLP cap, G11 spread 4.25%), dropped for today.
Health: run 13:08 ET | preflight=0 | mode=PAPER | ks=0 failing | notify=n/a | perplexity=n/a

### 2026-10-30 - EOD Snapshot (Day 3, Friday)
**Portfolio:** $1,976.76 | **Cash:** $349.39 (17.7%) | **Invested:** 82.3% (floor 70%, days below: 0) | **Day P&L:** $-20.83 (-1.04%) | **Phase P&L:** $-23.24 (-1.16%) | **SPY today:** -1.77% | **SPY phase:** -1.81% | **Regime:** risk-on

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 12 | 90.71 | 88.97 | -1.8% | $-20.94 (-1.9%) | 54.0% | - |
| XLE | satellite | 3 | 68.78 | 69.98 | +1.9% | $3.62 (+1.8%) | 10.6% | trailing_stop 7%/hwm 70.151 (f301574d) |
| KO | satellite | 2 | 94.53 | 94.27 | +1.6% | $-0.51 (-0.3%) | 9.5% | trailing_stop 7%/hwm 94.6399 (47621c1f) |
| PG | satellite | 1 | 163.28 | 161.30 | +0.4% | $-1.98 (-1.2%) | 8.2% | trailing_stop 7%/hwm 163.66 (440e2534) |

**Fills today:** buy 1 PG @ 163.28 (sat-2026-10-30-PG); buy 2 KO @ 94.53 (sat-2026-10-30-KO); sell 2 SPYM @ 89.26 (core-2026-10-30)

KS failing: none
MISSING_COMMITS: none
**Notes:** Equity -1.04% on the day vs SPY -1.77%; phase -1.16% vs SPY -1.81%, with satellites (XLE/KO/PG) cushioning the core drop. All 3 satellites carry live 7% trailing stops, no orphans. Monday 2026-11-02: no blocking event (next is NFP 2026-11-06); satellite slots are 0/3 so no new entries until a slot frees.
Health: run 16:38 ET | preflight=0 | mode=PAPER | ks=0 failing | notify=ok | perplexity=n/a

### 2026-11-02 — Market-Open Decision (run 10:48 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no | note: fired 10:48 ET vs 10:12 schedule (~36 min late)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none
Core: CORE_ACTION=HOLD (in band) - SPYM 12 sh = $1,077.00 (54.2%), target 55.0%; no order
Maintenance: none
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| ABBV | 294.89 | PASS | FAIL (qty 0, budget $250.10) | FAIL (no slots 3/3) | PASS | FAIL (ask -2.0% ok; spread 1.40%) | SKIP | - | - | - |
| NUE | 273.87 | PASS | FAIL (qty 0) | FAIL (no slots) | PASS | FAIL (ask +4.7%) | SKIP | - | - | - |
| JNJ | 273.20 | PASS | FAIL (qty 0) | FAIL (no slots) | PASS | PASS | SKIP | - | - | - |
New positions: none. Outcome: all 3 candidates skipped, no slot (XLE, KO, PG held with stops).
Health: run 10:48 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-02 — Midday (run 13:15 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none
Core: CORE_ACTION=HOLD (in band) - SPYM 12 sh = $1,071.60 (54.1%), target 55.0%
Stops: KO, PG, XLE all have live trailing stops (STATE.md). Positions: XLE change_today -3.36% (above -4% threshold, no news check); no satellite below stop; newsfeed 0 signals (KO, PG, XLE).
Exits: none | Retries: ABBV, NUE, JNJ re-checked via ks.py --check: SKIP (G8 qty 0, G9 no slots 3/3; ABBV/NUE also G11). Dropped for today. PM was dropped in pre-market.
Health: run 13:15 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-11-02 - EOD Snapshot (Day 4, Monday)
**Portfolio:** $1,970.24 | **Cash:** $349.37 (17.7%) | **Invested:** 82.3% (floor 70%, days below: 0) | **Day P&L:** $-6.32 (-0.32%) | **Phase P&L:** $-29.76 (-1.49%) | **SPY today:** -0.48% | **SPY phase:** -2.28% | **Regime:** risk-on

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 12 | 90.71 | 88.62 | -0.4% | $-25.08 (-2.3%) | 54.0% | - |
| XLE | satellite | 3 | 68.78 | 67.38 | -3.8% | $-4.19 (-2.0%) | 10.3% | trailing_stop 7%/hwm 70.151 (f301574d) |
| KO | satellite | 2 | 94.53 | 95.87 | +1.9% | $2.68 (+1.4%) | 9.7% | trailing_stop 7%/hwm 96.255 (47621c1f) |
| PG | satellite | 1 | 163.28 | 163.56 | +1.2% | $0.28 (+0.2%) | 8.3% | trailing_stop 7%/hwm 164.355 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: none
**Notes:** Flat day, no fills; equity -0.32% vs SPY -0.48%, phase -1.49% vs SPY -2.28%. All 3 satellites stopped, no orphans. Tomorrow: no blocking event (NFP is 2026-11-06).
Health: run 16:37 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-03 — Market-Open Decision (run 10:13 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none
Core: CORE_ACTION=HOLD (in band; SPYM 12 sh = 54.2% vs target 55.0%, band +/-5pp) - no order. MAINTENANCE=none.
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| ABBV | 288.84 | PASS | FAIL (qty 0, budget $251.07) | FAIL (no slots 3/3) | PASS | FAIL (spread 1.79%) | SKIP | - | - | - |
| NUE | 277.65 | PASS | FAIL (qty 0) | FAIL (no slots) | PASS | FAIL (spread 3.99%) | SKIP | - | - | - |
| JNJ | 270.56 | PASS | FAIL (qty 0) | FAIL (no slots) | PASS | FAIL (ask +3.2% vs ref; spread 3.69%) | SKIP | - | - | - |
| COP (checked, not planned) | none | PASS | FAIL | FAIL | PASS | FAIL | SKIP | - | - | - |
New positions: none. Slots 3/3 (XLE, KO, PG), as the pre-market plan anticipated.
Health: run 10:13 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-03 — Midday (run 13:08 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none (all 3 satellites have stops; no tighten/trim)
Exits: none (no satellite below stop; none down ≥4% today; newsfeed 0 signals KO/PG/XLE) | Retries: core HOLD (54.2%, in band). ABBV, NUE, JNJ re-checked: SKIP again (G8 qty 0, budget $250.79; G9 no slots 3/3); G11 now PASS. Dropped for today.
Health: run 13:08 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-11-03 - EOD Snapshot (Day 5, Tuesday)
**Portfolio:** $1,966.92 | **Cash:** $349.37 (17.8%) | **Invested:** 82.2% (floor 70%, days below: 0) | **Day P&L:** $-1.66 (-0.08%) | **Phase P&L:** $-33.08 (-1.65%) | **SPY today:** +0.30% | **SPY phase:** -1.99% | **Regime:** risk-on

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 12 | 90.71 | 88.92 | +0.4% | $-21.51 (-2.0%) | 54.2% | - |
| XLE | satellite | 3 | 68.78 | 66.57 | -1.0% | $-6.62 (-3.2%) | 10.2% | trailing_stop 7%/hwm 70.151 (f301574d) |
| KO | satellite | 2 | 94.53 | 94.66 | -1.2% | $0.27 (+0.1%) | 9.6% | trailing_stop 7%/hwm 96.255 (47621c1f) |
| PG | satellite | 1 | 163.28 | 161.51 | -1.3% | $-1.77 (-1.1%) | 8.2% | trailing_stop 7%/hwm 164.355 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: none
**Notes:** No trades; core HOLD in band (54.2% vs 55% target), all 3 satellites stopped. Day -0.08% vs SPY +0.30%; phase -1.65% vs SPY -1.99% (still ahead). Tomorrow 11-04: no blocking event (NFP is 11-06).
Health: run 16:38 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-04 — Market-Open Decision (run 10:14 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=1 (pre-order) → 0 (post) | failing: none
Core: CORE_ACTION=HOLD (SPYM 54.7%, in band) → no order
Note: positions were 2/3 at run time (STATE.md showed 3/3 from 11-03 EOD); KS-11 shows a loser on 2026-11-04 — an earlier position closed today. Not investigated here; midday to review.
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| ABBV | 286.00 | PASS | PASS | PASS | PASS | PASS | BUY | 20a64454-b4d4-4203-903d-9fe47bbffc3e (sat-2026-11-04-ABBV) | 1 @ 284.78 | a306f4a4-4a63-4755-a963-dde7219f0007 (new) |
| CVX | 225.27 | PASS | FAIL (qty 0) | FAIL (no slots) | PASS | PASS | SKIP | - | - | - |
| JNJ | 266.17 | PASS | FAIL (qty 0) | FAIL (no slots) | PASS | PASS | SKIP | - | - | - |
| XOM | 177.46 | PASS | FAIL (qty 0) | FAIL (no slots) | PASS | FAIL (spread 1.59%) | SKIP | - | - | - |
New positions: ABBV 1 sh @ 284.78, trailing stop 7.0% (a306f4a4-4a63-4755-a963-dde7219f0007, status new), target $326.04, thesis: Q3 beat, FY26 guidance raised, XLV rank 1, trend intact.
Health: run 10:14 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-04 — Midday (run 13:08 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 (3/3) | failing: none | Maintenance: none (CORE_ACTION=HOLD, SPYM 54.5%)
Stops verified: ABBV a306f4a4 (new, 7%), KO 47621c1f (new, 7%), PG 440e2534 (new, 7%). No orphans, no open buys.
Exits: XLE 3 sh stopped out by trailing stop at 64.67 (filled 2026-11-04 14:33 UTC = 09:33 ET, stop-2026-10-29-XLE; before market-open's run, explains the 2/3 positions and KS-11 loser). No exit placed by midday. Gap check: no satellite below its stop; none down ≥4% today; newsfeed 6h: 0 signals on ABBV/KO/PG.
Retries: no core retry (HOLD). CVX/JNJ/XOM `--check` → SKIP again (G8 qty 0, G9 no slots 3/3; XOM also G11 ask -5.3% vs ref) — dropped for today.
Health: run 13:08 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-11-04 - EOD Snapshot (Day 6, Wednesday)
**Portfolio:** $1,996.38 | **Cash:** $258.60 (13.0%) | **Invested:** 87.0% (floor 70%, days below: 0) | **Day P&L:** $29.95 (+1.52%) | **Phase P&L:** $-3.62 (-0.18%) | **SPY today:** +1.65% | **SPY phase:** -0.37% | **Regime:** risk-on

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 12 | 90.71 | 90.39 | +1.8% | $-3.84 (-0.4%) | 54.3% | - |
| ABBV | satellite | 1 | 284.78 | 294.49 | +3.0% | $9.71 (+3.4%) | 14.8% | trailing_stop 7%/hwm 295.4 (a306f4a4) |
| KO | satellite | 2 | 94.53 | 95.82 | +1.1% | $2.58 (+1.4%) | 9.6% | trailing_stop 7%/hwm 96.56 (47621c1f) |
| PG | satellite | 1 | 163.28 | 166.98 | +3.0% | $3.70 (+2.3%) | 8.4% | trailing_stop 7%/hwm 168.17 (440e2534) |

**Fills today:** sell 3 XLE @ 64.67 (stop-2026-10-29-XLE); buy 1 ABBV @ 284.78 (sat-2026-11-04-ABBV)
KS failing: none
MISSING_COMMITS: none
**Notes:** XLE stopped out at open (09:33 ET), ABBV bought as replacement with stop set; all 3 satellites protected, core in band (HOLD). Day +1.52% trailed SPY +1.65%; phase -0.18% vs SPY -0.37%. Tomorrow 11-05: no blocking event (NFP is Fri 11-06).
Health: run 16:37 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-05 — Market-Open Decision (run 10:15 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 (positions 3/3, today 0/2, week 1/3) | failing: none
Core: CORE_ACTION=HOLD (SPYM 12 sh = $1,059.96, 53.4% vs target 55.0%, in band) - no order. MAINTENANCE=none.
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| JNJ | 276.32 | PASS | FAIL (qty 0, budget $159.32) | FAIL (no slots 3/3) | PASS | FAIL (spread 4.40%, ask +6.2%) | SKIP | - | - | - |
| PM | 211.28 | PASS | FAIL (qty 0) | FAIL (no slots; XLP has 2) | PASS | FAIL (spread 6.19%) | SKIP | - | - | - |
| CVX | 216.96 | PASS | FAIL (qty 0) | FAIL (no slots 3/3) | PASS | PASS | SKIP | - | - | - |
| XOM | 169.27 | PASS | FAIL (qty 0) | FAIL (no slots 3/3) | PASS | PASS | SKIP | - | - | - |
New positions: none.
Health: run 10:15 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-05 — Midday (run 13:09 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 (3/3) | failing: none | Maintenance: none (MAINTENANCE=none; no ORPHAN/TIGHTEN/TRIM)
Core: CORE_ACTION=HOLD (SPYM 12 sh = $1,039.44, 53.3% vs target 55.0%, in band). SPYM change_today -0.04 (core, no stop, no action).
Satellites: ABBV -0.14%, KO +0.07%, PG +0.13% today; all stops present (KS-10 PASS). None down ≥4%; newsfeed 6h: 0 signals for ABBV,KO,PG.
Exits: none | Retries: none (core in band; JNJ/PM/CVX/XOM all blocked at open by G8 qty 0 / G9 no slots 3/3, dropped for today)
Health: run 13:09 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-11-05 - EOD Snapshot (Day 7, Thursday)
**Portfolio:** $1,940.52 | **Cash:** $258.58 (13.3%) | **Invested:** 86.7% (floor 70%, days below: 0) | **Day P&L:** $-54.81 (-2.75%) | **Phase P&L:** $-59.48 (-2.97%) | **SPY today:** -4.41% | **SPY phase:** -4.76% | **Regime:** risk-on

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 12 | 90.71 | 86.20 | -4.5% | $-54.12 (-5.0%) | 53.3% | - |
| ABBV | satellite | 1 | 284.78 | 289.00 | -2.0% | $4.22 (+1.5%) | 14.9% | trailing_stop 7%/hwm 302.93 (a306f4a4) |
| KO | satellite | 2 | 94.53 | 95.80 | +0.0% | $2.55 (+1.3%) | 9.9% | trailing_stop 7%/hwm 97.39 (47621c1f) |
| PG | satellite | 1 | 163.28 | 166.94 | -0.2% | $3.66 (+2.2%) | 8.6% | trailing_stop 7%/hwm 170.52 (440e2534) |

**Fills today:** none
KS failing: none (KS-1 daily DD -2.75% vs -3% limit, close call)
MISSING_COMMITS: none
**Notes:** SPY fell -4.41% today; SPYM -4.5% drove the day loss, satellites held (ABBV -2.0%, KO/PG flat). Portfolio -2.75% vs SPY -4.41%, ahead of SPY by 1.66pp on the day and 1.79pp on the phase. Tomorrow 2026-11-06 is NFP: blocks new satellite entries (no slots free anyway); core in band, HOLD.
Health: run 16:37 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-06 — Market-Open Decision (run 10:15 ET)
Preflight: exit 0 | EVENT_TODAY=NFP | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=1 | failing: none
Core: CORE_ACTION=HOLD (SPYM 12 sh = $1,046.82, 53.9%, in band) → no order
Note: ABBV trailing stop (a306f4a4, stop-2026-11-04-ABBV) filled 1 sh @ 281.43 at 14:34 UTC (09:34 ET), before this run; entry 284.78 → loss; KS-11 shows 2 consecutive losers (limit <3). Positions now KO, PG, SPYM (slots 1).
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| WELL | 245.43 | PASS | PASS | PASS | FAIL (NFP) | FAIL (spread 6.33%, ask +3.2%) | SKIP | - | - | - |
| NEM | 119.71 | PASS | PASS | PASS | FAIL (NFP) | FAIL (spread 4.70%, ask +4.9%) | SKIP | - | - | - |
| JNJ | 272.32 | PASS | PASS | PASS | FAIL (NFP) | FAIL (spread 3.32%) | SKIP | - | - | - |
| PM | 201.50 | PASS | PASS | FAIL (XLP cap) | FAIL (NFP) | FAIL (spread 10.60%, ask +4.3%) | SKIP | - | - | - |
New positions: none.
Health: run 10:15 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-06 — Midday Record (run 13:08 ET)
Preflight: exit 0 | EVENT_TODAY=NFP | PAUSED=no
KS: all 12 PASS | ORDERS_ALLOWED=yes | SAT_SLOTS=1 | equity $1,939.83
Core: CORE_ACTION=HOLD (SPYM 12 sh = $1,041.30, 53.7%, in band) → no retry
Maintenance: none | Positions: KO 2 (+1.77%), PG 1 (+1.75%), SPYM 12; both stops `new`, no gap exits; no satellite ≤ -4% today.
Newsfeed (6h, KO/PG): 0 signals.
Retries (--check): WELL SKIP (G10 NFP, G11 spread 10.54%, ask +4.5%) | NEM SKIP (G10 NFP; G11 passes) | JNJ SKIP (G10 NFP, G11 spread 4.13%, ask +5.2%) | PM SKIP (G9 XLP cap, G10, G11 spread 10.60%) → all dropped for today.
Orders placed/replaced/cancelled: none. Notification: none (no action).
Health: run 13:08 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-11-06 - EOD Snapshot (Day 8, Friday)
**Portfolio:** $1,935.60 | **Cash:** $540.01 (27.9%) | **Invested:** 72.1% (floor 70%, days below: 0) | **Day P&L:** $-5.38 (-0.28%) | **Phase P&L:** $-64.40 (-3.22%) | **SPY today:** +0.31% | **SPY phase:** -4.47% | **Regime:** risk-on

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 12 | 90.71 | 86.56 | +0.3% | $-49.77 (-4.6%) | 53.7% | - |
| KO | satellite | 2 | 94.53 | 95.72 | -0.0% | $2.39 (+1.3%) | 9.9% | trailing_stop 7%/hwm 97.39 (47621c1f) |
| PG | satellite | 1 | 163.28 | 165.40 | -1.0% | $2.12 (+1.3%) | 8.5% | trailing_stop 7%/hwm 170.52 (440e2534) |

**Fills today:** sell 1 ABBV @ 281.43 (stop-2026-11-04-ABBV)
KS failing: none
MISSING_COMMITS: none
**Notes:** ABBV stopped out at 09:34 ET (loss; KS-11 streak 2, limit <3). Equity -0.28% vs SPY +0.31% on the day; phase -3.22% vs SPY -4.47%. No NFP-day entries (all candidates failed G10/G11). Next: Monday 11-09 has no blocking event; CPI is Tue 11-10 (blocks entries).
Health: run 16:38 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-09 — Market-Open Decision (run 10:17 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=1 | failing: none
Core: CORE_ACTION=HOLD (SPYM 12 sh = $1,057.80, 54.1% vs target 56.8%, in band) → no order
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| ABBV | 291.31 | PASS | PASS | PASS | PASS | FAIL (spread 4.74%) | SKIP | - | - | - |
| JNJ | 276.22 | PASS | PASS | PASS | PASS | PASS (spread 0.38%, ask +0.6%) | BUY | 47034bd2-73bd-48cd-93a3-7bf25af5c4ba (sat-2026-11-09-JNJ) | 1 @ 277.04 | e322b867-b33e-4c65-b1ef-ecdf4e288919 (new) |
| WELL | 245.01 | PASS | FAIL (qty 0) | FAIL (no slots after JNJ) | PASS | PASS | SKIP | - | - | - |
| NEM | 120.91 | PASS | FAIL | FAIL (no slots; sats 38.9% > 35%) | PASS | FAIL (spread 4.97%, ask +4.3%) | SKIP | - | - | - |
New positions: JNJ 1 sh @ 277.04, trailing stop 7.0% (e322b867, status new), target $314.89, thesis: XLV rank 1; FY26 guidance raised, OTTAVA FDA authorization, positive Ph3 data.
Health: run 10:17 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a
KS failing: none
MISSING_COMMITS: midday 2026-11-09
**Notes:** Midday routine missed today (no commit). JNJ bought at open and stopped; equity +1.71% vs SPY +2.37% on the day (lag from 13% cash); phase -1.57% vs SPY -2.20%. Tomorrow 11-10 is CPI (blocks new satellite entries).
Health: run 16:38 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-10 — Market-Open Decision (run 10:18 ET)
Preflight: exit 0 | EVENT_TODAY=CPI | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none
Core: CORE_ACTION=HOLD (SPYM 12 sh = 54.0%, target 55.0%, in band) - no order. MAINTENANCE=none.
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| ABBV | 293.30 | PASS | FAIL (qty 0) | FAIL (no slots 3/3) | FAIL (CPI) | PASS | SKIP | - | - | - |
| WELL | 247.35 | PASS | FAIL (qty 0) | FAIL (no slots) | FAIL (CPI) | FAIL (spread 5.32%, ask +3.9%) | SKIP | - | - | - |
| AMZN | 266.93 | PASS | FAIL (qty 0) | FAIL (no slots) | FAIL (CPI) | PASS | SKIP | - | - | - |
| XLF | 57.99 | PASS | FAIL (qty 2 = 5.9% < 8%) | FAIL (no slots; sats 38.6% > 35%) | FAIL (CPI) | PASS | SKIP | - | - | - |
New positions: none. Cash $262.94 (13.3%) idle - same band/cash issue as the 11-06 lesson.
Health: run 10:18 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-10 — Midday (run 13:08 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none (all 3 satellites hold trailing stops; no TIGHTEN/ORPHAN/TRIM)
Core: CORE_ACTION=HOLD (SPYM 12 sh = 53.7%, target 55.0%, in band) - no order.
Exits: none (JNJ +1.5%, KO +2.3%, PG +3.8% vs entry; none down >=4% today; newsfeed: 2 bull JNJ signals, no bear) | Retries: none (no CORE_ACTION; today's candidates ABBV/WELL/AMZN/XLF were SKIP at open - CPI G10 block, SAT_SLOTS=0; dropped for today)
Equity $1,960.49 | cash $262.94 | invested 86.6%. No notification (no orders).
Health: run 13:08 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-11-10 - EOD Snapshot (Day 10, Tuesday)
**Portfolio:** $1,967.08 | **Cash:** $262.94 (13.4%) | **Invested:** 86.6% (floor 70%, days below: 0) | **Day P&L:** $-1.43 (-0.07%) | **Phase P&L:** $-32.92 (-1.65%) | **SPY today:** -0.37% | **SPY phase:** -2.56% | **Regime:** risk-on

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 12 | 90.71 | 88.40 | -0.2% | $-27.72 (-2.5%) | 53.9% | - |
| JNJ | satellite | 1 | 277.04 | 280.99 | -0.4% | $3.95 (+1.4%) | 14.3% | trailing_stop 7%/hwm 283.2502 (e322b867) |
| KO | satellite | 2 | 94.53 | 96.90 | +0.9% | $4.75 (+2.5%) | 9.9% | trailing_stop 7%/hwm 97.39 (47621c1f) |
| PG | satellite | 1 | 163.28 | 168.55 | +0.1% | $5.27 (+3.2%) | 8.6% | trailing_stop 7%/hwm 170.52 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: none
**Notes:** CPI day, no orders; slots full (3/3), core HOLD in band. Equity -0.07% vs SPY -0.37% on the day; phase -1.65% vs SPY -2.56%. Tomorrow: no blocking event in EVENTS.md.
Health: run 16:37 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-11 — Market-Open Decision (run 10:15 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none
Core: CORE_ACTION=HOLD (in band; SPYM 54.3% vs target 55.0%, band ±5pp) | MAINTENANCE=none
| Candidate | Ref | G0 | G1 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|---|
| ABBV | 293.89 | PASS | FAIL (ask 306.81 > cap 295.02) | FAIL (qty 0) | FAIL (no slots 3/3) | PASS | FAIL (spread 10.67%, ask +4.4%) | SKIP | - | - | - |
| WELL | 247.66 | PASS | PASS | FAIL (qty 0) | FAIL (no slots) | PASS | PASS | SKIP | - | - | - |
| AMZN | 270.87 | PASS | PASS | FAIL (qty 0) | FAIL (no slots) | PASS | PASS | SKIP | - | - | - |
| XLF | 58.29 | PASS | PASS | FAIL (qty 2 = 5.9% < min 8%) | FAIL (no slots; sats 38.3% > 35%) | PASS | PASS | SKIP | - | - | - |
| AMT | 190.37 | PASS | PASS | FAIL (qty 0) | FAIL (no slots) | PASS | FAIL (spread 4.99%) | SKIP | - | - | - |
No new positions. Slots 3/3 (JNJ, KO, PG); cash $262.94 idle (13.4%) — same band/cash pattern as the 11-06 lesson.
Health: run 10:15 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-11 — Midday (run 13:09 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none
Core: CORE_ACTION=HOLD (SPYM 54.4% vs target 55.0%, in band)
Stops: JNJ, KO, PG all protected (KS-10 PASS). No satellite down ≥4% (JNJ -1.03%, KO -0.10%, PG -1.00%). Newsfeed 6h: 1 bull JNJ (conf 0.55), no bear signals.
Exits: none | Retries: ABBV, WELL, AMZN, XLF, AMT re-checked — all SKIP (G8, G9 no slots 3/3; WELL/AMT also G11 spread). Dropped for today.
Health: run 13:09 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-11-11 - EOD Snapshot (Day 11, Wednesday)
**Portfolio:** $1,979.30 | **Cash:** $262.94 (13.3%) | **Invested:** 86.7% (floor 70%, days below: 0) | **Day P&L:** $13.74 (+0.70%) | **Phase P&L:** $-20.70 (-1.04%) | **SPY today:** +1.32% | **SPY phase:** -1.28% | **Regime:** risk-on

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 12 | 90.71 | 89.44 | +1.3% | $-15.24 (-1.4%) | 54.2% | - |
| JNJ | satellite | 1 | 277.04 | 280.41 | -0.1% | $3.37 (+1.2%) | 14.2% | trailing_stop 7%/hwm 283.2502 (e322b867) |
| KO | satellite | 2 | 94.53 | 97.50 | +0.6% | $5.95 (+3.1%) | 9.9% | trailing_stop 7%/hwm 97.825 (47621c1f) |
| PG | satellite | 1 | 163.28 | 167.67 | -0.6% | $4.39 (+2.7%) | 8.5% | trailing_stop 7%/hwm 170.52 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: none
**Notes:** No trades; slots 3/3, core in band (54.2% vs 55.0%). Day +0.70% vs SPY +1.32% (lagged); phase -1.04% vs SPY -1.28% (ahead). Tomorrow 2026-11-12: no blocking event in EVENTS.md.
Health: run 16:37 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-12 — Market-Open Decision (run 10:15 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none
Core: CORE_ACTION=HOLD (SPYM 54.0% vs target 55.0%, in band) | Maintenance: none
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| ABBV | 294.98 | PASS | FAIL (qty 0) | FAIL (no slots 3/3) | PASS | FAIL (spread 4.19%) | SKIP | - | - | - |
| WELL | 247.35 | PASS | FAIL (qty 0) | FAIL (no slots 3/3) | PASS | FAIL (spread 5.25%) | SKIP | - | - | - |
| COP | 137.86 | PASS | FAIL (qty 1, 7.4% < 8%) | FAIL (no slots; sats 40.1% > 35%) | PASS | FAIL (ask +6.2%, spread 6.00%) | SKIP | - | - | - |
| XLF | 58.63 | PASS | FAIL (qty 2, 5.9% < 8%) | FAIL (no slots; sats 38.6% > 35%) | PASS | PASS | SKIP | - | - | - |
New positions: none. Cash $262.94 (13.3%) idle; slots full (JNJ, KO, PG) — same band/cash issue as 11-06 lesson.
Health: run 10:15 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-12 — Midday (run 13:08 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none (no ORPHAN/TIGHTEN/TRIM; JNJ, KO, PG each have a trailing stop)
Core: CORE_ACTION=HOLD (SPYM 54.1% vs target 55.0%, in band)
Exits: none (no satellite below stop; change_today JNJ +1.59%, KO +0.56%, PG +0.65%; news feed 0 signals 6h) | Retries: none — open candidates ABBV/WELL/COP/XLF dropped for today, slots 3/3 (G9)
Health: run 13:08 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-11-12 - EOD Snapshot (Day 12, Thursday)
**Portfolio:** $1,979.62 | **Cash:** $262.94 (13.3%) | **Invested:** 86.7% (floor 70%, days below: 0) | **Day P&L:** $0.42 (+0.02%) | **Phase P&L:** $-20.38 (-1.02%) | **SPY today:** -0.35% | **SPY phase:** -1.63% | **Regime:** risk-on

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 12 | 90.71 | 89.20 | -0.2% | $-18.12 (-1.7%) | 54.1% | - |
| JNJ | satellite | 1 | 277.04 | 283.35 | +1.0% | $6.31 (+2.3%) | 14.3% | trailing_stop 7%/hwm 286.08 (e322b867) |
| KO | satellite | 2 | 94.53 | 97.45 | -0.1% | $5.85 (+3.1%) | 9.8% | trailing_stop 7%/hwm 98.38 (47621c1f) |
| PG | satellite | 1 | 163.28 | 168.03 | +0.2% | $4.75 (+2.9%) | 8.5% | trailing_stop 7%/hwm 170.52 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: none
**Notes:** Flat day (+0.02%) vs SPY -0.35%; phase -1.02% vs SPY -1.63%. No orders; slots 3/3, no orphan stops. Tomorrow (Fri 11-13): no blocking event in EVENTS.md; weekly review follows.
Health: run 16:37 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-13 — Market-Open Decision (run 10:38 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none
Core: CORE_ACTION=HOLD (SPYM 12 sh = 53.5%, target 55.0%, in band) - no order
Maintenance: none
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| ABBV | 294.45 | PASS | FAIL (qty 0) | FAIL (no slots 3/3) | PASS | PASS | SKIP | - | - | - |
| WELL | 244.93 | PASS | FAIL (qty 0) | FAIL (no slots 3/3) | PASS | FAIL (ask +3.0%, spread 2.86%) | SKIP | - | - | - |
| COP | 140.06 | PASS | FAIL (qty 1, 7.4% < 8%) | FAIL (no slots; sats 40.6% > 35%) | PASS | FAIL (ask +3.9%, spread 2.55%) | SKIP | - | - | - |
| XLF | 58.21 | PASS | FAIL (qty 2, 5.9% < 8%) | FAIL (no slots; sats 39.1% > 35%) | PASS | PASS | SKIP | - | - | - |
No new positions. Cash $262.94 idle (13.3%); all slots held by JNJ/KO/PG.
Health: run 10:38 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-13 — Midday (run 13:09 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none
Core: CORE_ACTION=HOLD (SPYM 12 sh = 53.6%, target 55.0%, in band)
Stops: JNJ, KO, PG all protected (KS-10 PASS). Gap exits: none (no satellite below stop level; all up today). News feed 6h: 0 signals for JNJ/KO/PG. No satellite down >=4%.
Exits: none | Retries: ABBV/WELL/COP/XLF checked, all SKIP (G8 qty/min size, G9 no slots 3/3 and sats cap; WELL also G11 spread 10.38%). Dropped for today.
Health: run 13:09 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-11-13 - EOD Snapshot (Day 13, Friday)
**Portfolio:** $1,976.70 | **Cash:** $262.94 (13.3%) | **Invested:** 86.7% (floor 70%, days below: 0) | **Day P&L:** $-2.23 (-0.11%) | **Phase P&L:** $-23.30 (-1.16%) | **SPY today:** -0.36% | **SPY phase:** -1.99% | **Regime:** risk-on

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 12 | 90.71 | 88.30 | -0.9% | $-28.89 (-2.7%) | 53.6% | - |
| JNJ | satellite | 1 | 277.04 | 286.02 | +0.9% | $8.98 (+3.2%) | 14.5% | trailing_stop 7%/hwm 288.11 (e322b867) |
| KO | satellite | 2 | 94.53 | 99.14 | +1.7% | $9.22 (+4.9%) | 10.0% | trailing_stop 7%/hwm 99.3 (47621c1f) |
| PG | satellite | 1 | 163.28 | 169.83 | +1.1% | $6.55 (+4.0%) | 8.6% | trailing_stop 7%/hwm 170.73 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: none
**Notes:** No trades; defensive satellites rose while SPYM fell, so the day beat SPY (-0.11% vs -0.36%) and the phase is ahead (-1.16% vs -1.99%). All slots full, MAINTENANCE none. Next trading day is Mon 2026-11-16; no blocking event in EVENTS.md.
Health: run 16:37 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-16 — Market-Open Decision (run 10:13 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none
Core: CORE_ACTION=HOLD (SPYM 53.3% vs target 55.0%, in ±5pp band) | MAINTENANCE=none
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| ABBV | 295.03 | PASS | FAIL (qty 0) | FAIL (3/3) | PASS | PASS | SKIP (also G1 FAIL ask 298.88 > cap 296.42) | - | - | - |
| WELL | 244.46 | PASS | FAIL (qty 0) | FAIL (3/3) | PASS | FAIL (spread 6.28%, ask +7.4%) | SKIP | - | - | - |
| COP | 142.28 | PASS | FAIL (qty 1, 7.4% < 8%) | FAIL (3/3; sats 40.9% > 35%) | PASS | FAIL (spread 5.42%, ask +3.3%) | SKIP | - | - | - |
| AMT | 191.64 | PASS | FAIL (qty 0) | FAIL (3/3) | PASS | FAIL (spread 10.67%, ask +6.3%) | SKIP | - | - | - |
New positions: none. No orders placed. Cash $262.94 idle (13.3%) — structural slots-full issue per 11-13 lesson; Friday review.
Health: run 10:13 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-16 — Midday (run 13:08 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none (CORE_ACTION=HOLD, SPYM 53.3% vs 55.0%, in band)
Stops: JNJ, KO, PG all protected (KS-10 PASS). change_today: JNJ -0.32%, KO +0.07%, PG +1.96% — none ≤ -4%. Newsfeed 6h: 2 bull JNJ (conf 0.55), no bear signals.
Exits: none | Retries: none (market-open candidates ABBV, WELL, COP, AMT all SKIP, slots 3/3; not re-run — slots unchanged)
Health: run 13:08 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-11-16 - EOD Snapshot (Day 14, Monday)
**Portfolio:** $1,964.05 | **Cash:** $262.94 (13.4%) | **Invested:** 86.6% (floor 70%, days below: 0) | **Day P&L:** $-18.18 (-0.92%) | **Phase P&L:** $-35.95 (-1.80%) | **SPY today:** -1.91% | **SPY phase:** -3.86% | **Regime:** risk-on

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 12 | 90.71 | 87.13 | -1.8% | $-42.96 (-3.9%) | 53.2% | - |
| JNJ | satellite | 1 | 277.04 | 283.02 | -1.0% | $5.98 (+2.2%) | 14.4% | trailing_stop 7%/hwm 290.2495 (e322b867) |
| KO | satellite | 2 | 94.53 | 99.65 | +0.4% | $10.25 (+5.4%) | 10.1% | trailing_stop 7%/hwm 100.56 (47621c1f) |
| PG | satellite | 1 | 163.28 | 173.23 | +2.0% | $9.95 (+6.1%) | 8.8% | trailing_stop 7%/hwm 173.57 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: none
**Notes:** Flat day for orders; SPY -1.91% vs bot -0.92%, so bot is ahead of SPY on the day (+0.99pp) and the phase (-1.80% vs -3.86%). Slots 3/3, cash 13.4% idle (structural, see 11-13 lesson). Tomorrow 11-17: no blocking event in EVENTS.md.
Health: run 16:37 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-17 — Market-Open Decision (run 10:14 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none
Core: CORE_ACTION=HOLD (in band) — SPYM 12 sh = $1,041.12 (53.2%) vs target 55.0%, band ±5pp
Maintenance: none
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| XLV | 187.88 | PASS | FAIL (qty 0) | FAIL (slots 3/3) | PASS | PASS | SKIP | - | - | - |
| AMT | 190.74 | PASS | FAIL (qty 0) | FAIL (slots 3/3) | PASS | FAIL (spread 10.89%, ask +5.5%) | SKIP | - | - | - |
| COP | 140.52 | PASS | FAIL (qty 1 = 7.3% < 8%) | FAIL (slots; sats 40.6% > 35%) | PASS | FAIL (spread 6.17%) | SKIP | - | - | - |
| XLF | 58.18 | PASS | FAIL (qty 2 = 5.9% < 8%) | FAIL (slots; sats 39.2% > 35%) | PASS | PASS | SKIP | - | - | - |
New positions: none. Cash $262.94 idle (budget $165.14); structural issue per 11-13 lesson.
Health: run 10:14 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-17 — Midday (run 13:08 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none (stops on JNJ, KO, PG intact; KS-10 PASS)
Core: HOLD (in band) — SPYM 12 sh = $1,033.74 (53.1%) vs target 55.0%
Exits: none (no satellite below stop, none down ≥4%; newsfeed 6h: 0 signals JNJ/KO/PG) | Retries: XLV, AMT, COP, XLF re-checked — all SKIP (G8, G9; AMT also G11); dropped for today
Equity $1,948.06 | cash $262.94 idle (structural, see 11-13 lesson)
Health: run 13:08 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-17 - EOD Snapshot (Day 15, Tuesday)
**Portfolio:** $1,946.37 | **Cash:** $262.94 (13.5%) | **Invested:** 86.5% (floor 70%, days below: 0) | **Day P&L:** $-16.30 (-0.83%) | **Phase P&L:** $-53.63 (-2.68%) | **SPY today:** -1.01% | **SPY phase:** -4.84% | **Regime:** risk-on

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 12 | 90.71 | 86.41 | -0.8% | $-51.60 (-4.7%) | 53.3% | - |
| JNJ | satellite | 1 | 277.04 | 278.45 | -1.5% | $1.41 (+0.5%) | 14.3% | trailing_stop 7%/hwm 290.2495 (e322b867) |
| KO | satellite | 2 | 94.53 | 98.53 | -1.0% | $8.01 (+4.2%) | 10.1% | trailing_stop 7%/hwm 100.56 (47621c1f) |
| PG | satellite | 1 | 163.28 | 171.00 | -1.2% | $7.72 (+4.7%) | 8.8% | trailing_stop 7%/hwm 173.59 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: none
**Notes:** No trades; core HOLD in band, all 3 satellites stopped. Bot -0.83% vs SPY -1.01% on the day; phase -2.68% vs SPY -4.84%. Tomorrow (11-18): no EVENTS.md entry, no blocking event.
Health: run 16:37 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-18 — Midday (run 13:08 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none
FLAG: preflight MISSING_COMMITS=market-open 2026-11-18 — no market-open record exists in TRADE-LOG for today. Not reconstructed.
Core: CORE_ACTION=HOLD (53.3% vs 55.0%, in band). All 3 satellites (JNJ, KO, PG) have trailing stops; none below stop level; none down ≥4% today (JNJ -0.97%, KO -0.86%, PG -0.59%). Newsfeed: KO bull 0.55 (analyst initiation) only — no bear signals.
Exits: none | Retries: none (no planned candidates today without a market-open record; SAT_SLOTS=0 so no buys possible)
Health: run 13:10 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-18 - EOD Snapshot (Day 16, Wednesday)
**Portfolio:** $1,934.52 | **Cash:** $262.94 (13.6%) | **Invested:** 86.4% (floor 70%, days below: 0) | **Day P&L:** $-11.06 (-0.57%) | **Phase P&L:** $-65.48 (-3.27%) | **SPY today:** -0.31% | **SPY phase:** -5.13% | **Regime:** risk-on

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 12 | 90.71 | 86.05 | -0.2% | $-55.92 (-5.1%) | 53.4% | - |
| JNJ | satellite | 1 | 277.04 | 272.49 | -2.2% | $-4.55 (-1.6%) | 14.1% | trailing_stop 7%/hwm 290.2495 (e322b867) |
| KO | satellite | 2 | 94.53 | 98.10 | -0.7% | $7.15 (+3.8%) | 10.1% | trailing_stop 7%/hwm 100.56 (47621c1f) |
| PG | satellite | 1 | 163.28 | 170.29 | -0.8% | $7.01 (+4.3%) | 8.8% | trailing_stop 7%/hwm 173.59 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: market-open 2026-11-18
**Notes:** No trades; core HOLD in band (53.4% vs 55.0%), all 3 satellites stopped. Bot -0.57% vs SPY -0.31% on the day; phase -3.27% vs SPY -5.13%. Tomorrow (11-19): no EVENTS.md entry, no blocking event. The market-open routine for today left no commit (flagged, not reconstructed).
Health: run 16:38 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-19 — Market-Open Decision (run 10:12 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=no SAT_SLOTS=0 | failing: KS-11 (3 consecutive losers, last 2026-11-19)
Core: CORE_ACTION=HOLD (in band; 12 SPYM = $1,038.36, 53.8% vs target 56.4%) - no order
Event: JNJ trailing stop (stop-2026-11-09-JNJ, e322b867) filled 1 @ 269.30 at 14:32 UTC (entry 277.04) - third consecutive loser; XLV sector cooldown (10 trading days). Positions now 2/3 (KO, PG), both stopped. Cash $532.24.
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| WELL | 247.25 | PASS | PASS | FAIL (KS-11) | PASS | FAIL (spread 5.39%) | SKIP | - | - | - |
| ABBV | 286.01 | PASS | PASS | FAIL (KS-11, XLV cooldown) | PASS | PASS | SKIP | - | - | - |
| ANET | 193.94 | PASS | PASS | FAIL (KS-11) | PASS | PASS | SKIP | - | - | - |
New positions: none.
Note: pre-market research listed SAT_SLOTS=0 (3/3); the JNJ stop-out after open changed slots, but KS-11 blocks entries regardless. Also no market-open record exists for 11-18 (flagged pre-market).
Health: run 10:12 ET | preflight=0 | mode=PAPER | ks=1 | notify=ok | perplexity=n/a

### 2026-11-19 — Midday (run 13:07 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=no SAT_SLOTS=0 | failing: KS-11 (3 consecutive losers) | Maintenance: none (both satellites KO, PG stopped)
Core: CORE_ACTION=HOLD (53.3% vs target 56.1%, in band)
Exits: none (KO -2.0%, PG -1.0% today; no satellite ≤ -4%, none below stop level) | Newsfeed KO/PG 6h: 0 signals
Retries: none - WELL/ABBV/ANET skipped at open (KS-11 blocks entries; ABBV also XLV cooldown); still blocked. Dropped for today.
Health: run 13:07 ET | preflight=0 | mode=PAPER | ks=1 | notify=n/a | perplexity=n/a

### 2026-11-19 - EOD Snapshot (Day 17, Thursday)
**Portfolio:** $1,900.93 | **Cash:** $532.24 (28.0%) | **Invested:** 72.0% (floor 70%, days below: 0) | **Day P&L:** $-32.82 (-1.70%) | **Phase P&L:** $-99.07 (-4.95%) | **SPY today:** -1.96% | **SPY phase:** -6.99% | **Regime:** risk-on

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 12 | 90.71 | 84.05 | -2.2% | $-79.92 (-7.3%) | 53.1% | - |
| KO | satellite | 2 | 94.53 | 96.12 | -2.0% | $3.19 (+1.7%) | 10.1% | trailing_stop 7%/hwm 100.56 (47621c1f) |
| PG | satellite | 1 | 163.28 | 167.85 | -1.4% | $4.57 (+2.8%) | 8.8% | trailing_stop 7%/hwm 173.59 (440e2534) |

**Fills today:** sell 1 JNJ @ 269.30 (stop-2026-11-09-JNJ)
KS failing: KS-11 (3 consecutive losers, last 2026-11-19; satellite entries blocked, XLV cooldown 10 trading days)
MISSING_COMMITS: none
**Notes:** JNJ stopped out (third straight loser) -> KS-11 blocks new satellites. Bot -1.70% vs SPY -1.96% on the day; phase -4.95% vs SPY -6.99%. Tomorrow (Fri 11-20): no blocking event in EVENTS.md; weekly review day.
Health: run 16:37 ET | preflight=0 | mode=PAPER | ks=1 | notify=ok | perplexity=n/a

### 2026-11-20 — Market-Open Decision (run 10:13 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=no SAT_SLOTS=0 | failing: KS-11 (3 consecutive losers, last 2026-11-19)
Core: CORE_ACTION=HOLD (SPYM 12 sh = $1,009.32, 52.9% vs target 55.8%, in ±5pp band) - no order
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| WELL | 243.19 | PASS | PASS (qty 1) | FAIL (KS-11, no slots) | PASS | PASS (+0.7%) | SKIP | - | - | - |
| AMZN | 257.37 | PASS | PASS (qty 1) | FAIL (KS-11, no slots) | PASS | PASS (-0.1%) | SKIP | - | - | - |
| ABBV | 283.54 | PASS | FAIL (qty 0; G1 ask 293.40 > cap 286.05) | FAIL (KS-11, no slots, XLV cooldown) | PASS | FAIL (ask +3.5%, spread 1.24%) | SKIP | - | - | - |
New positions: none. Maintenance: none. Cash $532.22 idle (28%); regime flip risk: one more close below SMA200 → risk-off.
Health: run 10:15 ET | preflight=0 | mode=PAPER | ks=1 | notify=ok | perplexity=n/a

### 2026-11-20 — Midday (run 13:12 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=no SAT_SLOTS=0 | failing: KS-11 (3 consecutive losers, last 2026-11-19) | Maintenance: none
Core: CORE_ACTION=HOLD (SPYM 12 sh = $988.92, 52.4% vs target 55.6%, in ±5pp band)
Gap exits/thesis: none. KO +1.58%, PG +1.36% today, both stops live; newsfeed 0 signals (6h) for KO, PG. No satellite down ≥4%.
Exits: none | Retries: WELL SKIP (G9 KS-11, no slots; G11 PASS) - earlier line of this record wrongly said "not re-checked"; AMZN SKIP (G9 KS-11, no slots); ABBV SKIP (G1, G8, G9, G11). All dropped for today.
Equity $1,886.51 (-0.89% day, -5.67% vs start). Cash $532.22 idle; regime risk-on, one more close below SMA200 flips to risk-off.
Health: run 13:12 ET | preflight=0 | mode=PAPER | ks=1 | notify=n/a | perplexity=n/a

### 2026-11-20 - EOD Snapshot (Day 18, Friday)
**Portfolio:** $1,874.81 | **Cash:** $532.22 (28.4%) | **Invested:** 71.6% (floor 70%, days below: 0) | **Day P&L:** $-28.56 (-1.50%) | **Phase P&L:** $-125.19 (-6.26%) | **SPY today:** -3.64% | **SPY phase:** -10.37% | **Regime:** risk-on

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 12 | 90.71 | 81.65 | -3.1% | $-108.75 (-10.0%) | 52.3% | - |
| KO | satellite | 2 | 94.53 | 96.91 | +0.9% | $4.77 (+2.5%) | 10.3% | trailing_stop 7%/hwm 100.56 (47621c1f) |
| PG | satellite | 1 | 163.28 | 169.00 | +0.7% | $5.72 (+3.5%) | 9.0% | trailing_stop 7%/hwm 173.59 (440e2534) |

**Fills today:** none
KS failing: KS-11 (3 consecutive losers, last 2026-11-19)
MISSING_COMMITS: none
**Notes:** No trades; both satellites green with stops live, core SPYM -3.1% on a -3.64% SPY day, so the bot lost 1.50% vs SPY -3.64%. Regime still risk-on (2 closes below SMA200 per ks.py). Tomorrow (Mon 11-23): no blocking event in EVENTS.md; satellite entries stay off while KS-11 fails.
Health: run 16:40 ET | preflight=0 | mode=PAPER | ks=1 | notify=ok | perplexity=n/a

### 2026-11-23 — Market-Open Decision (run 10:13 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=no SAT_SLOTS=0 | failing: KS-11 (3 consecutive losers, last 2026-11-19)
Core: CORE_ACTION=SELL 5 SPYM limit 84.92 (regime risk-off, target 30%) → order 585f61a0-a32b-4e89-b940-c1b472ff3350 (core-2026-11-23) filled 5 @ 85.01. After: 7 sh = 31.1%, invested 50.0% (below 70% floor — expected consequence of risk-off core target, flagged for weekly review).
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| WELL | 240.34 | PASS | PASS | FAIL (KS-11, no slots) | PASS | FAIL (ask +4.9%, spread 10.29%) | SKIP | - | - | - |
| AMT | 184.21 | PASS | PASS | FAIL (KS-11, no slots) | PASS | PASS (post-core re-check: FAIL, ask +3.6%) | SKIP | - | - | - |
| XLP | 90.46 | PASS | PASS | FAIL (KS-11, no slots, sector cap 33% > 25%) | PASS | PASS | SKIP | - | - | - |
New positions: none. Maintenance: none.
Health: run 10:13 ET | preflight=0 | mode=PAPER | ks=1 | notify=ok | perplexity=n/a

### 2026-11-23 — Midday (run 13:07 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=no SAT_SLOTS=0 | failing: KS-11 | Maintenance: none
Exits: none (KO -1.15%, PG +0.51% today; both stops active; no gap exits; newsfeed 0 signals KO,PG 6h) | Retries: none (core DONE_TODAY; WELL/AMT/XLP not eligible: KS-11, no slots)
Health: run 13:07 ET | preflight=0 | mode=PAPER | ks=1 | notify=n/a | perplexity=n/a

### 2026-11-23 - EOD Snapshot (Day 19, Monday)
**Portfolio:** $1,914.96 | **Cash:** $957.27 (50.0%) | **Invested:** 50.0% (floor 70%, days below: 1) | **Day P&L:** $44.15 (+2.36%) | **Phase P&L:** $-85.04 (-4.25%) | **SPY today:** +4.71% | **SPY phase:** -6.15% | **Regime:** risk-off

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 7 | 90.71 | 85.13 | +4.8% | $-39.06 (-6.2%) | 31.1% | - |
| KO | satellite | 2 | 94.53 | 96.09 | -0.9% | $3.13 (+1.7%) | 10.0% | trailing_stop 7%/hwm 100.56 (47621c1f) |
| PG | satellite | 1 | 163.28 | 169.60 | +0.1% | $6.32 (+3.9%) | 8.9% | trailing_stop 7%/hwm 173.59 (440e2534) |

**Fills today:** sell 5 SPYM @ 85.01 (core-2026-11-23)
KS failing: KS-11 (3 consecutive losers, last 2026-11-19)
MISSING_COMMITS: none
**Notes:** Bot +2.36% vs SPY +4.71% on the day: the risk-off core cut (7 SPYM, 31.1%) lagged a sharp rebound; phase -4.25% vs SPY -6.15%. Invested 50.0% (floor 70%, day 1 below) is a consequence of the risk-off core target. Tomorrow: no blocking event in EVENTS.md; KS-11 still holds satellite entries.
Health: run 16:37 ET | preflight=0 | mode=PAPER | ks=1 | notify=ok | perplexity=n/a

### 2026-11-24 — Market-Open Decision (run 10:13 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=no SAT_SLOTS=0 | failing: KS-11 (3 consecutive losers, last 2026-11-19)
Core: CORE_ACTION=HOLD (SPYM 7 sh = $592.06, 30.9% vs target 30.0% risk-off, in band)
Maintenance: none
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| WELL | 240.93 | PASS | PASS (qty 1 @ 244.60) | FAIL (KS-11; no slots 2/2) | PASS | PASS (ask +1.4%) | SKIP | - | - | - |
| AMZN | 255.39 | PASS | PASS (qty 1 @ 255.57) | FAIL (KS-11; no slots 2/2) | PASS | PASS (ask -0.0%) | SKIP | - | - | - |
| XLP | 90.38 | PASS | PASS (qty 3 @ 92.07) | FAIL (KS-11; no slots; sector cap 33.6% > 25%) | PASS | PASS (ask +1.8%) | SKIP | - | - | - |
New positions: none.
Health: run 10:13 ET | preflight=0 | mode=PAPER | ks=1 | notify=ok | perplexity=n/a

### 2026-11-24 — Midday (run 13:08 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=no SAT_SLOTS=0 | failing: KS-11 (3 consecutive losers, last 2026-11-19) | Maintenance: none
Core: CORE_ACTION=HOLD (SPYM 7 sh = $591.85, 30.9% vs target 30.0%, in band)
Gap/thesis check: KO +2.2%, PG +1.7% today, both stops active (KS-10 PASS); newsfeed 0 signals (6h); no position down >=4%.
Exits: none | Retries (ks.py --check): WELL SKIP (G9 KS-11/no slots; G11 ask +6.1%, spread 4.69%) | AMZN SKIP (G9 KS-11/no slots; G11 PASS) | XLP SKIP (G9 KS-11/no slots/sector cap 33.6% > 25%). All dropped for today.
Orders placed/replaced/cancelled: none
Health: run 13:08 ET | preflight=0 | mode=PAPER | ks=1 | notify=n/a | perplexity=n/a

### 2026-11-24 - EOD Snapshot (Day 20, Tuesday)
**Portfolio:** $1,916.71 | **Cash:** $957.25 (49.9%) | **Invested:** 50.1% (floor 70%, days below: 2) | **Day P&L:** $2.82 (+0.15%) | **Phase P&L:** $-83.29 (-4.16%) | **SPY today:** -0.49% | **SPY phase:** -6.61% | **Regime:** risk-off

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 7 | 90.71 | 84.53 | -0.6% | $-43.26 (-6.8%) | 30.9% | - |
| KO | satellite | 2 | 94.53 | 97.64 | +1.8% | $6.23 (+3.3%) | 10.2% | trailing_stop 7%/hwm 100.56 (47621c1f) |
| PG | satellite | 1 | 163.28 | 172.47 | +1.7% | $9.19 (+5.6%) | 9.0% | trailing_stop 7%/hwm 173.59 (440e2534) |

**Fills today:** none
KS failing: KS-11 (3 consecutive losers, last 2026-11-19)
MISSING_COMMITS: none
**Notes:** Flat day, no orders; bot +0.15% vs SPY -0.49%, phase -4.16% vs SPY -6.61%. Invested 50.1%, below the 70% floor for 2 days (core at its risk-off 30% target, KS-11 blocks satellite entries). Tomorrow: no blocking event (next: NFP 2026-12-04).
Health: run 16:38 ET | preflight=0 | mode=PAPER | ks=1 | notify=ok | perplexity=n/a

### 2026-11-25 — Market-Open Decision (run 10:12 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=no SAT_SLOTS=0 | failing: KS-11 (3 consecutive losers, last 2026-11-19)
Core: CORE_ACTION=HOLD (SPYM 7 sh = $579.04, 30.4% vs target 30.0% risk-off, in band) | Maintenance: none
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| WELL | 245.14 | PASS | PASS | FAIL (KS-11; no slots 2/2) | PASS | PASS (ask -0.1%) | SKIP | - | - | - |
| XLF | 56.11 | PASS | PASS | FAIL (KS-11; no slots 2/2) | PASS | PASS (ask -1.0%) | SKIP | - | - | - |
| AMT | 182.83 | PASS | PASS | FAIL (KS-11; no slots 2/2) | PASS | PASS (ask +0.9%) | SKIP | - | - | - |
| XLP | 91.88 | PASS | PASS | FAIL (KS-11; no slots; XLP 33.9% > 25%) | PASS | PASS (ask +0.4%) | SKIP | - | - | - |
New positions: none. Invested 49.7% (below 70% floor) from risk-off core target + KS-11; flagged for weekly review.
Health: run 10:12 ET | preflight=0 | mode=PAPER | ks=1 | notify=ok | perplexity=n/a

### 2026-11-25 — Midday (run 13:08 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=no SAT_SLOTS=0 | failing: KS-11 (3 consecutive losers, last 2026-11-19) | Maintenance: none
Core: CORE_ACTION=HOLD (SPYM 7 sh = $585.90, 30.6% vs 30.0% target, in band). Stops: KO, PG protected (KS-10 PASS).
Exits: none (KO +0.83%, PG +0.85% today; no satellite ≤ -4%; newsfeed 0 signals) | Retries: none (market-open candidates WELL/XLF/AMT/XLP blocked by KS-11 and no slots 2/2; not retried).
Health: run 13:08 ET | preflight=0 | mode=PAPER | ks=1 | notify=n/a | perplexity=n/a

### 2026-11-25 - EOD Snapshot (Day 21, Wednesday)
**Portfolio:** $1,916.86 | **Cash:** $957.25 (49.9%) | **Invested:** 50.1% (floor 70%, days below: 3) | **Day P&L:** $-0.37 (-0.02%) | **Phase P&L:** $-83.14 (-4.16%) | **SPY today:** -0.29% | **SPY phase:** -6.88% | **Regime:** risk-off

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 7 | 90.71 | 84.34 | -0.3% | $-44.59 (-7.0%) | 30.8% | - |
| KO | satellite | 2 | 94.53 | 97.78 | +0.2% | $6.51 (+3.4%) | 10.2% | trailing_stop 7%/hwm 100.56 (47621c1f) |
| PG | satellite | 1 | 163.28 | 173.67 | +0.7% | $10.39 (+6.4%) | 9.1% | trailing_stop 7%/hwm 174.56 (440e2534) |

**Fills today:** none

KS failing: KS-11 (3 consecutive losers, last 2026-11-19)
MISSING_COMMITS: none
**Notes:** No orders today; KS-11 blocked satellite entries, core held in band (30.8% vs 30.0% risk-off target). Bot -4.16% vs SPY -6.88% since start; day -0.02% vs SPY -0.29%. Tomorrow 11-26 is Thanksgiving (market closed); no blocking event; next is NFP 12-04. Invested 50.1% is below the 70% floor for 3 days (risk-off core target + KS-11).
Health: run 16:38 ET | preflight=0 | mode=PAPER | ks=1 | notify=ok | perplexity=n/a

### 2026-11-26 — market-open: SKIPPED (market closed)
Preflight exit 30 (not a trading day; Thanksgiving). Next open 2026-11-27 09:30 ET (early close 13:00).
Health: run 10:12 ET | preflight=30 | mode=PAPER | ks=n/a | notify=n/a | perplexity=n/a

### 2026-11-26 — midday: SKIPPED (market closed)
Health: run 13:08 ET | preflight=30 | mode=PAPER | ks=n/a | notify=ok | perplexity=n/a

### 2026-11-26 — eod: SKIPPED (market closed)
- Not a trading day (Thanksgiving). Next open 2026-11-27 09:30 ET (early close 13:00).
Health: run 16:37 ET | preflight=30 | mode=PAPER | ks=n/a | notify=n/a | perplexity=n/a

### 2026-11-27 — Market-Open Decision (run 10:12 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no | early close 13:00 ET (not a block)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 (positions 2/2) | failing: none
Core: CORE_ACTION=HOLD (SPYM 7 sh = $594.93, 31.0% vs target 30.0% risk-off, in band) | Maintenance: none
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| WELL | 246.18 | PASS | PASS | FAIL (no slots 2/2) | PASS | PASS (ask +1.0%) | SKIP | - | - | - |
| XLF | 56.51 | PASS | PASS | FAIL (no slots 2/2) | PASS | PASS (ask +0.9%) | SKIP | - | - | - |
| AMT | 184.59 | PASS | PASS | FAIL (no slots 2/2) | PASS | FAIL (spread 6.08%, ask +5.8%) | SKIP | - | - | - |
New positions: none.
Health: run 10:12 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-27 - EOD Snapshot (Day 22, Friday)
**Portfolio:** $1,928.20 | **Cash:** $957.25 (49.6%) | **Invested:** 50.4% (floor 70%, days below: 4) | **Day P&L:** $11.95 (+0.62%) | **Phase P&L:** $-71.80 (-3.59%) | **SPY today:** +1.62% | **SPY phase:** -5.37% | **Regime:** risk-off

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 7 | 90.71 | 86.02 | +2.0% | $-32.83 (-5.2%) | 31.2% | - |
| KO | satellite | 2 | 94.53 | 97.75 | +0.2% | $6.45 (+3.4%) | 10.1% | trailing_stop 7%/hwm 100.56 (47621c1f) |
| PG | satellite | 1 | 163.28 | 173.31 | +0.0% | $10.03 (+6.1%) | 9.0% | trailing_stop 7%/hwm 174.56 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: midday 2026-11-27
**Notes:** Early-close day, no fills; +0.62% vs SPY +1.62%, phase -3.59% vs SPY -5.37%. Invested 50.4% is below the 70% floor for 4 days (risk-off core target 30%, satellites 2/2). Next: Monday 11-30 no blocking event; NFP 12-04.
Health: run 16:37 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-30 — Market-Open Decision (run 10:13 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 (positions 2/2, today 0/2, week 0/3) | failing: none
Core: CORE_ACTION=HOLD (SPYM 7 sh = $602.07, 31.3% vs target 30.0% risk-off, in band) — no order
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| WELL | 249.69 | PASS | PASS | FAIL (no slots 2/2) | PASS | FAIL (spread 11.33%, ask +6.1%) | SKIP | - | - | - |
| XLF | 57.16 | PASS | PASS | FAIL (no slots 2/2) | PASS | PASS | SKIP | - | - | - |
| NUE | 256.75 | PASS | PASS | FAIL (no slots 2/2) | PASS | FAIL (spread 6.40%) | SKIP | - | - | - |
| AMT | 184.93 | PASS | PASS | FAIL (no slots 2/2) | PASS | FAIL (spread 5.39%) | SKIP | - | - | - |
New positions: none. Maintenance: none.
Health: run 10:14 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-11-30 — Midday (run 13:08 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none
Core: CORE_ACTION=HOLD (SPYM 7 sh = $605.04, 31.4% vs 30.0% risk-off, in band)
Stops: KO, PG protected (trailing 7%). Gap exits: none (no satellite below stop). Newsfeed 6h KO/PG: 0 signals. change_today: KO -1.06%, PG +0.05% (no ≤-4%, no perplexity check).
Exits: none | Retries: WELL SKIP (G9,G11), XLF SKIP (G9), NUE SKIP (G9,G11), AMT SKIP (G9) — no slots 2/2; dropped for today.
Health: run 13:09 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-11-30 - EOD Snapshot (Day 23, Monday)
**Portfolio:** $1,926.45 | **Cash:** $957.25 (49.7%) | **Invested:** 50.3% (risk-off floor 70%, days below: 5) | **Day P&L:** $1.29 (+0.07%) | **Phase P&L:** $-73.55 (-3.68%) | **SPY today:** +0.63% | **SPY phase:** -4.77% | **Regime:** risk-off

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 7 | 90.71 | 86.26 | +0.6% | $-31.15 (-4.9%) | 31.3% | - |
| KO | satellite | 2 | 94.53 | 96.21 | -1.2% | $3.37 (+1.8%) | 10.0% | trailing_stop 7%/hwm 100.56 (47621c1f) |
| PG | satellite | 1 | 163.28 | 172.96 | +0.1% | $9.68 (+5.9%) | 9.0% | trailing_stop 7%/hwm 174.56 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: none
**Notes:** Flat day (+0.07%) vs SPY +0.63%; risk-off regime keeps invested at 50.3%, 5 days below the 70% floor (known floor/regime conflict, see 11-27 lesson). Tomorrow 2026-12-01: no blocking event in EVENTS.md.
Health: run 16:38 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-01 — Market-Open Decision (run 10:13 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 (positions 2/2, today 0/2, week 0/3) | failing: none
Core: CORE_ACTION=HOLD (SPYM 7 sh = 31.5% vs 30.0% risk-off target, in band). Maintenance: none.
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| WELL | 245.35 | PASS | PASS | FAIL (no slots 2/2) | PASS | FAIL (spread 5.84%) | SKIP | - | - | - |
| AMZN | 258.74 | PASS | PASS | FAIL (no slots 2/2) | PASS | PASS | SKIP | - | - | - |
| NUE | 258.87 | PASS | PASS | FAIL (no slots 2/2) | PASS | FAIL (spread 6.65%) | SKIP | - | - | - |
| AMT | 184.57 | PASS | PASS | FAIL (no slots 2/2) | PASS | FAIL (spread 5.36%) | SKIP | - | - | - |
New positions: none.
Health: run 10:13 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-01 — Midday (run 13:08 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 (positions 2/2, today 0/2, week 0/3) | failing: none | Maintenance: none
Core: CORE_ACTION=HOLD (SPYM 7 sh = 31.6% vs 30.0% risk-off target, in band).
Gap/thesis check: KO -1.6%, PG -0.9% today (no ≥4% drop); both stops in place; newsfeed 0 signals (6h). No exits.
Retries: AMZN, NUE, AMT SKIP (G9 no slots 2/2; NUE also G11 spread 5.07%, ask +8.4% vs ref). WELL SKIP (G9 no slots; output truncated, verdict line not viewed). All dropped for today. Orders placed: none.
Health: run 13:08 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-12-01 - EOD Snapshot (Day 24, Tuesday)
**Portfolio:** $1,926.32 | **Cash:** $957.25 (49.7%) | **Invested:** 50.3% (risk-off floor 70%, days below: 6) | **Day P&L:** $1.18 (+0.06%) | **Phase P&L:** $-73.68 (-3.68%) | **SPY today:** +0.84% | **SPY phase:** -3.98% | **Regime:** risk-off

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 7 | 90.71 | 87.00 | +1.0% | $-25.97 (-4.1%) | 31.6% | - |
| KO | satellite | 2 | 94.53 | 94.03 | -2.0% | $-0.99 (-0.5%) | 9.8% | trailing_stop 7%/hwm 100.56 (47621c1f) |
| PG | satellite | 1 | 163.28 | 172.01 | -0.5% | $8.73 (+5.3%) | 8.9% | trailing_stop 7%/hwm 174.56 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: none
**Notes:** No trades; core HOLD, both stops in place, maintenance none. Bot +0.06% vs SPY +0.84% (lagged: 50% in cash/risk-off); phase -3.68% vs SPY -3.98%. Tomorrow 12-02: no blocking event (NFP Fri 12-04).
Health: run 16:38 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-02 — Market-Open Decision (run 10:13 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none
Core: CORE_ACTION=HOLD (SPYM 7 sh = 31.6% vs 30.0% risk-off target, in band) — no order. Maintenance: none.
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| AMZN | 262.48 | PASS | PASS | FAIL (no slots 2/2) | PASS | PASS | SKIP | - | - | - |
| NUE | 268.83 | PASS | PASS | FAIL (no slots 2/2) | PASS | PASS | SKIP | - | - | - |
| ANET | 195.71 | PASS | PASS | FAIL (no slots 2/2) | PASS | FAIL (spread 5.19%) | SKIP | - | - | - |
New positions: none.
Health: run 10:13 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-02 — Midday (run 13:08 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none (stops KO, PG in place)
Core: CORE_ACTION=BUY 4 SPYM (target 50% risk-off per A002, was 30% at open runs) → order ff66f131-e703-4c45-a361-59d623031479 (core-2026-12-02) filled 4 @ 87.16.
Exits: none (no gap/thesis break; newsfeed 0 signals KO,PG) | Retries: AMZN SKIP (G9), NUE SKIP (G9,G11), ANET SKIP (G9) — dropped for today
Health: run 13:08 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-02 - EOD Snapshot (Day 25, Wednesday)
**Portfolio:** $1,928.05 | **Cash:** $608.61 (31.6%) | **Invested:** 68.4% (risk-off floor 45%, days below: 0) | **Day P&L:** $1.82 (+0.09%) | **Phase P&L:** $-71.95 (-3.60%) | **SPY today:** -0.03% | **SPY phase:** -4.00% | **Regime:** risk-off

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 11 | 89.42 | 86.90 | -0.1% | $-27.72 (-2.8%) | 49.6% | - |
| KO | satellite | 2 | 94.53 | 94.61 | +0.7% | $0.17 (+0.1%) | 9.8% | trailing_stop 7%/hwm 100.56 (47621c1f) |
| PG | satellite | 1 | 163.28 | 174.32 | +1.3% | $11.04 (+6.8%) | 9.0% | trailing_stop 7%/hwm 174.56 (440e2534) |

**Fills today:** buy 4 SPYM @ 87.16 (core-2026-12-02)
KS failing: none
MISSING_COMMITS: none
**Notes:** Core topped up to 11 SPYM (49.6% vs 50% risk-off target); no satellite entries (slots 2/2). Bot +0.09% vs SPY -0.03% on the day, phase -3.60% vs SPY -4.00%. Tomorrow (12-03): no blocking event; NFP 12-04.
Health: run 16:38 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-03 — Market-Open Decision (run 10:13 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none
Core: CORE_ACTION=HOLD (in band, SPYM 11 sh = 49.5% vs target 50.0% risk-off)
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| ABBV | 286.20 | PASS | FAIL (qty 0, limit 289.48 > budget $288.71) | FAIL (no slots 2/2) | PASS | PASS | SKIP | - | - | - |
| AMZN | 262.47 | PASS | PASS | FAIL (no slots 2/2) | PASS | PASS | SKIP | - | - | - |
| AMT | 182.89 | PASS | PASS | FAIL (no slots 2/2) | PASS | PASS | SKIP | - | - | - |
New positions: none. Maintenance: none.
Health: run 10:13 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a
### 2026-12-03 — Midday (run 13:07 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none
Core: CORE_ACTION=HOLD (SPYM 11 sh = 49.6% vs 50.0% risk-off)
Gap/thesis: KO, PG stops live, no satellite below stop; change_today KO +0.10%, PG +0.03%; newsfeed 0 signals (6h)
Exits: none | Retries: ABBV, AMZN, AMT re-checked, all SKIP (G9 no slots 2/2); dropped for today
Health: run 13:09 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-12-03 - EOD Snapshot (Day 26, Thursday)
**Portfolio:** $1,930.73 | **Cash:** $608.60 (31.5%) | **Invested:** 68.5% (risk-off floor 45%, days below: 0) | **Day P&L:** $1.98 (+0.10%) | **Phase P&L:** $-69.27 (-3.46%) | **SPY today:** +0.04% | **SPY phase:** -3.96% | **Regime:** risk-off

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 11 | 89.42 | 87.04 | +0.1% | $-26.17 (-2.7%) | 49.6% | - |
| KO | satellite | 2 | 94.53 | 94.85 | +0.3% | $0.65 (+0.3%) | 9.8% | trailing_stop 7%/hwm 100.56 (47621c1f) |
| PG | satellite | 1 | 163.28 | 174.99 | +0.4% | $11.71 (+7.2%) | 9.1% | trailing_stop 7%/hwm 175.37 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: none
**Notes:** Quiet day, no fills; bot +0.10% vs SPY +0.04%. Phase -3.46% vs SPY -3.96%. Tomorrow 2026-12-04 is NFP (blocks new satellite entries).
Health: run 16:37 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-04 — Market-Open Decision (run 10:13 ET)
Preflight: exit 0 | EVENT_TODAY=NFP | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=1 | failing: none
Core: CORE_ACTION=BUY 2 SPYM limit 86.16 → order 460ed294-08ce-4e84-82e3-e1192775233c (core-2026-12-04) filled, 2 @ 86.07
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| ABBV | 285.60 | PASS | FAIL (qty 0; G1 price 288.69 > cap 288.67) | PASS | FAIL (NFP) | PASS | SKIP | - | - | - |
| XLY | 120.77 | PASS | PASS | PASS | FAIL (NFP) | PASS | SKIP | - | - | - |
| WELL | 250.74 | PASS | PASS | PASS | FAIL (NFP) | PASS | SKIP | - | - | - |
New positions: none (NFP blocks new satellites; candidates XLY/WELL stand for next session; ABBV now over price cap).
Health: run 10:13 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-04 — Midday (run 13:07 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=1 | failing: none | Maintenance: none
Core: CORE_ACTION=DONE_TODAY (core-2026-12-04 filled)
Gap check: KO, PG stops live, no price below stop; no satellite down ≥4% (KO +0.51%, PG +0.66%); newsfeed 0 signals.
Exits: none | Retries: none (EVENT_TODAY=NFP blocks new satellites; XLY/WELL stand for next session)
Health: run 13:07 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-12-04 - EOD Snapshot (Day 27, Friday)
**Portfolio:** $1,917.24 | **Cash:** $436.46 (22.8%) | **Invested:** 77.2% (risk-on floor 70%, days below: 0) | **Day P&L:** $-13.21 (-0.68%) | **Phase P&L:** $-82.76 (-4.14%) | **SPY today:** -1.50% | **SPY phase:** -5.40% | **Regime:** risk-on

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 13 | 88.90 | 85.68 | -1.5% | $-41.91 (-3.6%) | 58.1% | - |
| KO | satellite | 2 | 94.53 | 95.53 | +0.7% | $2.01 (+1.1%) | 10.0% | trailing_stop 7%/hwm 100.56 (47621c1f) |
| PG | satellite | 1 | 163.28 | 175.88 | +0.4% | $12.60 (+7.7%) | 9.2% | trailing_stop 7%/hwm 178.24 (440e2534) |

**Fills today:** buy 2 SPYM @ 86.07 (core-2026-12-04)
KS failing: none
MISSING_COMMITS: none
**Notes:** Core topped up 2 SPYM; NFP blocked new satellites. Day -0.68% vs SPY -1.50% (beat); phase -4.14% vs SPY -5.40%. Next: Mon 12-07 no blocking event (XLY/WELL stand); FOMC 12-09, CPI 12-10.
Health: run 16:37 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-07 — Market-Open Decision (run 10:13 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=1 | failing: none
Core: CORE_ACTION=HOLD (in band; SPYM 13 sh = 57.8%, target 60.6%)
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| WELL | 254.11 | PASS | PASS | PASS | PASS | PASS (+1.2%) | BUY | d3cc8b69-ff55-49cb-ac3e-e0b622e9a4d4 | 1 @ 257.25 | e408b62d-d7c3-4fef-980e-6e4bf24324b4 (new) |
| XLV | 185.38 | PASS | FAIL (qty 0) | FAIL (no slots) | PASS | PASS | SKIP | - | - | - |
| XLY | 119.95 | PASS | FAIL (qty 0) | FAIL (no slots) | PASS | PASS | SKIP | - | - | - |
New positions: WELL 1 sh @ 257.25, trailing stop 7.0% (e408b62d-d7c3-4fef-980e-6e4bf24324b4, status new), target $289.69, thesis: trend leader in #6 sector XLRE, RS63 +13.1%, near 52w high; Barclays PT raised to $273.
Health: run 10:13 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

### 2026-12-07 — Midday (run 13:08 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none
Exits: none (no satellite below stop; none down ≥4% today; newsfeed 0 signals KO/PG/WELL) | Retries: none (core HOLD; WELL filled at open)
Health: run 13:08 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-12-07 - EOD Snapshot (Day 28, Monday)
**Portfolio:** $1,906.03 | **Cash:** $179.20 (9.4%) | **Invested:** 90.6% (risk-on floor 70%, days below: 0) | **Day P&L:** $-11.97 (-0.62%) | **Phase P&L:** $-93.97 (-4.70%) | **SPY today:** -0.95% | **SPY phase:** -6.30% | **Regime:** risk-on

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 13 | 88.90 | 84.83 | -1.0% | $-52.94 (-4.6%) | 57.9% | - |
| WELL | satellite | 1 | 257.25 | 254.49 | +0.1% | $-2.76 (-1.1%) | 13.4% | trailing_stop 7%/hwm 257.04 (e408b62d) |
| KO | satellite | 2 | 94.53 | 96.38 | +0.7% | $3.71 (+2.0%) | 10.1% | trailing_stop 7%/hwm 100.56 (47621c1f) |
| PG | satellite | 1 | 163.28 | 176.77 | +0.5% | $13.49 (+8.3%) | 9.3% | trailing_stop 7%/hwm 178.24 (440e2534) |

**Fills today:** buy 1 WELL @ 257.25 (sat-2026-12-07-WELL)
KS failing: none
MISSING_COMMITS: none
**Notes:** WELL filled at open with 7% stop; core HOLD (57.9% vs 62.3% target, in band). Bot -0.62% vs SPY -0.95% on the day; phase -4.70% vs SPY -6.30%. Tomorrow 12-08: no blocking event (FOMC is 12-09, CPI 12-10); slots 0.
Health: run 16:37 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-08 — Market-Open Decision (run 10:13 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none
Core: CORE_ACTION=HOLD (SPYM 13 sh = 57.9% vs target 62.3%, band +/-5pp) → no order
Maintenance: none
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| XLV | 185.34 | PASS | FAIL (qty 0) | FAIL (no slots 3/3) | PASS | PASS (+0.1%) | SKIP | - | - | - |
| NUE | 266.56 | PASS | FAIL (qty 0) | FAIL (no slots 3/3) | PASS | PASS (-0.8%) | SKIP | - | - | - |
| XLY | 117.33 | PASS | FAIL (qty 0) | FAIL (no slots 3/3) | PASS | PASS (-0.4%) | SKIP | - | - | - |
New positions: none.
Health: run 10:13 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-08 — Midday (run 13:07 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none
Gap/thesis check: KO, PG, WELL all above stops, stops live; none down ≥4% (worst WELL -0.13%); newsfeed 0 signals (6h).
Core: CORE_ACTION=HOLD (SPYM 13 sh = 58.0% vs target 62.3%, in band).
Exits: none | Retries: none (XLV, NUE, XLY dropped for today: no slots 3/3)
Health: run 13:07 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-12-08 - EOD Snapshot (Day 29, Tuesday)
**Portfolio:** $1,911.30 | **Cash:** $179.19 (9.4%) | **Invested:** 90.6% (risk-on floor 70%, days below: 0) | **Day P&L:** $4.47 (+0.23%) | **Phase P&L:** $-88.70 (-4.44%) | **SPY today:** +0.45% | **SPY phase:** -5.89% | **Regime:** risk-on

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 13 | 88.90 | 85.13 | +0.3% | $-49.04 (-4.2%) | 57.9% | - |
| WELL | satellite | 1 | 257.25 | 254.40 | -0.0% | $-2.85 (-1.1%) | 13.3% | trailing_stop 7%/hwm 257.04 (e408b62d) |
| KO | satellite | 2 | 94.53 | 96.96 | +0.6% | $4.87 (+2.6%) | 10.1% | trailing_stop 7%/hwm 100.56 (47621c1f) |
| PG | satellite | 1 | 163.28 | 177.08 | +0.2% | $13.80 (+8.5%) | 9.3% | trailing_stop 7%/hwm 178.24 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: none
**Notes:** Quiet day, no fills; bot +0.23% vs SPY +0.45%, still ahead of SPY over the phase (-4.44% vs -5.89%). Core HOLD in band, no orphans. Tomorrow 12-09 is FOMC: new satellite entries blocked (and no slots, 3/3).
Health: run 16:37 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-09 — Market-Open Decision (run 10:13 ET)
Preflight: exit 0 | EVENT_TODAY=FOMC | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none
Core: CORE_ACTION=SELL 2 SPYM limit 85.48 → order f791820d-4c6d-4990-8631-b8c884deb189 (core-2026-12-09) filled, 2 @ 85.58 (risk-off, target 50%, was 58.1%)
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| XLV | 185.10 | PASS | FAIL (qty 0) | FAIL (no slots 3/2) | FAIL (FOMC) | PASS | SKIP | - | - | - |
| NUE | 263.76 | PASS | FAIL (qty 0) | FAIL (no slots 3/2) | FAIL (FOMC) | PASS | SKIP | - | - | - |
| XLY | 117.19 | PASS | FAIL (qty 0) | FAIL (no slots 3/2) | FAIL (FOMC) | PASS | SKIP | - | - | - |
New positions: none. Maintenance: none.
Health: run 10:15 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-09 — Midday (run 13:10 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none
Core: DONE_TODAY (SPYM 11 sh = 49.1%, target 50.0% risk-off)
Exits: none (KO/PG/WELL above stops, all stop orders live; none down ≥4%; newsfeed 0 signals) | Retries: XLV/NUE/XLY dropped for today (no slots 3/2, FOMC) | Orders: none
Health: run 13:10 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-12-09 - EOD Snapshot (Day 30, Wednesday)
**Portfolio:** $1,910.36 | **Cash:** $350.35 (18.3%) | **Invested:** 81.7% (risk-off floor 45%, days below: 0) | **Day P&L:** $-2.66 (-0.14%) | **Phase P&L:** $-89.64 (-4.48%) | **SPY today:** +0.05% | **SPY phase:** -5.84% | **Regime:** risk-off

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 11 | 88.90 | 85.37 | +0.1% | $-38.87 (-4.0%) | 49.2% | - |
| WELL | satellite | 1 | 257.25 | 252.41 | -0.8% | $-4.84 (-1.9%) | 13.2% | trailing_stop 7%/hwm 257.04 (e408b62d) |
| KO | satellite | 2 | 94.53 | 96.00 | -1.1% | $2.95 (+1.6%) | 10.1% | trailing_stop 7%/hwm 100.56 (47621c1f) |
| PG | satellite | 1 | 163.28 | 176.53 | -0.3% | $13.25 (+8.1%) | 9.2% | trailing_stop 7%/hwm 178.24 (440e2534) |

**Fills today:** sell 2 SPYM @ 85.58 (core-2026-12-09)
KS failing: none
MISSING_COMMITS: none
**Notes:** FOMC day; core trimmed to risk-off target (49.2% vs 50%), no satellite entries (FOMC, no slots). Day -0.14% vs SPY +0.05%; phase -4.48% vs SPY -5.84%. Tomorrow 12-10 is CPI (blocks new satellite entries).
Health: run 16:40 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-10 — Market-Open Decision (run 10:12 ET)
Preflight: exit 0 | EVENT_TODAY=CPI | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none
Core: CORE_ACTION=HOLD (SPYM 11 sh = $930.93, 49.0% vs target 50.0% risk-off, in band) | MAINTENANCE=none
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| XLV | 183.81 | PASS | PASS | FAIL (no slots 3/2) | FAIL (CPI) | PASS | SKIP | - | - | - |
| NUE | 266.22 | PASS | FAIL (qty 0) | FAIL (no slots 3/2) | FAIL (CPI) | PASS | SKIP | - | - | - |
| AMT | 190.65 | PASS | PASS | FAIL (no slots 3/2) | FAIL (CPI) | PASS | SKIP | - | - | - |
| XLY | 116.71 | PASS | PASS | FAIL (no slots 3/2) | FAIL (CPI) | PASS | SKIP | - | - | - |
New positions: none.
Health: run 10:14 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-10 — Midday (run 13:12 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none
Core: CORE_ACTION=HOLD (SPYM 11 sh = $915.64, 48.7% vs 50.0% risk-off, in band)
Stops: KO, PG, WELL all protected (KS-10 PASS). Satellite change_today: KO -2.01%, PG -1.50%, WELL -0.91% (none ≤ -4%); no price below stop level. Newsfeed 6h: 0 signals.
Exits: none | Retries: none (market-open candidates XLV/NUE/AMT/XLY skipped: no slots 3/2, CPI day; dropped for today)
Health: run 13:12 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-12-10 - EOD Snapshot (Day 31, Thursday)
**Portfolio:** $1,874.70 | **Cash:** $350.33 (18.7%) | **Invested:** 81.3% (risk-off floor 45%, days below: 0) | **Day P&L:** $-34.92 (-1.83%) | **Phase P&L:** $-125.30 (-6.26%) | **SPY today:** -2.93% | **SPY phase:** -8.60% | **Regime:** risk-off

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 11 | 88.58 | 82.68 | -3.1% | $-64.85 (-6.7%) | 48.5% | - |
| WELL | satellite | 1 | 257.25 | 250.76 | -0.7% | $-6.49 (-2.5%) | 13.4% | trailing_stop 7%/hwm 257.04 (e408b62d) |
| KO | satellite | 2 | 94.53 | 95.21 | -0.9% | $1.37 (+0.7%) | 10.2% | trailing_stop 7%/hwm 100.56 (47621c1f) |
| PG | satellite | 1 | 163.28 | 173.71 | -1.6% | $10.43 (+6.4%) | 9.3% | trailing_stop 7%/hwm 178.24 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: none
**Notes:** CPI day, no fills; satellites held with stops, core in band. Bot -1.83% vs SPY -2.93% (phase -6.26% vs -8.60%). Tomorrow 12-11: no blocking event in EVENTS.md.
Health: run 16:38 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-15 — Midday (run 13:10 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 (positions 2/2) | failing: none | Maintenance: none
Observed: KO stop (stop-2026-10-30-KO) filled 2 sh @ 93.365 (avg 94.53, about -1.2%); KO no longer held. PG (stop 165.7632) and WELL (stop 240.2097) hold stops, status new. Core SPYM 11 sh, 48.2% vs 50% target, HOLD.
Exits: none by me | Retries: none. No CANDIDATE lines today: preflight shows MISSING_COMMITS pre-market and market-open 2026-12-15, so no plan or record exists for today. Flagged to user. SAT_SLOTS=0 anyway.
News feed (6h): 0 signals for PG, WELL. No satellite down ≥4% today.
Health: run 13:10 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-15 - EOD Snapshot (Day 34, Tuesday)
**Portfolio:** $1,850.23 | **Cash:** $537.04 (29.0%) | **Invested:** 71.0% (risk-off floor 45%, days below: 0) | **Day P&L:** $-12.83 (-0.69%) | **Phase P&L:** $-149.77 (-7.49%) | **SPY today:** -1.27% | **SPY phase:** -10.54% | **Regime:** risk-off

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 11 | 88.58 | 80.81 | -1.2% | $-85.44 (-8.8%) | 48.0% | - |
| WELL | satellite | 1 | 257.25 | 251.50 | -0.9% | $-5.75 (-2.2%) | 13.6% | trailing_stop 7%/hwm 258.29 (e408b62d) |
| PG | satellite | 1 | 163.28 | 172.80 | +0.0% | $9.52 (+5.8%) | 9.3% | trailing_stop 7%/hwm 178.24 (440e2534) |

**Fills today:** none printed by ks.py (note: midday record shows KO stop filled 2 sh @ 93.365 today; KO no longer held)
KS failing: none
MISSING_COMMITS: pre-market 2026-12-15, market-open 2026-12-15
**Notes:** KO stopped out (~-1.2%) today; pre-market and market-open runs never committed, so no plan existed today. Bot -0.69% vs SPY -1.27% (phase -7.49% vs -10.54%); 29% cash, 2/2 slots filled earlier, now 0 free slot shown. Tomorrow 12-16: no blocking event in EVENTS.md.
Health: run 16:40 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-16 — Market-Open Decision (run 10:13 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none
Core: CORE_ACTION=HOLD (SPYM 11 sh = 48.2% vs 50.0% target, in band) | MAINTENANCE=none
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| CMG | 37.10 | PASS | PASS | FAIL (no slots, 2/2) | PASS | PASS | SKIP | - | - | - |
| AMT | 191.53 | PASS | PASS | FAIL (no slots, 2/2) | PASS | PASS | SKIP | - | - | - |
| RTX | 199.65 | PASS | PASS | FAIL (no slots, 2/2) | PASS | PASS | SKIP | - | - | - |
New positions: none. Slots full (PG, WELL held with stops); candidates stay queued for when a slot frees.
Health: run 10:13 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-16 — Midday (run 13:10 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none
Core: CORE_ACTION=HOLD (SPYM 11 sh = 48.1% vs 50.0% target, in band)
Satellites: PG +1.49% today, WELL +0.55% today, both stops live; no gap exits, none down ≥4%; newsfeed 6h: 0 signals.
Exits: none | Retries: none (no fills planned at open; CMG/AMT/RTX SKIP on G9, slots 2/2)
Health: run 13:12 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-12-16 - EOD Snapshot (Day 35, Wednesday)
**Portfolio:** $1,861.81 | **Cash:** $537.04 (28.8%) | **Invested:** 71.2% (risk-off floor 45%, days below: 0) | **Day P&L:** $13.30 (+0.72%) | **Phase P&L:** $-138.19 (-6.91%) | **SPY today:** +1.10% | **SPY phase:** -9.55% | **Regime:** risk-off

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 11 | 88.58 | 81.71 | +1.2% | $-75.50 (-7.7%) | 48.3% | - |
| WELL | satellite | 1 | 257.25 | 253.16 | +0.7% | $-4.09 (-1.6%) | 13.6% | trailing_stop 7%/hwm 258.29 (e408b62d) |
| PG | satellite | 1 | 163.28 | 172.78 | +0.5% | $9.50 (+5.8%) | 9.3% | trailing_stop 7%/hwm 178.24 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: none
**Notes:** No trades; core HOLD in band, both satellites stopped. Bot +0.72% vs SPY +1.10% on the day; phase -6.91% vs SPY -9.55%. Tomorrow: no blocking event in EVENTS.md; slots still 2/2.
Health: run 16:38 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-22 — Midday (run 13:10 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none
Core: CORE_ACTION=HOLD (SPYM 49.2% vs 50.0% target, in band) | regime risk-off (12 closes below SMA200)
Satellites: PG +0.86% today, WELL +1.35% today, both stopped (trailing 7%); none down ≥4%; newsfeed 0 signals (6h).
Exits: none | Retries: none (no CANDIDATE lines for today — preflight MISSING_COMMITS shows pre-market and market-open 2026-12-22 have no commit; slots 0/2 free anyway).
Health: run 13:10 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-22 - EOD Snapshot (Day 39, Tuesday)
**Portfolio:** $1,912.55 | **Cash:** $537.04 (28.1%) | **Invested:** 71.9% (risk-off floor 45%, days below: 0) | **Day P&L:** $0.23 (+0.01%) | **Phase P&L:** $-87.45 (-4.37%) | **SPY today:** -0.38% | **SPY phase:** -5.32% | **Regime:** risk-off

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 11 | 88.58 | 85.72 | -0.4% | $-31.41 (-3.2%) | 49.3% | - |
| WELL | satellite | 1 | 257.25 | 258.65 | +1.2% | $1.40 (+0.5%) | 13.5% | trailing_stop 7%/hwm 259.135 (e408b62d) |
| PG | satellite | 1 | 163.28 | 173.94 | +0.5% | $10.66 (+6.5%) | 9.1% | trailing_stop 7%/hwm 178.24 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: pre-market 2026-12-22 market-open 2026-12-22
**Notes:** No trades; core HOLD in band, both satellites stopped. Bot +0.01% vs SPY -0.38% on the day; phase -4.37% vs SPY -5.32%. Pre-market and market-open routines never committed today. Tomorrow: no blocking event in EVENTS.md.
Health: run 16:40 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-23 — Market-Open Decision (run 10:13 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none
Core: CORE_ACTION=HOLD (in band; SPYM 11 sh = 49.3% vs 50.0% target, risk-off)
Maintenance: none
| Candidate | Ref | PLAN | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|---|
| CMG | 36.81 | PASS | PASS | PASS | FAIL (no slots 2/2; sat 36.1% > 35%) | PASS | PASS (-0.2%) | SKIP | - | - | - |
| RTX | 206.84 | PASS | PASS | PASS | FAIL (no slots 2/2) | PASS | PASS (+0.6%) | SKIP | - | - | - |
| NUE | 269.43 | PASS | PASS | PASS | FAIL (no slots 2/2; sat 37.0% > 35%) | PASS | PASS (+1.5%) | SKIP | - | - | - |
New positions: none.
Health: run 10:14 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-23 — Midday (run 13:12 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none
Core: CORE_ACTION=HOLD (SPYM 11 sh = 49.3% vs 50.0% target, in band)
Exits: none (PG 1 sh +0.74% today, WELL 1 sh +1.11% today; both stops live; no gap, none down ≥4%; newsfeed 0 signals) | Retries: none (no CANDIDATE filled-pending; CMG/RTX/NUE SKIP at open, G9 no slots 2/2, dropped for today)
Health: run 13:12 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-12-23 - EOD Snapshot (Day 40, Wednesday)
**Portfolio:** $1,926.23 | **Cash:** $537.04 (27.9%) | **Invested:** 72.1% (risk-off floor 45%, days below: 0) | **Day P&L:** $13.57 (+0.71%) | **Phase P&L:** $-73.77 (-3.69%) | **SPY today:** +0.79% | **SPY phase:** -4.58% | **Regime:** risk-off

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 11 | 88.58 | 86.46 | +0.9% | $-23.27 (-2.4%) | 49.4% | - |
| WELL | satellite | 1 | 257.25 | 263.00 | +1.7% | $5.75 (+2.2%) | 13.7% | trailing_stop 7%/hwm 263.005 (e408b62d) |
| PG | satellite | 1 | 163.28 | 175.13 | +0.7% | $11.85 (+7.3%) | 9.1% | trailing_stop 7%/hwm 178.24 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: none
**Notes:** Quiet day, no fills; core HOLD in band, both stops live. Day +0.71% vs SPY +0.79%; phase -3.69% vs SPY -4.58%. Tomorrow 12-24 is an early close (13:00 ET); no blocking event in EVENTS.md.
Health: run 16:38 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-24 — Market-Open Decision (run 10:13 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no | early close 13:00 ET (not a block)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none
Core: CORE_ACTION=HOLD (in band; SPYM 11 sh = $957.05, 49.5% vs target 50.0%, risk-off)
Maintenance: none
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| CMG | 37.04 | PASS | PASS (qty 7) | FAIL (no slots 2/2; sat 36.3% > 35%) | PASS | PASS (+1.0%) | SKIP | - | - | - |
| RTX | 209.39 | PASS | PASS (qty 1) | FAIL (no slots 2/2) | PASS | PASS (+0.6%) | SKIP | - | - | - |
| SO | 93.43 | PASS | PASS (qty 3) | FAIL (no slots 2/2; sat 37.4% > 35%) | PASS | PASS (+1.0%) | SKIP | - | - | - |
| NUE | 274.08 | PASS | PASS (qty 1) | FAIL (no slots 2/2; sat 37.0% > 35%) | PASS | PASS (-0.0%) | SKIP | - | - | - |
New positions: none (PG and WELL stops still open; no slot free).
Health: run 10:13 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-24 — Midday: SKIPPED (market closed at run time; early close 13:00 ET)
Health: run 13:10 ET | preflight=31 | mode=PAPER | ks=n/a | notify=ok | perplexity=n/a

### 2026-12-24 - EOD Snapshot (Day 41, Thursday)
**Portfolio:** $1,937.34 | **Cash:** $537.04 (27.7%) | **Invested:** 72.3% (risk-off floor 45%, days below: 0) | **Day P&L:** $11.74 (+0.61%) | **Phase P&L:** $-62.66 (-3.13%) | **SPY today:** +0.79% | **SPY phase:** -3.82% | **Regime:** risk-off

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 11 | 88.58 | 87.00 | +0.7% | $-17.33 (-1.8%) | 49.4% | - |
| WELL | satellite | 1 | 257.25 | 266.81 | +1.5% | $9.56 (+3.7%) | 13.8% | trailing_stop 7%/hwm 266.83 (e408b62d) |
| PG | satellite | 1 | 163.28 | 176.49 | +0.8% | $13.21 (+8.1%) | 9.1% | trailing_stop 7%/hwm 178.24 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: none
**Notes:** Quiet early-close day, no fills; equity +0.61% vs SPY +0.79%. Phase -3.13% vs SPY -3.82%. Regime risk-off (14 closes below SMA200); no slots free. Tomorrow 12-25 is a market holiday; next session 12-28, no blocking event in EVENTS.md.
Health: run 16:37 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-25 — market-open: SKIPPED (market closed)
- Preflight exit 30: not a trading day (Christmas). Next open 2026-12-28 09:30 ET.
Health: run 10:12 ET | preflight=30 | mode=PAPER | ks=n/a | notify=n/a | perplexity=n/a
### 2026-12-25 — midday: SKIPPED (market closed)
- Preflight exit 30: not a trading day (Christmas). Next open 2026-12-28 09:30 ET.
Health: run 13:10 ET | preflight=30 | mode=PAPER | ks=n/a | notify=n/a | perplexity=n/a

### 2026-12-25 — eod: SKIPPED (market closed)
Health: run 16:37 ET | preflight=30 | mode=PAPER | ks=n/a | notify=n/a | perplexity=n/a

### 2026-12-28 — Market-Open Decision (run 10:12 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none
Core: CORE_ACTION=HOLD (SPYM 11 sh = $953.75, 49.3% vs 50.0% target, in band) | Maintenance: none
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| CMG | 37.17 | PASS | PASS (7 sh, limit 37.22) | FAIL (no slots 2/2; sats 36.4% > 35%) | PASS | PASS | SKIP | - | - | - |
| SO | 94.38 | PASS | PASS (3 sh, limit 94.72) | FAIL (no slots 2/2; sats 37.6% > 35%) | PASS | PASS | SKIP | - | - | - |
New positions: none.
Health: run 10:12 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-28 — Midday (run 13:10 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none
Core: CORE_ACTION=HOLD (SPYM 11 sh = $953.81, 49.3% vs 50.0% target)
Gap/thesis check: PG -0.25%, WELL +0.02% today, both stops active (KS-10 PASS); newsfeed 6h: 0 signals for PG,WELL.
Exits: none | Retries: none (CMG, SO skipped at open: no slots 2/2; still SAT_SLOTS=0)
Health: run 13:10 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-12-28 - EOD Snapshot (Day 42, Monday)
**Portfolio:** $1,934.70 | **Cash:** $537.04 (27.8%) | **Invested:** 72.2% (risk-off floor 45%, days below: 0) | **Day P&L:** $-3.41 (-0.18%) | **Phase P&L:** $-65.30 (-3.26%) | **SPY today:** -0.22% | **SPY phase:** -4.04% | **Regime:** risk-off

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 11 | 88.58 | 86.93 | -0.2% | $-18.10 (-1.9%) | 49.4% | - |
| WELL | satellite | 1 | 257.25 | 265.30 | -0.6% | $8.05 (+3.1%) | 13.7% | trailing_stop 7%/hwm 267.67 (e408b62d) |
| PG | satellite | 1 | 163.28 | 176.13 | -0.2% | $12.85 (+7.9%) | 9.1% | trailing_stop 7%/hwm 178.24 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: none
**Notes:** Quiet day: no fills, core held in band, both satellite stops active. Day -0.18% vs SPY -0.22%; phase -3.26% vs SPY -4.04%. Tomorrow (12-29): no blocking event in EVENTS.md; SAT_SLOTS=0 so no new satellites.
Health: run 16:37 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-29 — Market-Open Decision (run 10:13 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 (positions 2/2, today 0/2, week 0/3) | failing: none
Core: CORE_ACTION=HOLD (SPYM 11 sh = $953.81, 49.4% vs 50.0% target, in band) | regime risk-off (2 closes above SMA200)
Maintenance: none
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| RTX | 210.25 | PASS | PASS | FAIL (no slots 2/2) | PASS | PASS (-0.2%) | SKIP | - | - | - |
| CMG | 36.84 | PASS | PASS | FAIL (no slots; sats 36.2% > 35%) | PASS | PASS (+0.9%) | SKIP | - | - | - |
| SO | 94.43 | PASS | PASS | FAIL (no slots; sats 37.4% > 35%) | PASS | PASS (-0.6%) | SKIP | - | - | - |
New positions: none.
Health: run 10:13 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-29 — Midday (run 13:10 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 (positions 2/2) | failing: none | Maintenance: none
Core: CORE_ACTION=HOLD (SPYM 11 sh = $952.33, 49.4% vs 50.0%, in band) | regime risk-off
Gap/thesis: PG, WELL stops in place, prices above stops; newsfeed 6h: 0 signals; no satellite down ≥4% (PG -0.35%, WELL -0.38%).
Exits: none | Retries: RTX, CMG, SO still SKIP (SAT_SLOTS=0, positions 2/2); dropped for today.
Health: run 13:10 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-12-29 - EOD Snapshot (Day 43, Tuesday)
**Portfolio:** $1,927.80 | **Cash:** $537.04 (27.9%) | **Invested:** 72.1% (risk-off floor 45%, days below: 0) | **Day P&L:** $-5.68 (-0.29%) | **Phase P&L:** $-72.20 (-3.61%) | **SPY today:** -0.31% | **SPY phase:** -4.34% | **Regime:** risk-off

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 11 | 88.58 | 86.58 | -0.4% | $-21.96 (-2.3%) | 49.4% | - |
| WELL | satellite | 1 | 257.25 | 263.08 | -0.8% | $5.83 (+2.3%) | 13.6% | trailing_stop 7%/hwm 267.67 (e408b62d) |
| PG | satellite | 1 | 163.28 | 175.31 | -0.0% | $12.03 (+7.4%) | 9.1% | trailing_stop 7%/hwm 178.24 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: none
**Notes:** No fills; core HOLD in band, both satellites stopped, slots full (2/2). Day -0.29% vs SPY -0.31%; phase -3.61% vs SPY -4.34%. Tomorrow 12-30: no blocking event (next is NFP 2027-01-08); A002 review date per lessons.
Health: run 16:37 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-30 — Market-Open Decision (run 10:12 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none
Core: CORE_ACTION=HOLD (SPYM 11 sh = $952.27, 49.4% vs target 50.0% risk-off, in band) — no order
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| CMG | 37.26 | PASS | PASS | FAIL (positions 2/2; sats 36.4% > 35%) | PASS | PASS (+0.6%) | SKIP | - | - | - |
| SO | 94.09 | PASS | PASS | FAIL (positions 2/2; sats 37.4% > 35%) | PASS | PASS (-0.3%) | SKIP | - | - | - |
| RTX | 208.96 | PASS | PASS | FAIL (positions 2/2) | PASS | PASS (+0.2%) | SKIP | - | - | - |
New positions: none. Maintenance: none.
Health: run 10:20 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-30 — Midday (run 13:12 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=no SAT_ENTRIES_ALLOWED=no SAT_SLOTS=0 | failing: KS-7 stale data (SPYM last trade 17 min old > 15; quote-age only, all other switches PASS) | Maintenance: none
Core: CORE_ACTION=HOLD (SPYM 11 sh = $944.96, 49.2% vs 50.0% risk-off, in band)
Gap/thesis: PG 174.10 (-0.69%), WELL 262.92 (-0.06%), both stops live; no satellite ≤ -4%; newsfeed 6h: 0 signals. No perplexity check needed.
Exits: none | Retries: none (CMG/SO/RTX dropped for today: SAT_SLOTS=0, BUYS_ALLOWED=no)
Health: run 13:12 ET | preflight=0 | mode=PAPER | ks=1 | notify=n/a | perplexity=n/a

### 2026-12-30 - EOD Snapshot (Day 44, Wednesday)
**Portfolio:** $1,916.91 | **Cash:** $537.04 (28.0%) | **Invested:** 72.0% (risk-off floor 45%, days below: 0) | **Day P&L:** $-11.34 (-0.59%) | **Phase P&L:** $-83.09 (-4.15%) | **SPY today:** -0.90% | **SPY phase:** -5.20% | **Regime:** risk-off

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 11 | 88.58 | 85.86 | -0.9% | $-29.88 (-3.1%) | 49.3% | - |
| WELL | satellite | 1 | 257.25 | 261.72 | -0.5% | $4.47 (+1.7%) | 13.7% | trailing_stop 7%/hwm 267.67 (e408b62d) |
| PG | satellite | 1 | 163.28 | 173.70 | -0.9% | $10.42 (+6.4%) | 9.1% | trailing_stop 7%/hwm 178.24 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: none
**Notes:** No trades; core HOLD in band, both satellites stopped. Day -0.59% vs SPY -0.90%; phase -4.15% vs SPY -5.20%. Tomorrow 12-31: no blocking event in EVENTS.md (next: NFP 2027-01-08).
Health: run 16:40 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-31 — Market-Open Decision (run 10:13 ET)
Preflight: exit 0 | EVENT_TODAY=none | PAUSED=no
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none
Core: CORE_ACTION=HOLD (SPYM 11 sh = 49.2% vs 50.0% target risk-off, in band) | MAINTENANCE=none
| Candidate | Ref | G0 | G8 | G9 | G10 | G11 | Action | Buy order | Fill | Stop order |
|---|---|---|---|---|---|---|---|---|---|---|
| AMT | 196.76 | PASS | PASS | FAIL (positions 2/2) | PASS | PASS (-0.2%) | SKIP | - | - | - |
| NUE | 278.15 | PASS | PASS | FAIL (positions 2/2; sats 37.1% > 35%) | PASS | PASS (-1.2%) | SKIP | - | - | - |
| CMG | 37.25 | PASS | PASS | FAIL (positions 2/2; sats 36.1% > 35%) | PASS | PASS (-1.7%) | SKIP | - | - | - |
| RTX | 209.30 | PASS | PASS | FAIL (positions 2/2) | PASS | PASS (-0.4%) | SKIP | - | - | - |
New positions: none.
Health: run 10:13 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2026-12-31 — Midday (run 13:10 ET)
KS: ORDERS_ALLOWED=yes BUYS_ALLOWED=yes SAT_ENTRIES_ALLOWED=yes SAT_SLOTS=0 | failing: none | Maintenance: none
Core: CORE_ACTION=HOLD (SPYM 11 sh = 49.0% vs 50.0% target risk-off, in band)
Exits: none (PG -0.92%, WELL -1.18% today; both stops active; newsfeed 6h: 0 signals) | Retries: AMT, NUE, CMG, RTX not retried: SAT_SLOTS=0 (positions 2/2), dropped for today
Health: run 13:10 ET | preflight=0 | mode=PAPER | ks=0 | notify=n/a | perplexity=n/a

### 2026-12-31 - EOD Snapshot (Day 45, Thursday)
**Portfolio:** $1,901.21 | **Cash:** $537.04 (28.2%) | **Invested:** 71.8% (risk-off floor 45%, days below: 0) | **Day P&L:** $-15.64 (-0.82%) | **Phase P&L:** $-98.79 (-4.94%) | **SPY today:** -0.85% | **SPY phase:** -6.01% | **Regime:** risk-off

| Ticker | Role | Shares | Entry | Last | Day chg | Unrealized | % of equity | Stop |
|---|---|---|---|---|---|---|---|---|
| SPYM | core | 11 | 88.58 | 84.95 | -1.0% | $-39.88 (-4.1%) | 49.2% | - |
| WELL | satellite | 1 | 257.25 | 256.95 | -1.8% | $-0.30 (-0.1%) | 13.5% | trailing_stop 7%/hwm 267.67 (e408b62d) |
| PG | satellite | 1 | 163.28 | 172.77 | -0.6% | $9.49 (+5.8%) | 9.1% | trailing_stop 7%/hwm 178.24 (440e2534) |

**Fills today:** none
KS failing: none
MISSING_COMMITS: none
**Notes:** Quiet day, no orders; equity -0.82% vs SPY -0.85%, phase -4.94% vs SPY -6.01%. Both satellites stopped, MAINTENANCE none. Next session 2027-01-04 (01-01 market holiday); no blocking event until NFP 2027-01-08.
Health: run 16:37 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=n/a

### 2027-01-01 — market-open: SKIPPED (market closed)
- Preflight exit 30: not a trading day (NEXT_OPEN 2027-01-04).
Health: run 10:12 ET | preflight=30 | mode=PAPER | ks=n/a | notify=n/a | perplexity=n/a
### 2027-01-01 — midday: SKIPPED (market closed)
- Preflight exit 30: not a trading day (NEXT_OPEN 2027-01-04).
Health: run 13:10 ET | preflight=30 | mode=PAPER | ks=n/a | notify=n/a | perplexity=n/a

### 2027-01-01 — eod: SKIPPED (market closed)
Health: run 16:37 ET | preflight=30 | mode=PAPER | ks=n/a | notify=n/a | perplexity=n/a
