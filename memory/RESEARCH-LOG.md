# Research Log

One entry per trading day, written by the pre-market routine. Market-open executes the `CANDIDATE:` lines of today's entry; nothing else.
Read with `bash scripts/memtail.sh memory/RESEARCH-LOG.md 1` (today) — never the whole file. Phase 1 log: `memory/archive/phase1-2026/RESEARCH-LOG.md`.

## Entry format

```
## YYYY-MM-DD — Pre-market Research

### Preflight
NOW_ET=… | EVENT_TODAY=… | PAUSED=… | MISSING_COMMITS=…

### Regime and sectors
(paste `python3 scripts/screen.py sectors` output)

### Kill switches and core
(paste the ks.py lines: failing switches, ORDERS/BUYS/SAT flags, CORE, CORE_ACTION, MAINTENANCE)

### Screen
(paste the summary line + top-10 table of `python3 scripts/screen.py watchlist`)

### Yesterday's candidates
- SYM: FILLED / not filled: <reason> / dropped: <gate>

### Candidates (≥2, from ≥2 sectors)
#### 1. SYM — Name (sector ETF, rank N)
(paste `python3 scripts/screen.py candidate SYM` table, ending in its SCREEN_OK: line)
| G6 | PASS/FAIL | next earnings YYYY-MM-DD (confirmed/estimated) vs EARNINGS_OK_FROM — source [n] |
| G7 | PASS/FAIL | thesis in 2–3 sentences naming the specific driver |
- Catalysts last 7 days: … [n]
- Risk (what would make this wrong): …
CANDIDATE: SYM ref=123.45 stop_pct=8.2 sector=XLK g6=PASS g7=PASS
(only when G6 and G7 both passed — market-open can buy nothing else)

### Rejected screen passers
- SYM: G6 (earnings 2026-11-04) / G7 (no specific driver found) — one line each

### Decision
PLAN: core <CORE_ACTION summary or "in band">; satellites <SYM, SYM or none>
or
HOLD justified: core in band; every passer failed a named gate (see above)

Health: run HH:MM ET | preflight=N | mode=PAPER | ks=<n failing> | perplexity=ok|fallback
```

---

## 2026-10-27 — Phase 1b baseline (no research yet)
Log restarted for Phase 1b. First real entry is written by the first pre-market run.

## 2026-10-27 — Pre-market Research

NOTE: run executed at 15:37 ET (scheduled 07:07) — late; market open at run time. No orders in this routine.

### Preflight
NOW_ET=2026-10-27 15:37 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none

### Regime and sectors
```
REGIME risk-on | SPY 765.37 vs SMA200 727.39 (+5.2%) | 61 consecutive closes above | flip needs 3 consecutive closes on the other side
SECTORS (completed bars through 2026-10-26, feed sip; RS = return minus SPY)
| Rank | ETF | R21 | R63 | RS21 | RS63 | Score | Label |
|---|---|---|---|---|---|---|---|
| 1 | XLE | +12.3% | +21.0% | +13.0% | +17.7% | +15.34 | Leading |
| 2 | XLV | +5.0% | +7.2% | +5.8% | +3.9% | +4.84 | Leading |
| 3 | XLP | +7.2% | +1.0% | +8.0% | -2.3% | +2.85 | Leading/Improving |
| 4 | XLY | +3.3% | +1.6% | +4.1% | -1.7% | +1.20 | Leading/Improving |
| 5 | XLK | -5.1% | +8.9% | -4.3% | +5.6% | +0.65 | Neutral |
| 6 | XLB | +3.2% | -1.8% | +3.9% | -5.1% | -0.60 | Neutral/Improving |
| 7 | XLU | +7.7% | -6.5% | +8.5% | -9.8% | -0.68 | Neutral/Improving |
| 8 | XLF | +2.2% | -2.7% | +2.9% | -6.1% | -1.56 | Lagging/Improving |
| 9 | XLRE | +3.0% | -7.0% | +3.8% | -10.3% | -3.26 | Lagging/Improving |
| 10 | XLI | -2.0% | -8.5% | -1.3% | -11.8% | -6.54 | Lagging |
| 11 | XLC | -8.1% | -5.3% | -7.3% | -8.6% | -7.95 | Lagging |
```

### Kill switches and core
All 12 switches PASS (KS-1..11, PDT). ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=2 (positions 0/3, today 0/2, week 0/3)
REGIME risk-on (SPY 765.37 vs SMA200 727.39; 61 consecutive closes above)
CORE SPYM: 0 sh = $0.00 (0.0%) | target 75.0% | band +/-5pp
CORE_ACTION=BUY 17 SPYM limit 90.83 ($1,544.11) -> bash scripts/alpaca.sh order '{"symbol":"SPYM","qty":"17","side":"buy","type":"limit","limit_price":"90.83","time_in_force":"day","client_order_id":"core-2026-10-27"}'
SECTOR_COOLDOWNS=none | MAINTENANCE=none
(Note: ks.py shows start date 2026-10-28; Day-1 core buy not yet executed.)

### Screen
Screened 68 (0 no data) | pass G1 price 46 | G2 liquidity 68 | G3 trend 23 | G4 not-chasing 49 | G5 sector 46 | G8 size 44 | ALL 6
| # | Ticker | Sector (rank) | Close | R5 | R21 | R63 | RS63 | vs 52wH | Stop | Qty | Score |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | PLTR | XLK (5) | 198.84 | +2.4% | +4.8% | +61.0% | +57.7% | -6.6% | 9.2% | 1 | +60.46 |
| 2 | ABBV | XLV (2) | 286.74 | +1.4% | +8.5% | +8.9% | +5.6% | -1.6% | 7.0% | 1 | +10.26 |
| 3 | KO | XLP (3) | 92.70 | -0.8% | +5.6% | +5.0% | +1.7% | -2.8% | 7.0% | 3 | +4.88 |
| 4 | PM | XLP (3) | 201.87 | +0.4% | +6.0% | +0.8% | -2.5% | -4.1% | 7.0% | 1 | +0.92 |
| 5 | JNJ | XLV (2) | 266.30 | +4.9% | -1.8% | -0.2% | -3.5% | -5.3% | 7.0% | 1 | -3.99 |
| 6 | NUE | XLB (6) | 257.35 | -1.3% | +4.1% | -3.1% | -6.4% | -8.1% | 7.0% | 1 | -3.99 |
Near misses (one gate): NVDA G3; ORCL G3; ANET G3; AMZN G3; TJX G3; CMG G3; RTX G5; XOM G4; CVX G4; EOG G4; SLB G4; PG G8

### Yesterday's candidates
- none (Phase 1b Day 0; no prior candidates)

### Candidates (EARNINGS_OK_FROM=2026-11-04)

#### Rejected at G6
- PLTR (XLK): G6 FAIL — Q3 earnings 2026-11-02 confirmed (< 2026-11-04) [perplexity: vantagemarkets/marketscreener]
- ABBV (XLV): G6 FAIL — Q3 earnings 2026-10-30 confirmed (< 2026-11-04) [perplexity: barrons/alphastreet]
- PM (XLP): not checked — second XLP name; KO already covers XLP, JNJ/NUE give 3 sectors

#### 1. KO — Coca-Cola (XLP, rank 3)
CANDIDATE CHECK KO (XLP, sector rank 3) - completed bars through 2026-10-26, equity $2,000.00
| Gate | Result | Detail |
|---|---|---|
| G1 | PASS | close $92.70 vs cap $300.00 (15% of equity) |
| G2 | PASS | ADV20 $1525M vs $50M |
| G3 | PASS | close 92.70 > SMA50 89.20 > SMA200 81.71 (needs close > SMA50 > SMA200) |
| G4 | PASS | R5 -0.8% (max +15%); close 92.70 vs SMA20+2xATR 93.18 |
| G5 | PASS | XLP rank 3 (max 7); RS63 +1.7% (override > +5%) |
| G8 | PASS | ref 92.70; stop 7.0% (~86.21); target 105.68 (2:1); qty 3 = $278.10 (13.9% of equity, min 8%) |
Next: G6 (earnings) and G7 (thesis). Only if both pass, write the final line 'CANDIDATE: KO ref=92.70 stop_pct=7.0 sector=XLP g6=PASS g7=PASS'.
| G6 | PASS | reported Q3 today 2026-10-27; next report 2027-02-16 (estimated) >= 2026-11-04; last report <45d — source [investors.coca-colacompany.com] |
| G7 | PASS | Q3 beat (EPS $0.91 vs $0.88, revenue $13.35B vs $12.92B) and FY26 EPS growth guidance raised to >=11%; XLP is a top-3 sector and KO is a trend leader above SMA50>SMA200. Risk: North America volume flat, higher logistics costs, post-earnings gap/“sell the news” (TipRanks: slipped despite raise). |
CANDIDATE: KO ref=92.70 stop_pct=7.0 sector=XLP g6=PASS g7=PASS

#### 2. JNJ — Johnson & Johnson (XLV, rank 2)
CANDIDATE CHECK JNJ (XLV, sector rank 2) - completed bars through 2026-10-26, equity $2,000.00
| Gate | Result | Detail |
|---|---|---|
| G1 | PASS | close $266.30 vs cap $300.00 (15% of equity) |
| G2 | PASS | ADV20 $2027M vs $50M |
| G3 | PASS | close 266.30 > SMA50 265.32 > SMA200 245.78 (needs close > SMA50 > SMA200) |
| G4 | PASS | R5 +4.9% (max +15%); close 266.30 vs SMA20+2xATR 273.40 |
| G5 | PASS | XLV rank 2 (max 7); RS63 -3.5% (override > +5%) |
| G8 | PASS | ref 266.30; stop 7.0% (~247.66); target 303.58 (2:1); qty 1 = $266.30 (13.3% of equity, min 8%) |
Next: G6 (earnings) and G7 (thesis). Only if both pass, write the final line 'CANDIDATE: JNJ ref=266.30 stop_pct=7.0 sector=XLV g6=PASS g7=PASS'.
| G6 | PASS | next earnings 2027-01-20 (estimated) >= 2026-11-04; last report Oct (<45d) — source [theearningsmadness.com/company/JNJ] |
| G7 | PASS | Pharma oncology pipeline momentum (JNJ-6143 75-77% response, PROTEUS Phase 3 positive, Tremfya data) in XLV (rank 2, Leading) with price above SMA50>SMA200. Risk: Stelara erosion, MedTech slower growth, pricing/litigation; R21 -1.8% shows momentum is soft. |
CANDIDATE: JNJ ref=266.30 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 3. NUE — Nucor (XLB, rank 6)
CANDIDATE CHECK NUE (XLB, sector rank 6) - completed bars through 2026-10-26, equity $2,000.00
| Gate | Result | Detail |
|---|---|---|
| G1 | PASS | close $257.35 vs cap $300.00 (15% of equity) |
| G2 | PASS | ADV20 $304M vs $50M |
| G3 | PASS | close 257.35 > SMA50 252.48 > SMA200 221.89 (needs close > SMA50 > SMA200) |
| G4 | PASS | R5 -1.3% (max +15%); close 257.35 vs SMA20+2xATR 266.22 |
| G5 | PASS | XLB rank 6 (max 7); RS63 -6.4% (override > +5%) |
| G8 | PASS | ref 257.35; stop 7.0% (~239.34); target 293.38 (2:1); qty 1 = $257.35 (12.9% of equity, min 8%) |
Next: G6 (earnings) and G7 (thesis). Only if both pass, write the final line 'CANDIDATE: NUE ref=257.35 stop_pct=7.0 sector=XLB g6=PASS g7=PASS'.
| G6 | PASS | reported Q3 2026-10-26; next earnings 2027-01-25 (estimated) >= 2026-11-04 — source [simplywall.st/NUE] |
| G7 | PASS | Record Q3 shipments (7.2Mt), earnings more than doubled, Q4 guided flat-to-up, data-center structural-steel demand visible in order book, capex moderating -> FCF. Risk: steel pricing cyclicality; RS63 -6.4% (sector rank 6 passes G5). |
CANDIDATE: NUE ref=257.35 stop_pct=7.0 sector=XLB g6=PASS g7=PASS

### Decision
Core: BUY 17 SPYM (limit 90.83) per CORE_ACTION — market-open/next executes. Satellites: KO (XLP), JNJ (XLV), NUE (XLB) planned, 3 sectors; EVENT_TODAY=none so entries allowed. Sizing/slots (2 today) decided by ks.py --check. Late run flagged: pre-market executed 15:37 ET, same session as market open.

Health: run 15:37 ET | preflight=0 | mode=PAPER | ks=0 failing | notify=ok | perplexity=ok

## 2026-10-28 — Pre-market Research

### Preflight
NOW_ET=2026-10-28 07:18 | EVENT_TODAY=FOMC | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-11-05

### Regime and sectors
REGIME risk-on | SPY 769.66 vs SMA200 727.76 (+5.8%) | 61 consecutive closes above
Top sectors (bars through 2026-10-27): 1 XLE (+10.05) | 2 XLV (+3.18) | 3 XLK (+2.56) | 4 XLY | 5 XLP | 6 XLB | 7 XLU

### Kill switches and core
All 12 switches PASS. ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=2
REGIME risk-on
CORE SPYM: 0 sh = $0.00 (0.0%) | target 75.0% | band +/-5pp
CORE_ACTION=BUY 17 SPYM limit 90.68 ($1,541.56) -> bash scripts/alpaca.sh order '{"symbol":"SPYM","qty":"17","side":"buy","type":"limit","limit_price":"90.68","time_in_force":"day","client_order_id":"core-2026-10-28"}'
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | ALL 9
Top: PLTR (XLK), XLE, XOM (XLE), ABBV (XLV), XLV, KO (XLP), PM (XLP), XLP, JNJ (XLV)
Near misses: NVDA G3; ORCL G3; ANET G3; AMZN G3; TJX G3; CMG G3; CVX G4; COP G4; EOG G4; SLB G4; PG G8; CEG G3

### Yesterday's candidates
- KO: not filled: market-open/midday ran after the close (preflight 31), no entries. Re-screened today, passes.
- JNJ: not filled: same reason. Re-screened today, passes.
- NUE: not filled: same reason. Not in today's top-9 (G3/G4/G5 re-screen); dropped from today's list.

### Candidates
#### Rejected
- PLTR (XLK): G6 FAIL — earnings 2026-11-02 confirmed (< 2026-11-05) [yesterday's perplexity check, unchanged]
- ABBV (XLV): G6 FAIL — earnings 2026-10-30 confirmed (< 2026-11-05) [yesterday's check, unchanged]
- XOM (XLE): G6 FAIL — Q3 earnings 2026-10-30 confirmed, company-announced [perplexity: simplywall.st, 247wallst]
- XLV (XLV): not checked — same sector as JNJ; JNJ covers XLV
- PM (XLP): not checked — KO covers XLP

#### 1. XLE — Energy Select Sector SPDR (XLE, rank 1)
G1 PASS $68.21 vs cap $300 | G2 PASS ADV20 $2117M | G3 PASS 68.21 > SMA50 64.61 > SMA200 58.40 | G4 PASS R5 +0.4%, close 68.21 vs 69.10 | G5 PASS rank 1, RS63 +10.8% | G8 PASS stop 7.0% (~63.44), target 77.76, qty 4 = $272.84 (13.6%)
G6 PASS — sector ETF, no single earnings report of its own; largest holding XOM reports 2026-10-30 (noted as risk, not a gate: G6 applies to single-company reports).
G7 PASS — Oil leadership: WTI >$100 and Brent >$117 on Middle East supply risk (Oct 23), SPR at lowest since 1982 (Oct 26); XLE #1 sector, record high Oct 23, above SMA50>SMA200. Risk: ceasefire / reduced Middle East tension removes the crude premium; XOM earnings 10-30.
News feed: (none) for XLE-held names checked (XOM none).
CANDIDATE: XLE ref=68.21 stop_pct=7.0 sector=XLE g6=PASS g7=PASS

#### 2. JNJ — Johnson & Johnson (XLV, rank 2)
G1 PASS $268.73 vs cap $300 | G2 PASS ADV20 $2030M | G3 PASS 268.73 > SMA50 265.45 > SMA200 246.10 | G4 PASS R5 +3.6%, close 268.73 vs 273.23 | G5 PASS rank 2, RS63 -4.3% | G8 PASS stop 7.0% (~249.92), target 306.35, qty 1 = $268.73 (13.4%)
G6 PASS — next earnings 2027-01-20 (estimated) >= 2026-11-05; last report October (<45d) [perplexity: theearningsmadness.com/company/JNJ]
G7 PASS — Oncology pipeline momentum (JNJ-6143 12/16 responses, ERLEADA perioperative −62% recurrence/death, RYBREVANT FASPRO 77% ORR; possible approval by YE2026) in XLV (rank 2, Leading), price above SMA50>SMA200. Risk: 2027 EPS dilution ($1.36) from deals, MedTech growth, talc settlement; R63 vs SPY negative.
News feed: (none)
CANDIDATE: JNJ ref=268.73 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 3. KO — Coca-Cola (XLP, rank 5)
G1 PASS $91.18 vs cap $300 | G2 PASS ADV20 $1546M | G3 PASS 91.18 > SMA50 89.29 > SMA200 81.81 | G4 PASS R5 -2.5%, close 91.18 vs 93.52 | G5 PASS rank 5, RS63 -3.2% | G8 PASS stop 7.0% (~84.80), target 103.95, qty 3 = $273.54 (13.7%)
G6 PASS — reported Q3 2026-10-27; next report 2027-02 (Q4 results, 2027 guidance) >= 2026-11-05; last report <45d [perplexity: fidelity/cnbc 2026-10-27]
G7 PASS — Q3 beat (EPS $0.91 vs $0.88, rev $13.4B +7%), FY26 EPS growth guide raised to >=11%, KFC US fountain win from early 2027; XLP rank 5, above SMA50>SMA200. Risk: North America volume flat, logistics costs, post-earnings "sell the news".
CANDIDATE: KO ref=91.18 stop_pct=7.0 sector=XLP g6=PASS g7=PASS

### Decision
EVENT_TODAY=FOMC: market-open will NOT open new satellites today (G10). Core is not blocked: market-open buys 17 SPYM per CORE_ACTION (Day-1 core still unbought). Candidates XLE (XLE), JNJ (XLV), KO (XLP) = 3 sectors recorded for the next non-event session; refs must be re-screened then (ks.py takes ref from today's line only on today's entry).

Health: run 07:18 ET | preflight=0 | mode=PAPER | ks=0 failing | notify=ok | perplexity=ok

## 2026-10-29 — Pre-market Research

### Preflight
NOW_ET=2026-10-29 07:11 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-11-06

### Regime and sectors
REGIME risk-on | SPY 772.31 vs SMA200 728.15 (+6.1%) | 61 consecutive closes above
Top sectors (bars through 2026-10-28): 1 XLE (+11.07) | 2 XLV (+4.99) | 3 XLY (+1.54) | 4 XLP (+1.25) | 5 XLK (+0.85) | 6 XLB (+0.43) | 7 XLF (-1.40)

### Kill switches and core
All 12 switches PASS. ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=1 (positions 0/3, today 1/2, week 1/3)
REGIME risk-on (SPY 772.31 vs SMA200 728.15; 61 consecutive closes above)
CORE SPYM: 17 sh = $1,542.24 (77.1%) | target 75.0% | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none
Note: ks.py counts "entries today 1 / week 1" (the 10-28 core buy); it leaves SAT_SLOTS=1, so market-open can fill at most one satellite today.

### Screen
Screened 68 (0 no data) | ALL 11
Top: PLTR (XLK), XLE, ABBV (XLV), NUE (XLB), XLV, PM (XLP), XLK, JNJ (XLV), KO (XLP), XLP
Near misses: NVDA G3; ORCL G3; ANET G3; AMZN G3; TJX G3; CMG G3; BAC G3; SCHW G3; RTX G5; XOM G4; CVX G4; COP G4

### Yesterday's candidates
- XLE: not filled: FOMC (G10) blocked satellites 10-28. Re-screened today, passes.
- JNJ: not filled: FOMC (G10) + G11 spread 3.45%. Re-screened today, passes.
- KO: not filled: FOMC (G10). Re-screened today, passes.

### Candidates
#### Rejected
- PLTR (XLK): G6 FAIL — earnings 2026-11-02 confirmed (< 2026-11-06) [carried from 10-28 check]
- ABBV (XLV): G6 FAIL — earnings 2026-10-30 confirmed (< 2026-11-06) [carried from 10-28 check]
- XLV, XLK, XLP, PM: not checked in full — XLV covered by JNJ, XLP by KO, XLK's lone pass-through (PLTR) failed G6; PM screened OK but KO already covers XLP (backup only)

#### 1. XLE — Energy Select Sector SPDR (XLE, rank 1)
G1 PASS $68.45 vs cap $300.02 | G2 PASS ADV20 $2138M | G3 PASS 68.45 > SMA50 64.70 > SMA200 58.51 | G4 PASS R5 +0.4%, close 68.45 vs 69.26 | G5 PASS rank 1, RS63 +12.0% | G8 PASS stop 7.0% (~63.66), target 78.03, qty 4 = $273.80 (13.7%)
G6 PASS — sector ETF has no earnings report of its own (same treatment as 10-28). Risk noted, not a gate: largest holding XOM reports 2026-10-30 (confirmed) [perplexity: simplywall.st, yahoo finance].
G7 PASS — Oil leadership: WTI >$101 (Oct 28) on Iran/Houthi supply risk, XLE record high Oct 23, rank 1 sector, above SMA50>SMA200. Risk: de-escalation removes the crude premium; XOM+CVX ≈39% of fund with XOM earnings tomorrow.
News feed: (none)
SCREEN_OK: XLE ref=68.45 stop_pct=7.0 sector=XLE
CANDIDATE: XLE ref=68.45 stop_pct=7.0 sector=XLE g6=PASS g7=PASS

#### 2. JNJ — Johnson & Johnson (XLV, rank 2)
G1 PASS $271.04 vs cap $300.02 | G2 PASS ADV20 $2032M | G3 PASS 271.04 > SMA50 265.45 > SMA200 246.40 | G4 PASS R5 +5.1%, close 271.04 vs 273.83 | G5 PASS rank 2, RS63 +1.8% | G8 PASS stop 7.0% (~252.07), target 308.99, qty 1 = $271.04 (13.6%)
G6 PASS — next report January 2027 (estimated, date unconfirmed) >= 2026-11-06; last report October (<45d) [perplexity: trefis 2026-10-27, marketbeat 2026-10-26]
G7 PASS — Oncology pipeline momentum (JNJ-6143 75% response, ERLEADA PROTEUS −62% recurrence/death, RYBREVANT FASPRO >75% ORR; FDA decision possible by YE2026; Dec 8 business review) in XLV (rank 2), above SMA50>SMA200. Risk: deal dilution, MedTech growth, talc litigation; spread was wide at the 10-28 open.
News feed: (none)
SCREEN_OK: JNJ ref=271.04 stop_pct=7.0 sector=XLV
CANDIDATE: JNJ ref=271.04 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 3. KO — Coca-Cola (XLP, rank 4)
G1 PASS $91.73 vs cap $300.02 | G2 PASS ADV20 $1538M | G3 PASS 91.73 > SMA50 89.34 > SMA200 81.92 | G4 PASS R5 -1.0%, close 91.73 vs 93.74 | G5 PASS rank 4, RS63 -0.5% | G8 PASS stop 7.0% (~85.31), target 104.57, qty 3 = $275.19 (13.8%)
G6 PASS — reported Q3 2026-10-27; next report 2027-02-16 (estimated) >= 2026-11-06; last report <45d [perplexity: investing.com, cnbc 2026-10-27]
G7 PASS — Q3 beat (EPS $0.91 vs $0.88, rev $13.4B +7%), FY26 EPS growth guide raised to >=11%, KFC US win from Jan 2027, Citi/Piper PT $103; XLP rank 4, above SMA50>SMA200. Risk: North America volume flat, "sell the beat" reaction, 2027 FX headwind.
News feed: 10-27 12:00 ET KO bull m2 conf 0.65 earnings "Coca-Cola Raises Profit Outlook…" (consistent with thesis)
SCREEN_OK: KO ref=91.73 stop_pct=7.0 sector=XLP
CANDIDATE: KO ref=91.73 stop_pct=7.0 sector=XLP g6=PASS g7=PASS

#### 4. NUE — Nucor (XLB, rank 6)
G1 PASS $271.79 vs cap $300.02 | G2 PASS ADV20 $329M | G3 PASS 271.79 > SMA50 252.59 > SMA200 222.96 | G4 PASS R5 +2.7%, close 271.79 vs 272.50 | G5 PASS rank 6, RS63 +1.6% | G8 PASS stop 7.0% (~252.76), target 309.84, qty 1 = $271.79 (13.6%)
G6 PASS — reported Q3 2026-10-26; next report 2027-01-27 (estimated) >= 2026-11-06; last report <45d [perplexity: simplywall.st, marketbeat]
G7 PASS — Steel prices at highest since spring 2022, record shipments 7.2M tons, Q4 guided in line/above Q3, towers-and-structures backlog doubled into 2028, capex moderating. Risk: $124M startup costs persisting into 2027, EPS slight miss, G4 close to upper band (271.79 vs 272.50).
News feed: (none)
SCREEN_OK: NUE ref=271.79 stop_pct=7.0 sector=XLB
CANDIDATE: NUE ref=271.79 stop_pct=7.0 sector=XLB g6=PASS g7=PASS

### Decision
EVENT_TODAY=none: satellites allowed. SAT_SLOTS=1 → market-open fills at most one; rank order XLE (XLE), JNJ (XLV), KO (XLP), NUE (XLB). 4 candidates / 4 sectors. Core HOLD (in band), no core order.

Health: run 07:11 ET | preflight=0 | mode=PAPER | ks=0 failing | notify=ok | perplexity=ok

## 2026-10-30 — Pre-market Research

### Preflight
NOW_ET=2026-10-30 07:13 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-11-09

### Regime and sectors
REGIME risk-on | SPY 769.36 vs SMA200 728.53 (+5.6%) | 61 consecutive closes above
Top sectors (bars through 2026-10-29): 1 XLE (+11.62) | 2 XLV (+9.31) | 3 XLP (+4.61) | 4 XLB (+4.08) | 5 XLY (+1.49) | 6 XLU (+1.39) | 7 XLF (+1.38)

### Kill switches and core
All 12 switches PASS. ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=2 (positions 1/3, today 0/2, week 1/3)
REGIME risk-on (SPY 769.36 vs SMA200 728.53; 61 consecutive closes above)
CORE SPYM: 14 sh = $1,255.66 (63.2%) | target 64.5% | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | ALL 7
Top: PLTR (XLK), ABBV (XLV), XLE (held), PG (XLP), PM (XLP), KO (XLP), XLP
Near misses: AMZN G3; TJX G3; CMG G3; BAC G3; SCHW G3; JNJ G4; XOM G4; CVX G4; EOG G4; SLB G4; NEE G3; CEG G3

### Yesterday's candidates
- XLE: FILLED 3 @ 68.78, stop f301574d live.
- JNJ: dropped: G8 qty 0 / no slot / G11 spread 4.54%; today fails G4.
- KO: not filled: no slot after XLE; re-screened today, passes.
- NUE: dropped: no slot / G11 spread 5.09%; absent from today's pass list.

### Candidates
#### Rejected
- PLTR (XLK): G6 FAIL — earnings 2026-11-02 (estimated, not confirmed) < 2026-11-09 [perplexity: marketbeat]
- ABBV (XLV): G6 FAIL — earnings 2026-10-30 confirmed (today) [perplexity: AbbVie]
- XLE: G0 FAIL — already held
- XLV: G4 FAIL — close 184.04 vs SMA20+2xATR 181.06
- XLP (ETF): screen OK; not checked further — single-stock XLP names cover the sector (backup only)

#### 1. PG — Procter & Gamble (XLP, rank 3)
G1 PASS $160.59 vs cap $298.16 | G2 PASS ADV20 $1555M | G3 PASS 160.59 > SMA50 149.62 > SMA200 148.85 | G4 PASS R5 -3.0%, close 160.59 vs 161.82 | G5 PASS rank 3, RS63 +8.2% | G8 PASS stop 7.0% (~149.35), target 183.07, qty 1 = $160.59 (8.1%)
G6 PASS — reported Q1 FY27 ~2026-10-24; next 2027-01-20 (estimated) >= 2026-11-09; last report <45d [perplexity: stockrow, yahoo finance]
G7 PASS — Q1 beat (adj EPS $2.00, organic sales +4%), Freedom Broker upgrade to Buy, BNP PT $189; XLP rank 3, above SMA50>SMA200. Risk: input-cost/FX headwind raised to ~11% of core EPS, Health Care volume -2.9%.
News feed: (none)
SCREEN_OK: PG ref=160.59 stop_pct=7.0 sector=XLP
CANDIDATE: PG ref=160.59 stop_pct=7.0 sector=XLP g6=PASS g7=PASS

#### 2. PM — Philip Morris International (XLP, rank 3)
G1 PASS $208.50 vs cap $298.16 | G2 PASS ADV20 $914M | G3 PASS 208.50 > SMA50 193.80 > SMA200 181.69 | G4 PASS R5 +3.4%, close 208.50 vs 210.55 | G5 PASS rank 3, RS63 +6.3% | G8 PASS stop 7.0% (~193.91), target 237.69, qty 1 = $208.50 (10.5%)
G6 PASS — reported Q3 2026-10-23; next 2027-02-04 (estimated) >= 2026-11-09; last report <45d [perplexity: investbamboo]
G7 PASS — Q3 beat (adj EPS $2.36 vs +$0.06), smoke-free growth (IQOS/ZYN), dividend +8.8%, Argus PT $220; XLP rank 3, above SMA50>SMA200. Risk: US ZYN investment/pricing pressure on Q4 operating income, Ukraine disruption.
News feed: (none)
SCREEN_OK: PM ref=208.50 stop_pct=7.0 sector=XLP
CANDIDATE: PM ref=208.50 stop_pct=7.0 sector=XLP g6=PASS g7=PASS

#### 3. KO — Coca-Cola (XLP, rank 3)
G1 PASS $92.82 vs cap $298.16 | G2 PASS ADV20 $1531M | G3 PASS 92.82 > SMA50 89.39 > SMA200 82.02 | G4 PASS R5 -2.6%, close 92.82 vs 94.12 | G5 PASS rank 3, RS63 +3.0% | G8 PASS stop 7.0% (~86.32), target 105.81, qty 3 = $278.46 (14.0%)
G6 PASS — reported Q3 2026-10-27; next 2027-02-12 (estimated) >= 2026-11-09; last report <45d [perplexity: investors.coca-colacompany.com, cnbc 2026-10-27]
G7 PASS — Q3 beat (EPS $0.91 vs $0.88, rev $13.4B), FY26 comp EPS growth guide raised to >=11%, FCF guide >=$13.0B, KFC US win from Jan 2027. Risk: 2027 FX headwind, Africa bottler sale dilution, post-rally "sell the beat".
News feed: 10-28 17:32 ET KO bull m1 conf 0.50 earnings "Files Q3 2026 Quarterly Report" (neutral/consistent)
SCREEN_OK: KO ref=92.82 stop_pct=7.0 sector=XLP
CANDIDATE: KO ref=92.82 stop_pct=7.0 sector=XLP g6=PASS g7=PASS

### Decision
EVENT_TODAY=none: satellites allowed. SAT_SLOTS=2; rank order PG, PM, KO (all XLP; sector cap 2 positions / 25% applies). Pipeline minimum NOT met on sectors: 3 candidates but only 1 sector (XLP). Every other screen passer rejected above with its failing gate (PLTR G6, ABBV G6, XLE G0, XLV G4); no other name passed the screen. Core HOLD (in band), no core order.

Health: run 07:13 ET | preflight=0 | mode=PAPER | ks=0 failing | notify=ok | perplexity=ok

## 2026-11-02 — Pre-market Research

### Preflight
NOW_ET=2026-11-02 07:30 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-11-10

### Regime and sectors
REGIME risk-on | SPY 755.72 vs SMA200 728.85 (+3.7%) | 61 consecutive closes above
Top sectors (bars through 2026-10-30): 1 XLE (+16.06) | 2 XLV (+13.26) | 3 XLP (+9.01) | 4 XLB (+6.69) | 5 XLU (+4.35) | 6 XLF (+2.76) | 7 XLY (+2.49)

### Kill switches and core
All 12 switches PASS. ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 3/3, today 0/2, week 0/3)
REGIME risk-on (SPY 755.72 vs SMA200 728.85; 61 consecutive closes above)
CORE SPYM: 12 sh = $1,071.96 (54.2%) | target 55.0% | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | ALL 7
Top: ABBV (XLV), PG (XLP, held), PM (XLP), KO (XLP, held), NUE (XLB), JNJ (XLV), XLF
Near misses: PLTR G3; AMZN G3; TJX G3; BAC G3; SCHW G3; XOM G4; CVX G4; EOG G4; SLB G4; CEG G3; VST G3; FCX G3

### Yesterday's candidates (10-30 plan)
- PG: FILLED 1 @ 163.28, stop 440e2534 live.
- KO: FILLED 2 @ 94.525, stop 47621c1f live.
- PM: not filled: G11 spread 5.06% at open; re-check midday G9 no slots/XLP cap. Dropped.

### Candidates
(Screen tables: all G1-G5, G8 PASS for each; see screen.py candidate output 2026-11-02.)
#### Rejected / not used
- PG, KO: G0 FAIL — already held
- PM (XLP): screen OK but XLP sector cap (2 positions) reached; not checked further for G6/G7
- XLF (ETF): screen OK; backup only, not checked further (3 stock candidates from 2 sectors found)

#### 1. ABBV — AbbVie (XLV, rank 2)
G1 PASS $294.89 vs cap $296.82 | G2 PASS ADV20 $1488M | G3 PASS 294.89 > SMA50 269.29 > SMA200 237.10 | G4 PASS R5 +3.2%, close 294.89 vs 295.44 | G5 PASS rank 2, RS63 +20.6% | G8 PASS stop 7.0% (~274.25), target 336.17, qty 1 = $294.89 (14.9%)
G6 PASS — next report 2027-02-03 (estimated) >= 2026-11-10; Q3 reported 2026-10-30 [perplexity: theearningsmadness]
G7 PASS — Q3 beat (adj EPS $3.82, rev $17.4B), FY26 EPS outlook raised, Skyrizi +22.9%, Breakthrough designations, Apogee acquisition closed; XLV rank 2 above SMA50>SMA200. Risk: post-earnings run at 52w high (-1.3%), price near the G1 cap.
News feed: (none)
CANDIDATE: ABBV ref=294.89 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 2. NUE — Nucor (XLB, rank 4)
G1 PASS $273.87 vs cap $296.82 | G2 PASS ADV20 $338M | G3 PASS 273.87 > SMA50 253.79 > SMA200 223.99 | G4 PASS R5 +6.1%, close 273.87 vs 276.06 | G5 PASS rank 4, RS63 +5.1% | G8 PASS stop 7.0% (~254.70), target 312.21, qty 1 = $273.87 (13.8%)
G6 PASS — next report 2027-01-26 (estimated) >= 2026-11-10; Q3 reported 2026-10-26 [perplexity: fiscal.ai]
G7 PASS — Q3 EPS $5.80, record shipments, ASP +18.7% y/y, Q4 guided in line/above Q3, backlog extended into 2028, PT raises (Barclays $320). Risk: commissioning costs/startup margin headwind into 2027; prior spread issues at open (5.09% on 10-30).
News feed: (none)
CANDIDATE: NUE ref=273.87 stop_pct=7.0 sector=XLB g6=PASS g7=PASS

#### 3. JNJ — Johnson & Johnson (XLV, rank 2)
G1 PASS $273.20 vs cap $296.82 | G2 PASS ADV20 $1990M | G3 PASS 273.20 > SMA50 265.60 > SMA200 246.99 | G4 PASS R5 +3.6%, close 273.20 vs 276.27 | G5 PASS rank 2, RS63 +7.6% | G8 PASS stop 7.0% (~254.08), target 311.45, qty 1 = $273.20 (13.8%)
G6 PASS — next report 2027-01-26 (estimated) >= 2026-11-10; last report <45d [perplexity: barrons]
G7 PASS — Q3 rev $25.4B, 2026 guidance raised, oncology data (amivantamab SC, Erleada PROTEUS), new 12-month high; XLV rank 2 above SMA50>SMA200. Risk: near highs after a run; sector concentration with ABBV (XLV cap 2).
News feed: (none)
CANDIDATE: JNJ ref=273.20 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

### Decision
EVENT_TODAY=none, but SAT_SLOTS=0 (3/3 positions: XLE, KO, PG): no new satellite entries unless a slot frees (stop-out). Pipeline minimum met: 3 candidates, 2 sectors (XLV, XLB). Core HOLD (in band), no core order. Next: NFP 2026-11-06 blocks entries.

Health: run 07:30 ET | preflight=0 | mode=PAPER | ks=0 failing | notify=ok | perplexity=ok

## 2026-11-03 — Pre-market Research

### Preflight
NOW_ET=2026-11-03 07:10 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-11-11

### Regime and sectors
REGIME risk-on | SPY 752.10 vs SMA200 729.15 (+3.1%) | 61 consecutive closes above
Top sectors (bars through 2026-11-02): 1 XLV (+14.87) | 2 XLE (+13.37) | 3 XLP (+11.98) | 4 XLB (+8.91) | 5 XLU (+6.71) | 6 XLY (+6.02) | 7 XLF (+5.91)

### Kill switches and core
All 12 switches PASS. ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 3/3, today 0/2, week 0/3)
REGIME risk-on (SPY 752.10 vs SMA200 729.15; 61 consecutive closes above)
CORE SPYM: 12 sh = $1,060.30 (53.9%) | target 55.0% | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | ALL 11
Top: COP (XLE), CVX (XLE), ABBV (XLV), XOM (XLE), XLE (held), PM (XLP), PG (held), EOG (XLE), NUE (XLB), JNJ (XLV)
Near misses: PLTR G3; AMZN G3; TJX G3; BAC G3; SCHW G3; SLB G3; KO G4; CEG G3; VST G3; FCX G3; NEM G3; AMT G3

### Candidates
(screen.py candidate tables 2026-11-03: G1-G5, G8 PASS for COP, ABBV, NUE, JNJ, PM.)
#### Rejected / not used
- COP (XLE): G6 FAIL — earnings 2026-11-05 confirmed < EARNINGS_OK_FROM 2026-11-11 [simplywall.st / alphastreet]
- CVX, XOM, EOG (XLE): not checked — XLE already held; COP covered the sector and failed G6
- PM (XLP): screen OK; XLP holds 2 (KO, PG) = sector cap; not checked further
- PG, XLE: G0 FAIL — held

#### 1. ABBV — AbbVie (XLV, rank 1)
G1 PASS $288.84 vs cap $294.87 | G2 PASS ADV20 $1516M | G3 PASS 288.84 > 269.77 > 237.46 | G4 PASS R5 +0.7%, close 288.84 vs 296.45 | G5 PASS rank 1, RS63 +21.0% | G8 PASS stop 7.0% (~268.62), target 329.28, qty 1 = $288.84 (14.7%)
G6 PASS — next report 2027-02-03 (estimated) >= 2026-11-11; Q3 reported 2026-10-30 [perplexity: theearningsmadness]
G7 PASS — Q3 beat (adj EPS $3.82, rev $17.4B), FY26 EPS outlook raised to $13.95–13.99, Skyrizi/Rinvoq growth, etentamig BLA accepted (10-29), Barclays PT $325 (11-02). XLV rank 1, trend intact. Risk: near 52w high and near the G1 price cap.
News feed: (none)
CANDIDATE: ABBV ref=288.84 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 2. NUE — Nucor (XLB, rank 4)
G1 PASS $277.65 vs cap $294.87 | G2 PASS ADV20 $343M | G3 PASS 277.65 > 254.47 > 224.51 | G4 PASS R5 +7.9%, close 277.65 vs 278.86 | G5 PASS rank 4, RS63 +3.8% (rank <=7) | G8 PASS stop 7.0% (~258.21), target 316.52, qty 1 = $277.65 (14.1%)
G6 PASS — next report 2027-01-25 (estimated) >= 2026-11-11; Q3 reported 2026-10-27 [perplexity: zacks]
G7 PASS — Strongest quarter in 3+ yrs (EPS $5.80, record shipments), Q4 guided flat to higher, towers/structures backlog into 2028, new mills shipping, PT raises (Barclays $320, BofA $300). Risk: startup costs ($124M) and close to G4 chase limit (close 277.65 vs 278.86).
News feed: 11-02 14:01 ET bull — Nucor Secures Automotive Steel Contract with General Motors (conf 0.55).
CANDIDATE: NUE ref=277.65 stop_pct=7.0 sector=XLB g6=PASS g7=PASS

#### 3. JNJ — Johnson & Johnson (XLV, rank 1)
G1 PASS $270.56 vs cap $294.87 | G2 PASS ADV20 $1975M | G3 PASS 270.56 > 265.61 > 247.24 | G4 PASS R5 +1.6%, close 270.56 vs 275.32 | G5 PASS rank 1, RS63 +8.6% | G8 PASS stop 7.0% (~251.62), target 308.44, qty 1 = $270.56 (13.8%)
G6 PASS — next report 2027-01-26 (estimated) >= 2026-11-11; last report 2026-10-27 (<45d) [perplexity: barrons]
G7 PASS — Q3 beat, FY26 guidance reaffirmed; oncology (amivantamab SC, Erleada), icotrokinra Ph2b UC hit (11-02), MedTech data; 12-month high; Enterprise Business Review 2026-12-08. Risk: XLV concentration with ABBV (sector cap 2), Stelara erosion.
News feed: (none)
CANDIDATE: JNJ ref=270.56 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

### Decision
EVENT_TODAY=none, but SAT_SLOTS=0 (3/3: XLE, KO, PG): no new satellite entries unless a slot frees (stop-out). Pipeline minimum met: 3 candidates, 2 sectors (XLV, XLB). Core HOLD (in band), no core order. NFP 2026-11-06 blocks entries.

Health: run 07:10 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-11-04 — Pre-market Research

### Preflight
NOW_ET=2026-11-04 07:13 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-11-12

### Regime and sectors
REGIME risk-on | SPY 754.35 vs SMA200 729.47 (+3.4%) | 61 consecutive closes above
Top sectors (bars through 2026-11-03): 1 XLV (+13.35) | 2 XLE (+13.04) | 3 XLP (+9.33) | 4 XLU (+6.37) | 5 XLB (+5.40) | 6 XLY (+4.90) | 7 XLF (+4.70)

### Kill switches and core
All 12 switches PASS. ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 3/3, today 0/2, week 0/3)
REGIME risk-on (SPY 754.35 vs SMA200 729.47; 61 consecutive closes above)
CORE SPYM: 12 sh = $1,074.48 (54.3%) | target 55.0% | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | ALL 11
Top: COP (XLE), CVX (XLE), XOM (XLE), ABBV (XLV), XLE (held), PG (held), PM (XLP), KO (held), XLP, JNJ (XLV)
Near misses: PLTR G3; AMZN G3; EOG G8; SLB G3; SO G3; CEG G3; VST G3; FCX G3; NEM G3

### Candidates
(screen.py candidate tables 2026-11-04: G1-G5, G8 PASS for ABBV, CVX, XOM, JNJ, COP.)
#### Rejected / not used
- COP (XLE): G6 FAIL — earnings 2026-11-05 confirmed (< EARNINGS_OK_FROM 2026-11-12) [simplywall.st / alphastreet, per 11-03 check]
- PG, XLE, KO: G0 FAIL — held. PM, XLP: XLP holds 2 (KO, PG) = sector cap; not checked further.

#### 1. ABBV — AbbVie (XLV, rank 1)
G1 PASS $286.00 vs cap $296.92 | G2 PASS ADV20 $1533M | G3 PASS 286.00 > 270.20 > 237.81 | G4 PASS R5 -0.1%, close 286.00 vs 296.79 | G5 PASS rank 1, RS63 +18.2% | G8 PASS stop 7.0% (~265.98), target 326.04, qty 1 = $286.00 (14.4%)
G6 PASS — next report 2027-02-03 (estimated) >= 2026-11-12; Q3 reported 2026-10-30 [perplexity: theearningsmadness / marketbeat]
G7 PASS — Q3 beat, FY26 EPS guidance raised, Skyrizi/Rinvoq growth, etentamig BLA accepted; XLV rank 1 and trend intact (carried from 11-03 research). Risk: near 52w high and near the G1 price cap.
News feed: (none)
CANDIDATE: ABBV ref=286.00 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 2. CVX — Chevron (XLE, rank 2)
G1 PASS $225.27 vs cap $296.92 | G2 PASS ADV20 $1729M | G3 PASS 225.27 > 214.04 > 193.94 | G4 PASS R5 -1.3%, close 225.27 vs 233.57 | G5 PASS rank 2, RS63 +22.9% | G8 PASS stop 7.0% (~209.50), target 256.81, qty 1 = $225.27 (11.4%)
G6 PASS — next report 2027-01-29 (estimated) >= 2026-11-12; Q3 reported 2026-10-30 [perplexity: theearningsmadness, source updated 2026-11-03]
G7 PASS — Q3 beat (adj EPS $5.28 vs $4.89), downstream earnings $3.58B, net debt -$7.8B, William Blair upgrade to Buy (10-28), Venezuela and Iraq West Qurna-2 growth. Sector XLE rank 2, strong trend. Risk: oil-price sensitivity; Middle East security headlines (execs cancelled ADIPEC travel 11-03).
News feed: 11-03 09:32 ET bull — Iraq Reaches Agreement with Chevron on West Qurna-2 Oilfield (conf 0.55).
CANDIDATE: CVX ref=225.27 stop_pct=7.0 sector=XLE g6=PASS g7=PASS

#### 3. JNJ — Johnson & Johnson (XLV, rank 1)
G1 PASS $266.17 vs cap $296.92 | G2 PASS ADV20 $1990M | G3 PASS 266.17 > 265.47 > 247.48 | G4 PASS R5 -1.0%, close 266.17 vs 275.94 | G5 PASS rank 1, RS63 +5.3% | G8 PASS stop 7.0% (~247.54), target 303.43, qty 1 = $266.17 (13.4%)
G6 PASS — next report 2027-01-26 (estimated) >= 2026-11-12; last report 2026-10-27 (<45d) [perplexity: barrons, updated 2026-11-01]
G7 PASS — Q3 beat, FY26 guidance reaffirmed; oncology and icotrokinra Ph2b UC data (11-02); XLV rank 1 (carried from 11-03). Risk: thin margin over SMA50 (266.17 vs 265.47); XLV concentration with ABBV; Stelara erosion.
News feed: (none)
CANDIDATE: JNJ ref=266.17 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 4. XOM — Exxon Mobil (XLE, rank 2)
G1 PASS $177.46 vs cap $296.92 | G2 PASS ADV20 $2199M | G3 PASS 177.46 > 168.32 > 155.09 | G4 PASS R5 -1.4%, close 177.46 vs 186.34 | G5 PASS rank 2, RS63 +19.0% | G8 PASS stop 7.0% (~165.04), target 202.30, qty 1 = $177.46 (9.0%)
G6 PASS — next report 2027-01-29 (estimated) >= 2026-11-12; Q3 reported 2026-10-30 [perplexity: theearningsmadness, updated 2026-11-04]
G7 PASS — Q3 beat ($15.4B, refining-led), $20B 2027 buyback, dividend +3.9%, Rovuma/Papua LNG stake increases, Kashagan claim dismissed; XLE rank 2. Risk: oil sensitivity; DZ Bank downgrade to Sell (11-04 06:31 ET).
News feed: 11-04 06:31 ET bear — DZ Bank Downgrades Exxon Mobil to Sell (conf 0.52); 11-02 07:31 ET bull — Rovuma/Papua LNG stakes (conf 0.55). Input to G7 only, not a gate.
CANDIDATE: XOM ref=177.46 stop_pct=7.0 sector=XLE g6=PASS g7=PASS

### Yesterday's candidates (11-03)
- ABBV: not filled — G8 qty 0 (budget), G9 no slots 3/3
- NUE: not filled — G8 qty 0, G9 no slots; not in today's top-10
- JNJ: not filled — G8 qty 0, G9 no slots
- COP: dropped — G6 (earnings 11-05)

### Decision
EVENT_TODAY=none. Pipeline minimum met: 4 candidates, 2 sectors (XLV, XLE). SAT_SLOTS=0 (3/3: XLE, KO, PG), so no new entries unless a slot frees; also cash $349.37 vs ~$250 budget after reserve makes qty 0 likely (as on 11-03). Core HOLD (54.3%, in band), no core order. NFP 2026-11-06 blocks entries.

Health: run 07:13 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-11-05 — Pre-market Research

### Preflight
NOW_ET=2026-11-05 07:10 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-11-13

### Regime and sectors
REGIME risk-on | SPY 766.81 vs SMA200 729.91 (+5.1%) | 61 consecutive closes above
Top sectors (bars through 2026-11-04): 1 XLV (+15.32) | 2 XLP (+11.11) | 3 XLY (+7.44) | 4 XLF (+6.91) | 5 XLB (+6.75) | 6 XLRE (+6.14) | 7 XLE (+5.33)

### Kill switches and core
All 12 switches PASS. ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 3/3, today 0/2, week 1/3)
REGIME risk-on (SPY 766.81 vs SMA200 729.91; 61 consecutive closes above)
CORE SPYM: 12 sh = $1,085.28 (54.2%) | target 55.0% | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | ALL 9
Top: ABBV (held), COP (XLE), PM (XLP), CVX (XLE), KO (held), JNJ (XLV), XOM (XLE), NUE (XLB), AMZN (XLY)
Near misses: PLTR G3; TJX G3; BAC G3; SCHW G3; EOG G3; SLB G3; PG G4; FCX G3; NEM G3; PLD G3; AMT G3; WELL G4

### Candidates
(screen.py candidate tables 2026-11-05: G1-G5, G8 PASS for CVX, JNJ, PM, XOM, NUE.)
#### Rejected / not used
- ABBV, KO: G0 FAIL — held.
- COP (XLE): G6 FAIL — earnings 2026-11-05 confirmed (< EARNINGS_OK_FROM 2026-11-13) [11-03/11-04 check; not re-queried]
- NUE (XLB): screen passes (ref 267.91, stop 7.6%) but G6/G7 not checked — two sectors' worth of candidates already complete; first in line if one drops.

#### 1. JNJ — Johnson & Johnson (XLV, rank 1)
G1 PASS $276.32 vs cap $300.49 | G2 PASS ADV20 $2053M | G3 PASS 276.32 > 265.53 > 247.77 | G4 PASS R5 +1.9%, close 276.32 vs 277.03 | G5 PASS rank 1, RS63 +7.8% | G8 PASS stop 7.0% (~256.98), target 315.00, qty 1 = $276.32 (13.8%)
G6 PASS — next report 2027-01-26 (estimated) >= 2026-11-13 [perplexity: tradytics/barrons, updated 2026-11-01..05]
G7 PASS — XLV rank 1; Q3 beat, FY26 guidance reaffirmed; Tremfya/Rybrevant/Shockwave data flow; Enterprise Business Review 2026-12-08. Risk: close only 0.9% over G4 ceiling (276.32 vs 277.03), Stelara erosion, XLV concentration with held ABBV.
News feed: (none)
CANDIDATE: JNJ ref=276.32 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 2. PM — Philip Morris International (XLP, rank 2)
G1 PASS $211.28 vs cap $300.49 | G2 PASS ADV20 $938M | G3 PASS 211.28 > 195.22 > 182.45 | G4 PASS R5 +4.3%, close 211.28 vs 214.01 | G5 PASS rank 2, RS63 +12.6% | G8 PASS stop 7.0% (~196.49), target 240.86, qty 1 = $211.28 (10.5%)
G6 PASS — next report 2027-02-05 (estimated) >= 2026-11-13 [perplexity: tradytics, updated 2026-11-05]
G7 PASS — Q3 beat (adj EPS $2.36, organic revenue +7.1%, op income +10.5%), smoke-free/ZYN/IQOS growth, analyst target raises (Jefferies, Stifel); XLP rank 2, 12-month high 10-30. Risk: ZYN price cuts and US investment pressure near-term profit; Baltimore litigation; XLP already holds KO + PG (sector cap 2 — G9 will block at execution unless a staple exits).
News feed: (none)
CANDIDATE: PM ref=211.28 stop_pct=7.0 sector=XLP g6=PASS g7=PASS

#### 3. CVX — Chevron (XLE, rank 7)
G1 PASS $216.96 vs cap $300.49 | G2 PASS ADV20 $1796M | G3 PASS 216.96 > 214.38 > 194.20 | G4 PASS R5 -5.3%, close 216.96 vs 234.91 | G5 PASS rank 7 (max 7), RS63 +14.9% | G8 PASS stop 7.0% (~201.77), target 247.33, qty 1 = $216.96 (10.8%)
G6 PASS — next report 2027-01-29 (estimated) >= 2026-11-13 [perplexity: theearningsmadness, updated 2026-11-04]
G7 PASS — Q3 beat (adj EPS $5.28), refining >$4.9B at ~98% utilisation, Venezuela $7B program, Egypt/Argentina growth; RS63 +14.9%. Risk: oil sensitivity, US–Iran headlines; sector rank 7 is the G5 limit (RS63 override applies).
News feed: 11-03 09:32 ET bull — Iraq Reaches Agreement with Chevron on West Qurna-2 (conf 0.55).
CANDIDATE: CVX ref=216.96 stop_pct=7.0 sector=XLE g6=PASS g7=PASS

#### 4. XOM — Exxon Mobil (XLE, rank 7)
G1 PASS $169.27 vs cap $300.49 | G2 PASS ADV20 $2338M | G3 PASS 169.27 > 168.49 > 155.28 | G4 PASS R5 -7.0%, close 169.27 vs 187.31 | G5 PASS rank 7 (max 7), RS63 +9.5% | G8 PASS stop 7.0% (~157.42), target 192.97, qty 1 = $169.27 (8.4%)
G6 PASS — next report 2027-01-29 (estimated) >= 2026-11-13 [perplexity: theearningsmadness, updated 2026-11-04]
G7 PASS — Q3 beat ($15.4B), $20B 2027 buyback, Rovuma/Papua LNG stake increases, Evercore target $200; RS63 +9.5%. Risk: DZ Bank downgrade to Sell (11-04 06:31 ET); oil sensitivity; thin margin over SMA50 (169.27 vs 168.49).
News feed: 11-04 06:31 ET bear — DZ Bank downgrades Exxon to Sell (conf 0.52). Input to G7 only, not a gate.
CANDIDATE: XOM ref=169.27 stop_pct=7.0 sector=XLE g6=PASS g7=PASS

### Yesterday's candidates (11-04)
- ABBV: FILLED — 1 @ 284.78, stop a306f4a4 (new, 7%)
- CVX: not filled — G8 qty 0 (budget), G9 no slots 3/3
- JNJ: not filled — G8 qty 0, G9 no slots 3/3
- XOM: not filled — G8 qty 0, G9 no slots; G11 spread 1.59% at open

### Decision
EVENT_TODAY=none (NFP is 2026-11-06, not today). Pipeline minimum met: 4 candidates, 3 sectors (XLV, XLP, XLE). SAT_SLOTS=0 (3/3: ABBV, KO, PG), cash $258.58 vs reserve — no new entries unless a slot frees; XLP is also at the 2-position sector cap, so PM cannot be bought regardless. Core HOLD (54.2%, in band), no core order.

Health: run 07:10 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-11-06 — Pre-market Research

### Preflight
NOW_ET=2026-11-06 07:11 | EVENT_TODAY=NFP | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-11-16

### Regime and sectors
REGIME risk-on | SPY 733.00 vs SMA200 730.15 (+0.4%) | 61 consecutive closes above | flip needs 3 consecutive closes on the other side
Top sectors (bars through 2026-11-05): 1 XLV (+16.02) | 2 XLP (+14.89) | 3 XLRE (+9.29) | 4 XLF (+8.85) | 5 XLB (+8.37) | 6 XLU (+7.70) | 7 XLE (+7.67)

### Kill switches and core
All 12 switches PASS. ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 3/3, today 0/2, week 1/3)
REGIME risk-on (SPY 733.00 vs SMA200 730.15; 61 consecutive closes above)
CORE SPYM: 12 sh = $1,038.81 (53.8%) | target 55.0% | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | ALL 8
Top: ABBV (held), XLV, KO (held), WELL (XLRE), NEM (XLB), PM (XLP), JNJ (XLV), XLF
Near misses: AMZN G5; BAC G3; SCHW G3; XOM G3; CVX G3; COP G3; EOG G3; SLB G3; PG G4; SO G3; CEG G3; VST G3

### Candidates (screen.py candidate tables 2026-11-06: G1-G5, G8 PASS for WELL, NEM, PM, JNJ, XLF)
#### Rejected / not used
- ABBV, KO: G0 FAIL — held.
- XLV, XLF: screen passes (XLF ref 57.50) but G6/G7 not checked — four candidates already complete.
- CVX, XOM, COP (XLE): dropped — G3 FAIL today (close fell below SMA50).

#### 1. WELL — Welltower (XLRE, rank 3)
G1 PASS $245.43 vs cap $289.85 | G2 PASS ADV20 $719M | G3 PASS 245.43 > 233.68 > 219.58 | G4 PASS R5 +5.3%, close 245.43 vs 248.49 | G5 PASS rank 3, RS63 +8.8% | G8 PASS stop 7.0% (~228.25), target 279.79, qty 1 = $245.43 (12.7%)
G6 PASS — next report 2027-02-08 (estimated) >= 2026-11-16 [perplexity: morningstar]
G7 PASS — XLRE rank 3; Q3 same-store NOI +15.8%, FFO guidance midpoint raised $0.10 to $6.50 (11-05), Evercore PT 265. Risk: close only 1.2% under G4 ceiling; rate sensitivity.
News feed: (none)
CANDIDATE: WELL ref=245.43 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

#### 2. NEM — Newmont (XLB, rank 5)
G1 PASS $119.71 | G2 PASS ADV20 $760M | G3 PASS 119.71 > 119.12 > 112.38 | G4 PASS R5 +7.1%, close 119.71 vs 123.41 | G5 PASS rank 5, RS63 +11.2% | G8 PASS stop 7.8% (~110.37), target 138.40, qty 2 = $239.42 (12.4%)
G6 PASS — next report 2027-01-27 (estimated); last report 2026-10-22 (<45 days) [perplexity: simplywall.st/yahoo]
G7 PASS — XLB rank 5, realised gold prices >20% y/y, 2026 production guidance maintained (5.26Moz), Q4 higher-grade ramp-ups. Risk: thin margin over SMA50 (0.5%), gold-price sensitivity, Lihir drought.
News feed: (none)
CANDIDATE: NEM ref=119.71 stop_pct=7.8 sector=XLB g6=PASS g7=PASS

#### 3. JNJ — Johnson & Johnson (XLV, rank 1)
G1 PASS $272.32 | G2 PASS ADV20 $2103M | G3 PASS 272.32 > 265.58 > 248.04 | G4 PASS R5 -1.0%, close 272.32 vs 278.68 | G5 PASS rank 1, RS63 +10.3% | G8 PASS stop 7.0% (~253.26), target 310.44, qty 1 = $272.32 (14.1%)
G6 PASS — next report 2027-01-26 (estimated) [perplexity: tradytics/barrons]
G7 PASS — XLV rank 1; Q3 revenue ~+6%, FY guidance raised despite ~$7B talc/deal charge; Tremfya/Darzalex/Rybrevant growth, PROTEUS Erleada data. Risk: talc settlement, Stelara erosion, XLV overlap with held ABBV.
News feed: 11-05 17:36 ET bull — FDA Grants Accelerated Approval To Rybrevant Faspro (conf 0.60).
CANDIDATE: JNJ ref=272.32 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 4. PM — Philip Morris International (XLP, rank 2)
G1 PASS $201.50 | G2 PASS ADV20 $973M | G3 PASS 201.50 > 195.37 > 182.62 | G4 PASS R5 -3.4%, close 201.50 vs 214.69 | G5 PASS rank 2, RS63 +11.5% | G8 PASS stop 7.0% (~187.39), target 229.71, qty 1 = $201.50 (10.4%)
G6 PASS — next report 2027-02-05 (estimated) [perplexity: tradytics]
G7 PASS — XLP rank 2; Q3 beat (organic rev +7.1%, op income +10.5%), dividend +8.8%, IQOS/ZYN growth, Stifel Buy. Risk: ZYN 20-pouch pricing margin pressure; XLP already holds KO + PG (sector cap 2 blocks at execution).
News feed: (none)
CANDIDATE: PM ref=201.50 stop_pct=7.0 sector=XLP g6=PASS g7=PASS

### Yesterday's candidates (11-05)
- JNJ: not filled — G8 qty 0, G9 no slots 3/3, G11 spread 4.40%
- PM: not filled — G8 qty 0, G9 no slots / XLP cap, G11 spread 6.19%
- CVX: not filled — G8 qty 0, G9 no slots 3/3
- XOM: not filled — G8 qty 0, G9 no slots 3/3

### Decision
EVENT_TODAY=NFP: market-open will not open new satellites today (G10); candidates recorded for the next session. Pipeline minimum met: 4 candidates, 4 sectors (XLRE, XLB, XLV, XLP). SAT_SLOTS=0 (3/3) so no entries possible even without the block. Core HOLD (53.8%, in band), no core order.

Health: run 07:12 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-11-09 — Pre-market Research

### Preflight
NOW_ET=2026-11-09 07:13 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-11-17

### Regime and sectors
REGIME risk-on | SPY 735.29 vs SMA200 730.38 (+0.7%) | 61 consecutive closes above | flip needs 3 consecutive closes on the other side
Top sectors (bars through 2026-11-06): 1 XLV (+14.74) | 2 XLP (+11.95) | 3 XLRE (+8.34) | 4 XLU (+7.45) | 5 XLF (+7.08) | 6 XLY (+6.69) | 7 XLB (+6.50)

### Kill switches and core
All 12 switches PASS. ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=1 (positions 2/3, today 0/2, week 0/3)
REGIME risk-on (SPY 735.29 vs SMA200 730.38; 61 consecutive closes above)
CORE SPYM: 12 sh = $1,045.32 (53.8%) | target 56.6% | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | ALL 11
Top: ABBV (XLV), PG (held), XLV, KO (held), XLP, JNJ, WELL, PM, NEM, XLF
Near misses: TJX G3; BAC G3; SCHW G3; UNP G5; XOM G3; CVX G3; COP G3; WMT G3; SO G3; CEG G3; VST G3; FCX G3

### Candidates (screen.py candidate tables 2026-11-09: G1-G5, G8 PASS for ABBV, JNJ, WELL, NEM, XLF)
#### Rejected / not used
- PG, KO: G0 FAIL — held. PM, XLP: XLP already has 2 positions (sector cap, G9) — not checked.
- XLF: screen passes (ref 57.16) but G6/G7 not checked — four candidates already complete.

#### 1. ABBV — AbbVie (XLV, rank 1)
G1 PASS $291.31 vs cap $291.55 | G2 PASS ADV20 $1626M | G3 PASS 291.31 > 271.95 > 238.94 | G4 PASS R5 -1.2%, close vs 302.40 | G5 PASS rank 1, RS63 +22.4% | G8 PASS stop 7.0% (~270.92), target 332.09, qty 1 = $291.31 (15.0%)
G6 PASS — next report 2027-02-03 (estimated) >= 2026-11-17 [perplexity: utilarium, updated 11-09]
G7 PASS — XLV rank 1; Q3 beat, 2026 revenue guide raised (~$67.8B), lutikizumab Ph3 HS positive (11-06), 5.2% dividend raise, analyst PT hikes. Risk: price $0.24 under G1 cap — a gap up kills sizing; stopped out 11-06 (KS-11 streak 2).
News feed: (none)
CANDIDATE: ABBV ref=291.31 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 2. JNJ — Johnson & Johnson (XLV, rank 1)
G1 PASS $276.22 | G2 PASS ADV20 $2153M | G3 PASS 276.22 > 265.79 > 248.33 | G4 PASS R5 +1.1%, close vs 280.39 | G5 PASS rank 1, RS63 +10.4% | G8 PASS stop 7.0% (~256.88), target 314.89, qty 1 = $276.22 (14.2%)
G6 PASS — next report 2027-01-26 (estimated) [perplexity: tradytics/barrons]
G7 PASS — XLV rank 1; FY26 guidance raised (EPS $11.05-11.15), OTTAVA robot FDA authorization, IMAAVY approval, positive Ph3 data (ICOTYDE, myeloma). Risk: talc litigation, medtech softness; XLV overlap with ABBV.
News feed: 11-09 03:10 ET bull (pasritamig/JNJ-9401 PSA data, conf 0.55); 11-07 21:01 ET bull (ICOTYDE Ph3, conf 0.55).
CANDIDATE: JNJ ref=276.22 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 3. WELL — Welltower (XLRE, rank 3)
G1 PASS $245.01 | G2 PASS ADV20 $718M | G3 PASS 245.01 > 233.79 > 219.90 | G4 PASS R5 +4.4%, close vs 249.50 | G5 PASS rank 3, RS63 +9.1% | G8 PASS stop 7.0% (~227.86), target 279.31, qty 1 = $245.01 (12.6%)
G6 PASS — next report 2027-02-09 (estimated) >= 2026-11-17 [perplexity: globalbankingandfinance]
G7 PASS — XLRE rank 3; Q3 FFO guide midpoint raised $0.10 to $6.50, SHO margin 66%, $7.7B YTD investments. Risk: close only 1.8% under G4 ceiling; rate sensitivity; ex-dividend 11-10 ($0.85).
News feed: (none)
CANDIDATE: WELL ref=245.01 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

#### 4. NEM — Newmont (XLB, rank 7)
G1 PASS $120.91 | G2 PASS ADV20 $781M | G3 PASS 120.91 > 118.89 > 112.38 | G4 PASS R5 +13.4% (max 15%), close vs 124.00 | G5 PASS rank 7 (edge), RS63 +8.0% | G8 PASS stop 8.1% (~111.13), target 140.48, qty 2 = $241.82 (12.4%)
G6 PASS — next report 2027-02-18 (estimated) [perplexity: globalbankingandfinance, 11-05]
G7 PASS — XLB rank 7; gold >$4,000/oz, Q3 beat, 2026 production guide kept (5.26Moz), Q4 higher-grade ramp. Risk: R5 +13.4% near chase limit, thin margin over SMA50, 2027 unit costs rising, Lihir drought.
News feed: (none)
CANDIDATE: NEM ref=120.91 stop_pct=8.1 sector=XLB g6=PASS g7=PASS

### Yesterday's candidates (11-06 plan, no entries — NFP)
- WELL: not filled — G10 NFP, G11 spread/ask deviation
- NEM: not filled — G10 NFP, G11 spread/ask deviation
- JNJ: not filled — G10 NFP, G11 spread
- PM: not filled — G9 XLP cap, G10 NFP, G11 spread

### Decision
EVENT_TODAY=none: market-open may enter. Pipeline minimum met: 4 candidates, 3 sectors (XLV, XLRE, XLB). SAT_SLOTS=1, so at most one fills; core HOLD (53.8%, in band), no core order. Note: CPI is Tue 11-10 (blocks entries tomorrow), so today is the entry window. Last two sessions showed wide IEX spreads at the open (G11) — market-open should retry via ks.py --check.

Health: run 07:16 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-11-10 — Pre-market Research

### Preflight
NOW_ET=2026-11-10 07:11 | EVENT_TODAY=CPI | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-11-18

### Regime and sectors
REGIME risk-on | SPY 752.69 vs SMA200 730.70 (+3.0%) | 61 consecutive closes above | flip needs 3 consecutive closes on the other side
Top sectors (bars through 2026-11-09): 1 XLV (+14.00) | 2 XLP (+10.95) | 3 XLY (+7.18) | 4 XLRE (+7.10) | 5 XLB (+6.09) | 6 XLF (+5.96) | 7 XLU (+5.88)

### Kill switches and core
All 12 switches PASS. ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 3/3, today 0/2, week 1/3)
REGIME risk-on (SPY 752.69 vs SMA200 730.70; 61 consecutive closes above)
CORE SPYM: 12 sh = $1,063.84 (53.9%) | target 55.0% | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | ALL 8
Top: PG (held), ABBV (XLV), XLV, KO (held), WELL (XLRE), XLP, XLF, AMZN (XLY)
Near misses: TJX G3; BAC G3; SCHW G3; JNJ G4 (held); XOM G3; CVX G3; COP G3; WMT G3; PM G3; SO G3; CEG G3; VST G3

### Candidates (screen.py candidate 2026-11-10: G1-G5, G8 PASS for ABBV, WELL, AMZN, XLF)
#### Rejected / not used
- PG, KO: G0 FAIL — held. XLV: same sector as ABBV/JNJ; not checked (ABBV preferred single stock). XLP: sector at 2-position cap (G9).
- NEM, PM, JNJ: no longer screen passers (not in top-10; JNJ held).

#### 1. ABBV — AbbVie (XLV, rank 1)
G1 PASS $293.30 vs cap $296.00 | G2 PASS ADV20 $1634M | G3 PASS 293.30 > 272.70 > 239.31 | G4 PASS R5 +1.5%, close vs 302.54 | G5 PASS rank 1, RS63 +19.6% | G8 PASS stop 7.0% (~272.77), target 334.36, qty 1 = $293.30 (14.9%)
G6 PASS — next report 2027-02-03 (estimated) >= 2026-11-18 [perplexity: utilarium, updated 11-09]
G7 PASS — XLV rank 1; Q3 beat ($17.4B rev), FY26 EPS guide raised, Nxera IBD licensing deal (11-04), 5.2% dividend raise, Skyrizi/Rinvoq outgrowing Humira decline. Risk: price only $2.70 under G1 cap; stopped out 11-06 (KS-11 streak 2).
News feed: 0 signals (48h).
CANDIDATE: ABBV ref=293.30 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 2. WELL — Welltower (XLRE, rank 4)
G1 PASS $247.35 | G2 PASS ADV20 $736M | G3 PASS 247.35 > 233.98 > 220.22 | G4 PASS R5 +3.5%, close vs 249.95 | G5 PASS rank 4, RS63 +11.8% | G8 PASS stop 7.0% (~230.04), target 281.98, qty 1 = $247.35 (12.5%)
G6 PASS — next report 2027-02-09 (estimated) >= 2026-11-18 [perplexity: benzinga, updated 11-10]
G7 PASS — XLRE rank 4; Q3 normalized FFO +24.6% y/y, FY26 FFO guide midpoint raised $0.10 to $6.50, same-store NOI +15.8%, $4.1B Q3 investments. Risk: close only 1.1% under G4 ceiling; valuation/rate sensitivity.
News feed: 0 signals (48h).
CANDIDATE: WELL ref=247.35 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

#### 3. AMZN — Amazon (XLY, rank 3)
G1 PASS $266.93 | G2 PASS ADV20 $12640M | G3 PASS 266.93 > 253.96 > 244.08 | G4 PASS R5 +8.7%, close vs 275.76 | G5 PASS rank 3, RS63 +0.4% | G8 PASS stop 7.9% (~245.82), target 309.16, qty 1 = $266.93 (13.5%)
G6 PASS — next report 2027-02-04 (estimated) >= 2026-11-18 [perplexity: tradytics; last report ~10-30, <45d]
G7 PASS — XLY rank 3; AWS +39.3% y/y to ~$46B, 2026 capacity sold out with 2027 largely committed, record 13.9% op margin; JPMorgan Focus List / top AI pick (11-09). Risk: AI capex weighs on FCF; data-center regulation.
News feed: 11-09 15:01 ET bull (JPMorgan top AI pick, conf 0.55).
CANDIDATE: AMZN ref=266.93 stop_pct=7.9 sector=XLY g6=PASS g7=PASS

#### 4. XLF — Financial Select Sector SPDR (XLF, rank 6)
G1 PASS $57.99 | G2 PASS ADV20 $2057M | G3 PASS 57.99 > 55.91 > 53.84 | G4 PASS R5 +0.7%, close vs 58.41 | G5 PASS rank 6, RS63 +2.6% | G8 PASS stop 7.0% (~53.93), target 66.11, qty 5 = $289.95 (14.7%)
G6 PASS — ETF, no earnings event.
G7 PASS — XLF rank 6, uptrend above SMA50/200 and +6.0% R21; trend-leadership driver. Risk: weakest RS63 (+2.6%) of the list; rate/credit sensitivity.
CANDIDATE: XLF ref=57.99 stop_pct=7.0 sector=XLF g6=PASS g7=PASS

### Yesterday's candidates (11-09 plan)
- JNJ: FILLED 1 @ 277.04, stop e322b867 (new)
- ABBV: not filled — G11 spread 4.74%
- WELL: not filled — G8 qty 0 / G9 no slots after JNJ
- NEM: not filled — G9 sats cap, G11 spread 4.97%; dropped from today's screen (no longer passes)

### Decision
EVENT_TODAY=CPI: market-open will NOT open new satellites today (G10). SAT_SLOTS=0 anyway (3/3 positions: JNJ, KO, PG). Core HOLD (53.9%, in band) — no order. Pipeline minimum met: 4 candidates, 4 sectors, ready for the next free slot/non-event day. Cash $262.94 (13.3%) idle; same band/cash issue as the 11-06 lesson.

Health: run 07:25 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-11-11 — Pre-market Research

### Preflight
NOW_ET=2026-11-11 07:11 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-11-19

### Regime and sectors
REGIME risk-on | SPY 749.92 vs SMA200 730.99 (+2.6%) | 61 consecutive closes above | flip needs 3 consecutive closes on the other side
Top sectors (bars through 2026-11-10): 1 XLV (+14.25) | 2 XLP (+10.69) | 3 XLY (+8.52) | 4 XLB (+6.98) | 5 XLRE (+6.55) | 6 XLF (+6.53) | 7 XLU (+5.67)

### Kill switches and core
All 12 switches PASS. ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 3/3, today 0/2, week 1/3)
REGIME risk-on (SPY 749.92 vs SMA200 730.99; 61 consecutive closes above)
CORE SPYM: 12 sh = $1,068.26 (54.3%) | target 55.0% | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | ALL 12
Top-10: PG (held), ABBV (XLV), XLV, KO (held), AMT (XLRE), WELL (XLRE), XLP, JNJ (held), XLF, AMZN (XLY)
Near misses: TJX G3; BAC G3; SCHW G3; XOM G3; CVX G3; COP G3; EOG G8; WMT G3; PM G3; NEE G3; SO G3; CEG G3

### Candidates (screen.py candidate 2026-11-11: G1-G5, G8 PASS for ABBV, WELL, AMT, AMZN, XLF)
#### Rejected / not used
- PG, KO, JNJ: G0 FAIL — held. XLV: same sector as ABBV/JNJ, ABBV preferred. XLP: sector at 2-position cap (G9).

#### 1. ABBV — AbbVie (XLV, rank 1)
G1 PASS $293.89 vs cap $295.19 | G2 PASS ADV20 $1598M | G3 PASS 293.89 > 273.45 > 239.68 | G4 PASS R5 +2.8%, close vs 303.02 | G5 PASS rank 1, RS63 +21.1% | G8 PASS stop 7.0% (~273.32), target 335.03, qty 1 = $293.89 (14.9%)
G6 PASS — next report 2027-02-03 (estimated) >= 2026-11-19 [perplexity: tradytics/utilarium]
G7 PASS — XLV rank 1; Q3 rev +10.3% to $17.4B, FY adj. EPS guide raised, Skyrizi/Rinvoq outgrowing Humira decline, Nxera IBD deal, Breakthrough designations (11-06). Risk: price only $1.30 under G1 cap; stopped out 11-06 (KS-11 streak 2).
News feed: 0 signals (48h).
CANDIDATE: ABBV ref=293.89 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 2. WELL — Welltower (XLRE, rank 5)
G1 PASS $247.66 | G2 PASS ADV20 $739M | G3 PASS 247.66 > 234.20 > 220.54 | G4 PASS R5 +2.7%, close vs 250.84 | G5 PASS rank 5, RS63 +10.5% | G8 PASS stop 7.0% (~230.32), target 282.33, qty 1 = $247.66 (12.6%)
G6 PASS — next report 2027-02-09 (estimated) >= 2026-11-19 [perplexity: benzinga]
G7 PASS — XLRE rank 5; Q3 FFO beat, FY26 normalized FFO guide midpoint raised $0.10 to $6.50, SHOP flow-through 66%, JPM PT to $273 (11-10). Risk: close 1.3% under G4 ceiling; rate sensitivity.
News feed: 11-10 12:02 ET bull (JPM maintains Overweight, PT $273, conf 0.55).
CANDIDATE: WELL ref=247.66 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

#### 3. AMZN — Amazon (XLY, rank 3)
G1 PASS $270.87 | G2 PASS ADV20 $12841M | G3 PASS 270.87 > 254.18 > 244.24 | G4 PASS R5 +8.0%, close vs 276.62 | G5 PASS rank 3, RS63 +4.3% (rank <=7) | G8 PASS stop 7.9% (~249.52), target 313.57, qty 1 = $270.87 (13.8%)
G6 PASS — next report 2027-02-04 (estimated); last report ~10-30 (<45d) [perplexity: tradytics]
G7 PASS — XLY rank 3; AWS +39% y/y with large backlog, JPM Focus List / top AI pick (11-09). Risk: AI capex weighs on FCF; recent EPS/rev slight miss; close 2.0% under G4 ceiling.
News feed: 11-09 15:01 ET bull (JPM top AI pick); 11-10 06:38 bull (Anthropic IPO filing, follow-up), conf 0.55.
CANDIDATE: AMZN ref=270.87 stop_pct=7.9 sector=XLY g6=PASS g7=PASS

#### 4. XLF — Financial Select Sector SPDR (XLF, rank 6)
G1 PASS $58.29 | G2 PASS ADV20 $2022M | G3 PASS 58.29 > 55.92 > 53.87 | G4 PASS R5 +1.9%, close vs 58.59 | G5 PASS rank 6, RS63 +3.6% | G8 PASS stop 7.0% (~54.21), target 66.45, qty 5 = $291.45 (14.8%)
G6 PASS — ETF, no earnings event.
G7 PASS — XLF rank 6, above SMA50/200, R21 +5.9%; trend-leadership driver. Risk: weakest RS63 (+3.6%) of the list; close only 0.3 under G4 ceiling.
CANDIDATE: XLF ref=58.29 stop_pct=7.0 sector=XLF g6=PASS g7=PASS

#### 5. AMT — American Tower (XLRE, rank 5)
G1-G5, G8 PASS (qty 1 = $190.37, 9.7%; stop 7.0%). G6 PASS — next report 2027-02-23 (estimated) [perplexity: globalbankingandfinance]. G7 PASS — XLRE rank 5, RS63 +14.6%, Argus Buy, $2B buyback; Risk: $1.5B notes at high coupon, SMA50 only 0.4% above SMA200. Same sector as WELL (cap 2).
CANDIDATE: AMT ref=190.37 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

### Yesterday's candidates (11-10 plan)
- ABBV: not filled — G10 CPI block, G8 qty 0 / no slots 3/3
- WELL: not filled — G10 CPI, no slots, G11 spread 5.32%
- AMZN: not filled — G10 CPI, no slots
- XLF: not filled — G10 CPI, no slots; sats 38.6% > 35%

### Decision
EVENT_TODAY=none, but SAT_SLOTS=0 (3/3 positions: JNJ, KO, PG; satellites 32.4%) — no new satellite can be bought unless a stop fires and frees a slot. Core HOLD (54.3%, in band). Pipeline minimum met: 5 candidates, 4 sectors (XLV, XLRE, XLY, XLF), ready for the first free slot. Cash $262.94 (13.4%) idle; same band/cash issue as the 11-06 lesson.

Health: run 07:25 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-11-12 — Pre-market Research

### Preflight
NOW_ET=2026-11-12 07:11 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-11-20

### Regime and sectors
REGIME risk-on | SPY 759.81 vs SMA200 731.31 (+3.9%) | 61 consecutive closes above | flip needs 3 consecutive closes on the other side
Top sectors (bars through 2026-11-11): 1 XLV (+14.12) | 2 XLP (+9.81) | 3 XLY (+7.24) | 4 XLB (+6.33) | 5 XLF (+6.12) | 6 XLRE (+5.04) | 7 XLU (+4.41)

### Kill switches and core
All 12 switches PASS. ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 3/3, today 0/2, week 1/3)
REGIME risk-on (SPY 759.81 vs SMA200 731.31; 61 consecutive closes above)
CORE SPYM: 12 sh = $1,068.96 (54.0%) | target 55.0% | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | ALL 13
Top-10: ABBV (XLV), PG (held), XLV, KO (held), JNJ (held), AMT (XLRE), XLP, COP (XLE), WELL (XLRE), XLF
Near misses: ANET G5; TJX G3; BAC G3; SCHW G3; XOM G3; CVX G3; EOG G8; WMT G3; NEE G3; SO G3; CEG G3; VST G3

### Candidates (screen.py candidate 2026-11-12: G1-G5, G8 PASS for ABBV, AMT, COP, XLF, WELL)
#### Rejected / not used
- PG, KO, JNJ: G0 FAIL — held. XLV: same sector as ABBV/JNJ, ABBV preferred. XLP: sector at 2-position cap (G9). AMT: same sector as WELL, WELL ranks higher on score; AMT passes G1-G5/G8 (qty 1 = $190.24, 9.6%) but G6/G7 not run today.

#### 1. ABBV — AbbVie (XLV, rank 1)
G1 PASS $294.98 vs cap $296.88 | G2 PASS ADV20 $1566M | G3 PASS 294.98 > 274.15 > 240.04 | G4 PASS R5 +0.1%, close vs 303.30 | G5 PASS rank 1, RS63 +19.9% | G8 PASS stop 7.0% (~274.33), target 336.28, qty 1 = $294.98 (14.9%)
G6 PASS — next report 2027-02-03 (estimated) >= 2026-11-20 [perplexity: pretickt, utilarium]
G7 PASS — XLV rank 1; Q3 beat with raised FY adj. EPS guide, lutikizumab Ph3 HS met primary endpoint (11-06/08), etentamig BLA submitted (11-09/10), QULIPTA Ph3 data. Risk: price only $1.90 under G1 cap; Humira decline; stopped out 11-06 (KS-11 streak 2).
News feed: 0 signals (48h).
CANDIDATE: ABBV ref=294.98 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 2. WELL — Welltower (XLRE, rank 6)
G1 PASS $247.35 | G2 PASS ADV20 $734M | G3 PASS 247.35 > 234.34 > 220.86 | G4 PASS R5 -0.3%, close vs 251.57 | G5 PASS rank 6, RS63 +7.8% | G8 PASS stop 7.0% (~230.04), target 281.98, qty 1 = $247.35 (12.5%)
G6 PASS — next report 2027-02-09 (estimated) >= 2026-11-20 [perplexity: pretickt]
G7 PASS — XLRE rank 6; Q3 results 11-09 with FY26 EPS guide raised to $3.31-3.37 (from $3.11-3.19), PT raises JPM $273 / RBC $266 / UBS $289 (11-10/11). Risk: rate sensitivity; RayJay and Cantor trimmed PTs 11-11.
News feed: 11-10 12:02 ET bull (JPM Overweight, PT $273, conf 0.55).
CANDIDATE: WELL ref=247.35 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

#### 3. COP — ConocoPhillips (XLE, rank 8)
G1 PASS $137.86 | G2 PASS ADV20 $1038M | G3 PASS 137.86 > 137.10 > 122.93 | G4 PASS R5 +0.7%, close vs 153.22 | G5 PASS rank 8 fails, RS63 +13.0% override | G8 PASS stop 7.0% (~128.21), target 157.16, qty 2 = $275.72 (13.9%)
G6 PASS — next report 2027-02-04 (estimated); last report 11-05 (<45d) [perplexity: tickstock]
G7 PASS — RS63 +13.0% vs SPY, Q3 EPS beat ($3.27, +$0.22 vs consensus), dividend +11% to $0.93, 45% of CFO returned, Willow/LNG ramp. Risk: SMA50 only 0.6% below close (thin G3 margin); Q3 production -4%; Bernstein downgrade to Market Perform (11-11 06:31 ET, bear, conf 0.55) and Freedom Broker to Hold; XLE stopped out 11-04 (sector lagging).
CANDIDATE: COP ref=137.86 stop_pct=7.0 sector=XLE g6=PASS g7=PASS

#### 4. XLF — Financial Select Sector SPDR (XLF, rank 5)
G1 PASS $58.63 | G2 PASS ADV20 $1976M | G3 PASS 58.63 > 55.95 > 53.90 | G4 PASS R5 -1.0%, close vs 58.76 | G5 PASS rank 5, RS63 +3.0% | G8 PASS stop 7.0% (~54.53), target 66.84, qty 5 = $293.15 (14.8%)
G6 PASS — ETF, no earnings event.
G7 PASS — XLF rank 5, above SMA50/200, R21 +7.0%; trend-leadership driver. Risk: weakest RS63 (+3.0%); close 0.13 under G4 ceiling.
CANDIDATE: XLF ref=58.63 stop_pct=7.0 sector=XLF g6=PASS g7=PASS

### Yesterday's candidates (11-11 plan)
- ABBV: not filled — G1 FAIL (ask 306.81 > cap), G8 qty 0, G9 no slots 3/3, G11 spread 10.67%
- WELL: not filled — G8 qty 0, G9 no slots
- AMZN: not filled — G8 qty 0, G9 no slots
- XLF: not filled — G8 qty 2 (5.9% < 8%), G9 no slots, sats 38.3% > 35%
- AMT: not filled — G8 qty 0, G9 no slots, G11 spread 4.99%

### Decision
EVENT_TODAY=none, but SAT_SLOTS=0 (3/3 positions: JNJ, KO, PG; satellites 32.7%) — no new satellite can be bought unless a stop fires and frees a slot. Core HOLD (54.0%, in band). Pipeline minimum met: 4 candidates, 4 sectors (XLV, XLRE, XLE, XLF). Cash $262.94 (13.3%) idle; same band/cash issue as the 11-06 lesson (suggest core_band/top-up rule in Friday review).

Health: run 07:25 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-11-13 — Pre-market Research

### Preflight
NOW_ET=2026-11-13 07:10 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-11-23

### Regime and sectors
REGIME risk-on | SPY 757.12 vs SMA200 731.62 (+3.5%) | 61 consecutive closes above | flip needs 3 consecutive closes on the other side
Top sectors (bars through 2026-11-12): 1 XLV (+12.15) | 2 XLP (+7.84) | 3 XLY (+7.02) | 4 XLF (+5.48) | 5 XLB (+4.55) | 6 XLRE (+4.50) | 7 XLU (+3.99)

### Kill switches and core
All 12 switches PASS. ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 3/3, today 0/2, week 1/3)
REGIME risk-on (SPY 757.12 vs SMA200 731.62; 61 consecutive closes above)
CORE SPYM: 12 sh = $1,072.80 (54.1%) | target 55.0% | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | ALL 15
Top-10: ABBV (XLV), PG (held), XLV, JNJ (held), KO (held), AMT (XLRE), COP (XLE), XLP, CVX (XLE), WELL (XLRE)
Near misses: ANET G4; TJX G3; BAC G3; SCHW G3; EOG G8; WMT G3; NEE G3; SO G3; FCX G3; NEM G3; PLD G3; XLE G3

### Candidates (screen.py candidate: G1-G5, G8 PASS for ABBV, AMT, COP, WELL, XLF)
#### Rejected / not used
- PG, KO, JNJ: G0 FAIL — held. XLV: same sector as ABBV, ABBV preferred. XLP: sector at 2-position cap (G9). AMT: same sector as WELL; passes G1-G5/G8 (qty 1 = $189.79, 9.6%) but G6/G7 not run. CVX: same sector as COP, not run.

#### 1. ABBV — AbbVie (XLV, rank 1)
G1 PASS $294.45 vs cap $297.56 | G2 PASS ADV20 $1529M | G3 PASS 294.45 > 274.81 > 240.41 | G4 PASS R5 +2.2%, close vs 304.13 | G5 PASS rank 1, RS63 +20.5% | G8 PASS stop 7.0% (~273.84), target 335.67, qty 1 = $294.45 (14.8%)
G6 PASS — next report 2027-02-03 (estimated) >= 2026-11-23 [perplexity: utilarium, pretickt]
G7 PASS — XLV rank 1; Q3 beat with FY26 revenue outlook raised to ~$67.8B, Skyrizi/Rinvoq growth, QULIPTA Ph3 positive (11-09), Nxera IBD license (11-09). Risk: price only $3.11 under G1 cap; Humira erosion; ABBV stopped out 11-06 (KS-11 streak 2).
News feed: 0 signals (48h).
CANDIDATE: ABBV ref=294.45 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 2. WELL — Welltower (XLRE, rank 6)
G1 PASS $244.93 | G2 PASS ADV20 $715M | G3 PASS 244.93 > 234.47 > 221.16 | G4 PASS R5 -0.2%, close vs 252.03 | G5 PASS rank 6, RS63 +6.5% | G8 PASS stop 7.0% (~227.78), target 279.22, qty 1 = $244.93 (12.3%)
G6 PASS — next report 2027-02-09 (estimated) >= 2026-11-23 [perplexity: pretickt]
G7 PASS — XLRE rank 6; FFO outlook raised to $6.47-6.53 (from $6.36-6.44), PTs raised JPM $273 / UBS $289 (11-10/11), ~$15.5B senior-housing pipeline. Risk: rate sensitivity; ex-dividend 11-10 already passed.
News feed: 0 signals (48h).
CANDIDATE: WELL ref=244.93 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

#### 3. COP — ConocoPhillips (XLE, rank 8)
G1 PASS $140.06 | G2 PASS ADV20 $1011M | G3 PASS 140.06 > 137.16 > 123.13 | G4 PASS R5 +3.4%, close vs 152.63 | G5 PASS rank 8 fails, RS63 +13.0% override | G8 PASS stop 7.0% (~130.26), target 159.67, qty 2 = $280.12 (14.1%)
G6 PASS — next report 2027-02-04 (estimated); last report ~11-06 (<45d) [perplexity: walnutinvest, signumhq]
G7 PASS — RS63 +13.0% vs SPY; Q3 beat, dividend +11%, 45% of CFO returned, Willow on track, LNG offtake growth; Barclays PT $165 (11-12). Risk: thin G3 margin (SMA50 2% below); Bernstein downgrade to Hold (11-12 07:32 ET bear, conf 0.55); XLE sector lagging.
News feed: 11-12 07:32 ET bear, analyst, Bernstein downgrade (conf 0.55).
CANDIDATE: COP ref=140.06 stop_pct=7.0 sector=XLE g6=PASS g7=PASS

#### 4. XLF — Financial Select Sector SPDR (XLF, rank 4)
G1 PASS $58.21 | G2 PASS ADV20 $1915M | G3 PASS 58.21 > 55.96 > 53.92 | G4 PASS R5 +1.2%, close vs 58.92 | G5 PASS rank 4, RS63 +2.6% | G8 PASS stop 7.0% (~54.14), target 66.36, qty 5 = $291.05 (14.7%)
G6 PASS — ETF, no earnings event.
G7 PASS — XLF rank 4, above SMA50/200, R21 +6.8%; trend-leadership driver. Risk: weakest RS63 (+2.6%).
CANDIDATE: XLF ref=58.21 stop_pct=7.0 sector=XLF g6=PASS g7=PASS

### Yesterday's candidates (11-12 plan)
- ABBV: not filled — G8 qty 0, G9 no slots 3/3, G11 spread 4.19%
- WELL: not filled — G8 qty 0, G9 no slots 3/3, G11 spread 5.25%
- COP: not filled — G8 qty 1 (7.4% < 8%), G9 no slots, sats 40.1% > 35%, G11 ask +6.2%
- XLF: not filled — G8 qty 2 (5.9% < 8%), G9 no slots, sats 38.6% > 35%

### Decision
EVENT_TODAY=none. SAT_SLOTS=0 (3/3: JNJ, KO, PG; satellites 32.7%) — no satellite can be bought unless a stop fires and frees a slot. Core HOLD (54.1%, in band). Pipeline minimum met: 4 candidates, 4 sectors (XLV, XLRE, XLE, XLF). Cash $262.94 (13.3%) idle; same band/cash issue as the 11-06 lesson (suggest core_band/top-up rule in Friday review). No orders in this routine.

Health: run 07:20 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-11-16 — Pre-market Research

### Preflight
NOW_ET=2026-11-16 07:11 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-11-24

### Regime and sectors
REGIME risk-on | SPY 754.37 vs SMA200 731.92 (+3.1%) | 61 consecutive closes above | flip needs 3 consecutive closes on the other side
Top sectors (bars through 2026-11-13): 1 XLV (+12.13) | 2 XLP (+10.11) | 3 XLY (+6.59) | 4 XLF (+6.35) | 5 XLU (+5.02) | 6 XLRE (+4.63) | 7 XLB (+3.95) | 8 XLE (+3.01, Lagging)

### Kill switches and core
All 12 switches PASS. ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 3/3, today 0/2, week 0/3)
REGIME risk-on (SPY 754.37 vs SMA200 731.92; 61 consecutive closes above)
CORE SPYM: 12 sh = $1,058.72 (53.4%) | target 55.0% | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | ALL 13
Top-10: PG (held), ABBV (XLV), XLV, JNJ (held), AMT (XLRE), XLP, COP (XLE), CVX (XLE), PM (XLP), WELL (XLRE)
Near misses: TJX G3; BAC G3; SCHW G3; EOG G8; WMT G3; KO G4; NEE G3; SO G3; CEG G3; VST G3; FCX G3; NEM G3

### Yesterday's candidates (11-13 plan; TRADE-LOG)
- ABBV: not filled — G8 qty 0, G9 no slots 3/3
- WELL: not filled — G8 qty 0, G9 no slots, G11 ask +3.0%/spread
- COP: not filled — G8 qty 1 (7.4% < 8%), G9 no slots, sats cap, G11
- XLF: not filled — G8 qty 2 (5.9% < 8%), G9 no slots, sats cap

### Candidates (screen.py candidate: G1-G5, G8 PASS for ABBV, AMT, COP, WELL)
Rejected/not used: PG, JNJ: G0 held. XLV: same sector as ABBV (ABBV preferred). XLP: sector at 2-position cap (G9). CVX: same sector as COP, not run. PM: not run (XLP cap).

#### 1. ABBV — AbbVie (XLV, rank 1)
G1 PASS $295.03 vs cap $297.25 | G2 PASS ADV20 $1495M | G3 PASS 295.03 > 275.50 > 240.79 | G4 PASS R5 +1.3%, close vs 304.50 | G5 PASS rank 1, RS63 +20.2% | G8 PASS stop 7.0% (~274.38), target 336.33, qty 1 = $295.03 (14.9%)
G6 PASS — next report 2027-02-03 (estimated) >= 2026-11-24 [perplexity: pretickt, macronotebook]
G7 PASS — XLV rank 1; raised FY26 revenue outlook ~$67.8B, QULIPTA Ph3 positive (11-10), etentamig BLA filed (11-10), Nxera migraine license (11-14/15). Risk: price only $2.22 under G1 cap; Humira erosion; ABBV stopped out 11-06.
News feed: 0 signals (48h).
CANDIDATE: ABBV ref=295.03 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 2. WELL — Welltower (XLRE, rank 6)
G1 PASS $244.46 | G2 PASS ADV20 $717M | G3 PASS 244.46 > 234.54 > 221.46 | G4 PASS R5 -0.2%, close vs 252.60 | G5 PASS rank 6, RS63 +6.3% | G8 PASS stop 7.0% (~227.35), target 278.68, qty 1 = $244.46 (12.3%)
G6 PASS — next report 2027-02-09 (estimated) >= 2026-11-24 [perplexity: pretickt]
G7 PASS — XLRE rank 6; 2026 normalized FFO guide raised $0.10 to $6.50 (11-13), RBC sees mid-teens FFO growth 2027-28, UBS PT $289 (11-11), acquisitions. Risk: rate sensitivity; $1.3B Integra asset sale impact undisclosed.
News feed: 0 signals (48h).
CANDIDATE: WELL ref=244.46 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

#### 3. COP — ConocoPhillips (XLE, rank 8)
G1 PASS $142.28 | G2 PASS ADV20 $996M | G3 PASS 142.28 > 137.29 > 123.32 | G4 PASS R5 +4.4%, close vs 152.38 | G5 PASS rank 8 fails, RS63 +13.9% override | G8 PASS stop 7.0% (~132.32), target 162.20, qty 2 = $284.56 (14.4%)
G6 PASS — next report 2027-02-04 (estimated); last report <45d [perplexity: arincen, benzinga]
G7 PASS — RS63 +13.9% vs SPY; strong Q3 ($3.9B adj. earnings, dividend +11%, $2.4B buybacks), lower 2027 capex with low-single-digit production growth. Risk: Freedom Broker (11-11) and Bernstein (11-12) downgrades; US-Iran easing could lower crude; OPEC+ meeting 11-29; thin G3 margin.
News feed: 0 signals (48h).
CANDIDATE: COP ref=142.28 stop_pct=7.0 sector=XLE g6=PASS g7=PASS

#### 4. AMT — American Tower (XLRE, rank 6; same sector as WELL)
G1 PASS $191.64 | G2 PASS ADV20 $605M | G3 PASS 191.64 > 178.73 > 177.96 | G4 PASS R5 +1.5%, close vs 196.85 | G5 PASS rank 6, RS63 +13.6% | G8 PASS stop 7.0% (~178.23), target 218.47, qty 1 = $191.64 (9.7%)
G6 PASS — next report 2027-02-23 (estimated) >= 2026-11-24 [perplexity: pretickt]
G7 PASS — XLRE rank 6, RS63 +13.6%; Q3 FFO/revenue beat, FY FFO guide $11.04-11.16, data-center (CoreSite) growth outlook 16%. Risk: soft US tower leasing, added fixed-rate debt ($1.5B notes 11-09), thin SMA50-SMA200 gap.
News feed: 0 signals (48h).
CANDIDATE: AMT ref=191.64 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

### Decision
EVENT_TODAY=none. SAT_SLOTS=0 (3/3: JNJ, KO, PG; satellites 33.3%) — no satellite can be bought unless a stop fires and frees a slot. Core HOLD (53.4%, in band). Pipeline minimum met: 4 candidates, 3 sectors (XLV, XLRE, XLE). Cash $262.94 (13.3%) idle; same structural issue as the 11-13 lesson (core_band / top-up rule — Friday review). No orders in this routine.

Health: run 07:25 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-11-17 — Pre-market Research

### Preflight
NOW_ET=2026-11-17 07:08 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-11-25

### Regime and sectors
REGIME risk-on | SPY 739.95 vs SMA200 732.16 (+1.1%) | 61 consecutive closes above | flip needs 3 consecutive closes on the other side
Top sectors (bars through 2026-11-16): 1 XLV (+11.83) | 2 XLP (+10.26) | 3 XLY (+6.62) | 4 XLF (+6.01) | 5 XLU (+5.69) | 6 XLRE (+5.37) | 7 XLB (+3.56) | 8 XLC | 9 XLE (-0.01, Lagging)

### Kill switches and core
All 12 switches PASS. ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 3/3, today 0/2, week 0/3)
REGIME risk-on (SPY 739.95 vs SMA200 732.16; 61 consecutive closes above)
CORE SPYM: 12 sh = $1,045.54 (53.4%) | target 55.0% | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | ALL 9
Top-10: XLV, AMT (XLRE), XLP, JNJ (held), COP (XLE), WELL (XLRE), CVX (XLE), XLF, AMZN (XLY)
Near misses: TJX G3; BAC G3; SCHW G3; EOG G8; WMT G3; PG G4; KO G4; PM G3; NEE G3; SO G3; CEG G3; VST G3

### Yesterday's candidates (11-16 plan; TRADE-LOG market-open)
- ABBV: not filled — G8 qty 0, G9 slots 3/3, G1 ask 298.88 > cap
- WELL: not filled — G8 qty 0, G9 slots, G11 spread 6.28%
- COP: not filled — G8 qty 1 (7.4% < 8%), G9 slots/sats cap, G11 spread 5.42%
- AMT: not filled — G8 qty 0, G9 slots, G11 spread 10.67%

### Candidates (screen.py candidate: G1-G5, G8 PASS for AMT, XLV, COP, XLF, WELL)
Rejected/not used: JNJ: G0 held. XLP: sector at 2-position cap (G9). CVX: same sector as COP. AMZN: not run (lower rank). WELL: G1-G5/G8 PASS, same sector as AMT, G6/G7 not run.

#### 1. XLV — Health Care Select Sector SPDR (XLV, rank 1)
G1 PASS $187.88 vs cap $293.83 | G2 PASS ADV20 $2083M | G3 PASS 187.88 > 175.37 > 160.37 | G4 PASS R5 -0.2%, close vs 191.92 | G5 PASS rank 1, RS63 +14.3% | G8 PASS stop 7.0% (~174.73), target 214.18, qty 1 = $187.88 (9.6%)
G6 PASS — sector ETF, no earnings report of its own (n/a).
G7 PASS — #1 sector, RS63 +14.3%, close 2.3% below 52w high; trend leadership in a top-3 sector. Risk: sector overlap with held JNJ (XLV 1/2 positions).
News feed: 0 signals (48h).
CANDIDATE: XLV ref=187.88 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 2. AMT — American Tower (XLRE, rank 6)
G1 PASS $190.74 | G2 PASS ADV20 $591M | G3 PASS 190.74 > 179.03 > 178.02 | G4 PASS R5 +0.9%, close vs 196.86 | G5 PASS rank 6, RS63 +14.3% | G8 PASS stop 7.0% (~177.39), target 217.44, qty 1 = $190.74 (9.7%)
G6 PASS — next report 2027-02-23 (estimated) >= 2026-11-25 [perplexity: pretickt]
G7 PASS — XLRE rank 6, RS63 +14.3%; Q3 FFO $2.87, data-center revenue growth outlook 16% (11-11); refinancing of debt (11-13 $1.5B notes, 11-16 EUR1.2B notes) extends maturities. Risk: softer US tower leasing, higher coupons, thin SMA50-SMA200 gap.
News feed: 0 signals (48h).
CANDIDATE: AMT ref=190.74 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

#### 3. COP — ConocoPhillips (XLE, rank 9)
G1 PASS $140.52 | G2 PASS ADV20 $1031M | G3 PASS 140.52 > 137.41 > 123.50 | G4 PASS R5 +4.5%, close vs 152.05 | G5 PASS rank 9 fails, RS63 +11.9% override | G8 PASS stop 7.0% (~130.68), target 160.19, qty 2 = $281.04 (14.3%)
G6 PASS — next report 2027-02-03 (estimated) >= 2026-11-25 [perplexity: cnbc]
G7 PASS — RS63 +11.9% vs SPY; Q3 $4.0B earnings, dividend +11%, $2.4B buybacks, lower 2027 capex with low-single-digit production growth, Barclays PT $165 (11-13). Risk: Freedom Broker (11-11) and Bernstein (11-12) downgrades; Iran de-escalation could lower crude; thin G3 margin.
News feed: 0 signals (48h).
CANDIDATE: COP ref=140.52 stop_pct=7.0 sector=XLE g6=PASS g7=PASS

#### 4. XLF — Financial Select Sector SPDR (XLF, rank 4)
G1 PASS $58.18 | G2 PASS ADV20 $1915M | G3 PASS 58.18 > 55.97 > 53.97 | G4 PASS R5 +0.3%, close vs 59.29 | G5 PASS rank 4, RS63 +4.2% | G8 PASS stop 7.0% (~54.11), target 66.33, qty 5 = $290.90 (14.9%)
G6 PASS — sector ETF, no earnings report of its own (n/a).
G7 PASS — #4 sector (Leading), R21 +4.8%, close 3.1% below 52w high; trend leadership. Risk: RS63 only +4.2%, bank earnings not due until January.
News feed: 0 signals (48h).
CANDIDATE: XLF ref=58.18 stop_pct=7.0 sector=XLF g6=PASS g7=PASS

### Decision
EVENT_TODAY=none. SAT_SLOTS=0 (3/3: JNJ, KO, PG; satellites 33.2%) — no satellite can be bought unless a stop fires and frees a slot. Core HOLD (53.4%, in band). Pipeline minimum met: 4 candidates, 4 sectors (XLV, XLRE, XLE, XLF). Cash $262.94 (13.4%) idle; same structural issue as the 11-13 lesson (Friday review). No orders in this routine.

Health: run 07:55 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-11-18 — Pre-market Research

### Preflight
NOW_ET=2026-11-18 07:08 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-11-27

### Regime and sectors
REGIME risk-on | SPY 732.44 vs SMA200 732.34 (+0.0%) | 61 consecutive closes above | flip needs 3 consecutive closes on the other side
Top sectors (bars through 2026-11-17): 1 XLV (+10.05) | 2 XLP (+9.88) | 3 XLU (+6.41) | 4 XLF (+6.07) | 5 XLRE (+5.35) | 6 XLY (+5.13) | 7 XLB (+2.89) | 8 XLE (+1.15, Lagging) | 9 XLC | 10 XLI | 11 XLK (-7.05)
Note: SPY is 0.01 above its SMA200 — a close below it starts the 3-close flip count.

### Kill switches and core
All 12 switches PASS. ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 3/3, today 0/2, week 0/3)
REGIME risk-on (SPY 732.44 vs SMA200 732.34; 61 consecutive closes above)
CORE SPYM: 12 sh = $1,037.16 (53.4%) | target 55.0% | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | ALL 10
Top-10: KO (held), XLV, XLP, WELL, JNJ (held), AMT, COP, CVX, XLF, AMZN
Near misses: TJX G3; BAC G3; SCHW G3; XOM G3; EOG G8; WMT G3; PG G4; PM G3; NEE G3; SO G3; CEG G3; VST G3

### Yesterday's candidates (11-17 plan; TRADE-LOG market-open/midday)
- XLV: not filled — G8 qty 0, G9 slots 3/3
- AMT: not filled — G8 qty 0, G9 slots, G11 spread 10.89%
- COP: not filled — G8 qty 1 (7.3% < 8%), G9 slots/sats cap, G11 spread 6.17%
- XLF: not filled — G8 qty 2 (5.9% < 8%), G9 slots/sats cap

### Candidates (screen.py candidate: G1-G5, G8 PASS for XLV, WELL, COP, XLF, AMT)
Rejected/not used: KO, JNJ: G0 held. XLP: sector at 2-position cap (G9, KO+PG). CVX: same sector as COP, ranked lower. AMZN: not run (lowest rank).

#### 1. XLV — Health Care Select Sector SPDR (XLV, rank 1)
G1 PASS $185.24 vs cap $291.59 | G2 PASS ADV20 $2125M | G3 PASS 185.24 > 175.74 > 160.52 | G4 PASS R5 -1.9%, close vs 192.07 | G5 PASS rank 1, RS63 +10.2% | G8 PASS stop 7.0% (~172.27), target 211.17, qty 1 = $185.24 (9.5%)
G6 PASS — sector ETF, no earnings report of its own (n/a).
G7 PASS — #1 sector, RS63 +10.2%, close 3.7% below 52w high; trend leadership in a top-3 sector. Risk: sector overlap with held JNJ (XLV 1/2 positions).
News feed: 0 signals (48h).
CANDIDATE: XLV ref=185.24 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 2. WELL — Welltower (XLRE, rank 5)
G1 PASS $245.76 vs cap $291.59 | G2 PASS ADV20 $742M | G3 PASS 245.76 > 234.88 > 222.03 | G4 PASS R5 -0.8%, close vs 250.76 | G5 PASS rank 5, RS63 +9.0% | G8 PASS stop 7.0% (~228.56), target 280.17, qty 1 = $245.76 (12.6%)
G6 PASS — next report 2027-02-09 (estimated) >= 2026-11-27 [perplexity: pretickt.com, updated 2026-11-17].
G7 PASS — Raised 2026 normalized FFO guidance +$0.10 to $6.50 on senior-housing rent growth (11-12); target raises from Baird, Wells Fargo, Mizuho (11-13..11-16); RBC sees mid-teens FFO growth 2027-28 (11-17). Risk: ~$1.3B nursing-home divestiture/acquisition churn; REIT rate sensitivity.
News feed: 0 signals (48h).
CANDIDATE: WELL ref=245.76 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

#### 3. COP — ConocoPhillips (XLE, rank 8)
G1 PASS $139.48 | G2 PASS ADV20 $1046M | G3 PASS 139.48 > 137.50 > 123.69 | G4 PASS R5 +2.9%, close vs 151.99 | G5 PASS rank 8 fails, RS63 +11.6% override | G8 PASS stop 7.0% (~129.72), target 159.01, qty 2 = $278.96 (14.4%)
G6 PASS — next report 2027-02-03 (estimated) >= 2026-11-27 [perplexity: gngresearch.com, updated 2026-11-17].
G7 PASS — RS63 +11.6% vs SPY; Q3 adj. earnings $3.9B, dividend +11% (11-05), lower 2027 capex with low-single-digit production growth, Barclays PT raised to $165 (11-13). Risk: Freedom (11-11) and Bernstein (11-12) downgrades; US-Iran de-escalation could lower crude; thin G3 margin.
News feed: 0 signals (48h).
CANDIDATE: COP ref=139.48 stop_pct=7.0 sector=XLE g6=PASS g7=PASS

#### 4. XLF — Financial Select Sector SPDR (XLF, rank 4)
G1 PASS $57.07 | G2 PASS ADV20 $2013M | G3 PASS 57.07 > 55.96 > 53.99 | G4 PASS R5 -2.1%, close vs 59.46 | G5 PASS rank 4, RS63 +4.0% | G8 PASS stop 7.0% (~53.08), target 65.06, qty 5 = $285.35 (14.7%)
G6 PASS — sector ETF, no earnings report of its own (n/a).
G7 PASS — #4 sector (Leading), RS21 +8.1%, close 4.9% below 52w high; trend leadership. Risk: RS63 only +4.0%, bank earnings not until January.
News feed: 0 signals (48h).
CANDIDATE: XLF ref=57.07 stop_pct=7.0 sector=XLF g6=PASS g7=PASS

#### 5. AMT — American Tower (XLRE, rank 5)
G1 PASS $183.18 | G2 PASS ADV20 $586M | G3 PASS 183.18 > 179.18 > 178.06 | G4 PASS R5 -3.8%, close vs 196.79 | G5 PASS rank 5, RS63 +9.7% | G8 PASS stop 7.0% (~170.36), target 208.83, qty 1 = $183.18 (9.4%)
G6 PASS — next report 2027-02-23 (estimated) >= 2026-11-27 [perplexity: pretickt.com, updated 2026-11-17].
G7 PASS — XLRE rank 5, RS63 +9.7%; Deutsche Bank initiated Buy PT $222 (11-17); $1.5B (11-13) and EUR1.2B (11-16) notes reduce near-term refinancing risk. Risk: higher coupons (5.3-5.75%), thin SMA50-SMA200 gap, 5-day -3.8%.
News feed: 0 signals (48h).
CANDIDATE: AMT ref=183.18 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

### Decision
EVENT_TODAY=none. SAT_SLOTS=0 (3/3: JNJ, KO, PG; satellites 33.1%) — no satellite can be bought unless a stop fires and frees a slot. Core HOLD (53.4%, in band). Pipeline minimum met: 5 candidates, 4 sectors (XLV, XLRE, XLE, XLF). Cash $262.94 (13.5%) idle; same structural issue as the 11-13 lesson (Friday review). SPY sits 0.01 above SMA200 — watch for regime flip (risk-off: core target 30%, 2 slots). No orders in this routine.

Health: run 07:20 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-11-19 — Pre-market Research

### Preflight
NOW_ET=2026-11-19 07:08 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-11-30

### Regime and sectors
REGIME risk-on | SPY 730.20 vs SMA200 732.55 (-0.3%) | 1 consecutive closes below | flip needs 3 consecutive closes on the other side
Top sectors (bars through 2026-11-18): 1 XLP (+10.04) | 2 XLV (+7.57) | 3 XLY (+7.33) | 4 XLU (+6.39) | 5 XLF (+4.81) | 6 XLRE (+4.49) | 7 XLB (+2.03) | 8 XLC | 9 XLI | 10 XLE (Lagging) | 11 XLK (-6.45, Lagging)
Note: SPY closed below SMA200 on 11-18 — flip count at 1 of 3. Two more closes below = risk-off (core target 30%, 2 slots).

### Kill switches and core
All 12 switches PASS. ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 3/3, today 0/2, week 0/3)
REGIME risk-on (SPY 730.20 vs SMA200 732.55; 1 consecutive closes below)
CORE SPYM: 12 sh = $1,044.14 (53.8%) | target 55.0% | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | ALL 11
Top-10: PG (held), KO (held), ANET, XLP, ABBV, WELL, AMT, XLV, JNJ (held), AMZN
Near misses: TJX, BAC, SCHW, WMT, PM, NEE, SO, CEG, VST, FCX, NEM, NUE (all G3)

### Yesterday's candidates (11-18 plan)
- XLV, WELL, COP, XLF, AMT: no outcome line — TRADE-LOG has no market-open record for 11-18 (MISSING_COMMITS flagged at midday). Not reconstructed. SAT_SLOTS was 0 all day, so none could have filled.

### Candidates (screen.py candidate: G1-G5, G8 PASS for ANET, ABBV, WELL, AMT, XLV)
Rejected/not used: PG, KO, JNJ: G0 held. XLP: sector at 2-position cap (G9, KO+PG). AMT: same sector as WELL, G6 not checked (no 2nd XLRE needed). XLV: same sector as ABBV, not G6-checked. AMZN: not run.

#### 1. WELL — Welltower (XLRE, rank 6)
G1 PASS $247.25 vs cap $291.09 | G2 PASS ADV20 $776M | G3 PASS 247.25 > 235.10 > 222.33 | G4 PASS R5 -0.0%, close vs 251.19 | G5 PASS rank 6, RS63 +8.4% | G8 PASS stop 7.0% (~229.94), target 281.87, qty 1 = $247.25 (12.7%)
G6 PASS — next report 2027-02-09 (estimated) >= 2026-11-30 [perplexity: finkut.com, updated 2026-11-18].
G7 PASS — Raised 2026 normalized FFO guidance +$0.10 to $6.50 on senior-housing rent growth; Q3 normalized FFO +24.6% y/y; Wells Fargo PT $283 (11-16), Mizuho PT $270 and top healthcare-REIT pick (11-16). Risk: acquisition/divestiture reports come from secondary aggregators; REIT rate sensitivity.
News feed: 0 signals (48h).
CANDIDATE: WELL ref=247.25 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

#### 2. ABBV — AbbVie (XLV, rank 2)
G1 PASS $286.01 vs cap $291.09 | G2 PASS ADV20 $1506M | G3 PASS 286.01 > 277.85 > 241.78 | G4 PASS R5 -3.0%, close vs 305.38 | G5 PASS rank 2, RS63 +13.5% | G8 PASS stop 7.0% (~265.99), target 326.05, qty 1 = $286.01 (14.7%)
G6 PASS — next report 2027-01-29 (estimated; Feb 2 per another source) >= 2026-11-30 [perplexity: ploutos-ai.com, updated 2026-11-18].
G7 PASS — #2 sector, RS63 +13.5%; positive Phase 3 QULIPTA data (11-12), DISCO oncology collaboration (11-17), Barclays PT $335 on Skyrizi/Rinvoq growth (11-16). Risk: Vraylar IRA price cut from 2027; CCO sold ~$11.9M of shares (11-18); price is close to the $291.09 cap; sector overlap with held JNJ (XLV 1/2).
News feed: 1 signal — 11-19 06:31 ET bull 0.55 m_and_a, DISCO collaboration (input only).
CANDIDATE: ABBV ref=286.01 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 3. ANET — Arista Networks (XLK, rank 11)
G1 PASS $193.94 vs cap $291.09 | G2 PASS ADV20 $1580M | G3 PASS 193.94 > 192.64 > 168.09 | G4 PASS R5 -1.4%, close vs 209.44 | G5 PASS rank 11 fails, RS63 +9.8% override | G8 PASS stop 10.0% (~174.55), target 232.73, qty 1 = $193.94 (10.0%)
G6 PASS — next report 2027-02-11 (estimated, not confirmed) >= 2026-11-30 [perplexity: verostocks.com]; last report was Q3 (early Nov), < 45 days.
G7 PASS — RS63 +9.8% vs SPY despite lagging sector; AI-networking demand (2027 revenue outlook ~$18.5B incl. ~$7B AI fabric), Etherlink R4 launch (11-17). Risk: Q4 gross-margin guide 63-64% under supply/cost pressure; $11.4B purchase commitments; thin G3 margin (close only 0.7% above SMA50); XLK is the weakest sector.
News feed: 0 signals (48h).
CANDIDATE: ANET ref=193.94 stop_pct=10.0 sector=XLK g6=PASS g7=PASS

### Decision
EVENT_TODAY=none. SAT_SLOTS=0 (3/3: JNJ, KO, PG; satellites 32.6%) — no satellite can be bought unless a stop fires and frees a slot. Core HOLD (53.8%, in band). Pipeline minimum met: 3 candidates, 3 sectors (XLRE, XLV, XLK). Cash $262.94 (13.5%) idle — same structural issue as the 11-13 lesson (Friday review). SPY closed below SMA200 on 11-18 (1 of 3 closes to flip risk-off). Process flag: no market-open record exists for 11-18. No orders in this routine.

Health: run 07:20 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-11-20 — Pre-market Research

### Preflight
NOW_ET=2026-11-20 07:08 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-12-01

### Regime and sectors
REGIME risk-on | SPY 715.87 vs SMA200 732.69 (-2.3%) | 2 consecutive closes below | flip needs 3 consecutive closes on the other side
Top sectors (bars through 2026-11-19): 1 XLP (+10.78) | 2 XLU (+8.44) | 3 XLV (+7.36) | 4 XLY (+6.20) | 5 XLRE (+5.49) | 6 XLF (+4.89) | 7 XLB (+1.26) | 8 XLC | 9 XLI | 10 XLE | 11 XLK (-6.60, Lagging)
Note: 2 of 3 closes below SMA200. One more close below (today's) = risk-off at next run: core target 30%, 2 slots.

### Kill switches and core
KS-11 FAIL: 3 consecutive losers (last 2026-11-19) < 3 (else 5-day pause)
ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=no | SAT_SLOTS=0 (positions 2/3, today 0/2, week 0/3)
REGIME risk-on (SPY 715.87 vs SMA200 732.69; 2 consecutive closes below)
CORE SPYM: 12 sh = $1,003.20 (52.8%) | target 55.8% (risk-on: 75% - satellites 19.2%, clamped 55-80%) | band +/-5pp
CORE_ACTION=HOLD (in band)
SECTOR_COOLDOWNS=XLV: 2 losers in a row, last 2026-11-19 - 9 trading days left
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | pass G1 45 | G2 68 | G3 13 | G4 67 | G5 47 | G8 43 | ALL 8
Top-10 (8 passers): PG (held), KO (held), ABBV, XLP, AMT, WELL, XLV, AMZN
Near misses (one gate): ANET G3; TJX, BAC, SCHW, JNJ, CVX, COP, WMT, PM, NEE, SO, CEG all G3

### Yesterday's candidates (11-19 plan)
- WELL: not filled: KS-11 (G9) + spread 5.39% (G11) at open; dropped for the day
- ABBV: not filled: KS-11 + XLV cooldown (G9)
- ANET: not filled: KS-11 (G9); now fails G3 (near miss)

### Candidates (screen.py: G1-G5, G8 PASS for WELL, AMZN, ABBV, AMT)
Not used: PG, KO: G0 held. XLP: XLP at 2-position cap (G9; KO+PG). XLV: same sector as ABBV, in cooldown. AMT: same sector as WELL, G6 not checked.

#### 1. WELL — Welltower (XLRE, rank 5)
G1 PASS $243.19 vs cap $285.03 | G2 PASS ADV20 $789M | G3 PASS 243.19 > 235.25 > 222.62 | G4 PASS R5 -0.7%, close vs 251.21 | G5 PASS rank 5, RS63 +8.2% | G8 PASS stop 7.0% (~226.17), target 277.24, qty 1 = $243.19 (12.8%)
G6 PASS — next report 2027-02-09 (estimated) >= 2026-12-01 [perplexity: finkut.com]; Q3 reported Oct 26.
G7 PASS — Senior-housing rent growth and raised 2026 FFO guidance; analyst PT raises (Wells Fargo $283, Mizuho $270 on 11-16; Baird $248 on 11-13); active portfolio reshaping (~$1.3B divestiture, $386M acquisition, 11-14, secondary sources). Risk: REIT rate sensitivity; thin primary-source detail on transactions.
News feed: 0 signals (48h).
CANDIDATE: WELL ref=243.19 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

#### 2. AMZN — Amazon (XLY, rank 4)
G1 PASS $257.37 vs cap $285.03 | G2 PASS ADV20 $12973M | G3 PASS 257.37 > 255.23 > 245.03 | G4 PASS R5 -3.8%, close vs 279.88 | G5 PASS rank 4, RS63 +6.0% | G8 PASS stop 8.7% (~234.97), target 302.18, qty 1 = $257.37 (13.5%)
G6 PASS — next report 2027-02-04 (estimated, not confirmed) >= 2026-12-01 [perplexity: finkut.com]; last report Q3 (late Oct), < 45 days.
G7 PASS — AWS +39% y/y to $46B with $578B backlog; Q4 guide 12-16% sales growth and ~$33.5B operating income; holiday ads and Black Friday event 11-19 to 11-30. Risk: heavy AI capex/negative FCF; thin G3 margin (0.8% above SMA50); Leo launch setback (11-18).
News feed: 0 signals (48h).
CANDIDATE: AMZN ref=257.37 stop_pct=8.7 sector=XLY g6=PASS g7=PASS

#### 3. ABBV — AbbVie (XLV, rank 3) — blocked at execution by XLV cooldown (G9)
G1 PASS $283.54 vs cap $285.03 | G2 PASS ADV20 $1490M | G3 PASS 283.54 > 278.42 > 242.12 | G4 PASS R5 -3.7%, close vs 305.04 | G5 PASS rank 3, RS63 +13.5% | G8 PASS stop 7.0% (~263.69), target 323.24, qty 1 = $283.54 (14.9%)
G6 PASS — next report 2027-02-03 (estimated) >= 2026-12-01 [perplexity: finkut.com].
G7 PASS — Skyrizi/Rinvoq growth offsetting Humira erosion; DISCO oncology collaboration (11-19) and Nxera migraine licensing (11-17); Barclays PT $335 (11-16). Risk: CCO sold ~$11.9M of shares (11-19); price just under the $285.03 cap.
News feed: 1 signal — 11-19 06:31 ET bull 0.55 m_and_a, DISCO collaboration (input only).
CANDIDATE: ABBV ref=283.54 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

### Decision
EVENT_TODAY=none (no timing block). SAT_SLOTS=0 and SAT_ENTRIES_ALLOWED=no: KS-11 (3 consecutive losers) blocks all new satellites; ABBV additionally in XLV cooldown. Candidates are planned (3 candidates, 3 sectors: XLRE, XLY, XLV) so market-open can act if KS-11 clears; expect no entries. Core HOLD (52.8% vs 55.8%, in band). Cash $532.22 (28.0%) idle; invested 72.0%. Regime flip risk: one more close below SMA200 flips to risk-off. Friday weekly review today. No orders in this routine.

Health: run 07:15 ET | preflight=0 | mode=PAPER | ks=1 | notify=ok | perplexity=ok

## 2026-11-23 — Pre-market Research

### Preflight
NOW_ET=2026-11-23 07:08 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-12-02

### Regime and sectors
REGIME risk-off | SPY 689.81 vs SMA200 732.76 (-5.9%) | 3 consecutive closes below | flip needs 3 consecutive closes on the other side
Top sectors (bars through 2026-11-20): 1 XLP (+11.66) | 2 XLV (+9.28) | 3 XLU (+8.85) | 4 XLRE (+6.44) | 5 XLY (+6.10) | 6 XLF (+4.71) | 7 XLE (+2.39) | 8 XLB | 9 XLC | 10 XLI | 11 XLK (-8.08, Lagging)

### Kill switches and core
KS-11 FAIL: 3 consecutive losers (last 2026-11-19) < 3 (else 5-day pause)
ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=no | SAT_SLOTS=0 (positions 2/2, today 0/2, week 0/3)
REGIME risk-off (SPY 689.81 vs SMA200 732.76; 3 consecutive closes below)
CORE SPYM: 12 sh = $1,001.40 (52.8%) | target 30.0% (risk-off) | band +/-5pp
CORE_ACTION=SELL 5 SPYM limit 78.89 ($394.45) -> bash scripts/alpaca.sh order '{"symbol":"SPYM","qty":"5","side":"sell","type":"limit","limit_price":"78.89","time_in_force":"day","client_order_id":"core-2026-11-23"}'
SECTOR_COOLDOWNS=XLV: 2 losers in a row, last 2026-11-19 - 8 trading days left
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | pass G1 44 | G2 68 | G3 12 | G4 67 | G5 46 | G8 41 | ALL 7
Top-7 (7 passers): PG (held), KO (held), AMT, XLP, WELL, XLV, JNJ
Near misses (one gate, all G3): AMZN, TJX, CMG, BAC, SCHW, XOM, CVX, COP, SLB, WMT, PM, NEE

### Yesterday's candidates (11-20 plan)
- WELL: not filled: KS-11 (G9), no slots
- AMZN: not filled: KS-11 (G9); now fails G3 (near miss)
- ABBV: not filled: KS-11 + XLV cooldown; G1/G8/G11 also failed at open

### Candidates (screen.py G1-G5, G8 PASS for AMT, WELL, XLP, XLV, JNJ)
Not used: PG, KO: G0 held. XLV, JNJ: XLV cooldown (G9), G6 not checked.

#### 1. WELL — Welltower (XLRE, rank 4)
G1 PASS $240.34 vs cap $284.60 | G2 PASS ADV20 $804M | G3 PASS 240.34 > 235.35 > 222.86 | G4 PASS R5 -1.7% | G5 PASS rank 4, RS63 +9.8% | G8 PASS stop 7.0% (~223.52), target 273.99, qty 1 = $240.34 (12.7%)
G6 PASS — next report 2027-02-09 (estimated, not confirmed) >= 2026-12-02 [perplexity: tradytics.com]; Q3 reported ~Oct 26.
G7 PASS — Senior-housing occupancy/rate growth, Q3 normalized FFO $1.67 (+25% y/y), raised full-year outlook; RBC sees mid-teens FFO growth 2027-28; Mizuho top healthcare REIT pick (11-20). Risk: REIT rate sensitivity.
News feed: 0 signals (48h).
CANDIDATE: WELL ref=240.34 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

#### 2. XLP — Consumer Staples Select Sector SPDR (XLP, rank 1)
G1 PASS $90.46 | G2 PASS ADV20 $1897M | G3 PASS 90.46 > 86.40 > 85.03 | G4 PASS R5 -2.0% | G5 PASS rank 1, RS63 +13.1% | G8 PASS stop 7.0% (~84.13), target 103.12, qty 3 = $271.38 (14.3%)
G6 PASS — ETF, no earnings report [perplexity].
G7 PASS — #1-ranked sector (defensive leader) in risk-off tape; RS63 +13.1% vs SPY. Risk: already hold KO+PG (same sector; 2-position cap).
News feed: 0 signals (48h).
CANDIDATE: XLP ref=90.46 stop_pct=7.0 sector=XLP g6=PASS g7=PASS

#### 3. AMT — American Tower (XLRE, rank 4)
G1 PASS $184.21 | G2 PASS ADV20 $531M | G3 PASS 184.21 > 179.65 > 178.21 | G4 PASS R5 -3.9% | G5 PASS rank 4, RS63 +12.9% | G8 PASS stop 7.0% (~171.32), target 210.00, qty 1 = $184.21 (9.7%)
G6 PASS — next report 2027-02-23 (estimated) >= 2026-12-02 [perplexity: finkut.com].
G7 PASS — Guidance raised third time in 2026, CoreSite revenue +17.4%, $2.0B added buyback (11-17), Deutsche Bank Buy (11-17), Dish $525M settlement (11-21). Risk: leverage/new debt; same sector as WELL.
News feed: 0 signals (48h).
CANDIDATE: AMT ref=184.21 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

### Decision
EVENT_TODAY=none (no timing block). Regime flipped to RISK-OFF: core target 30%, CORE_ACTION=SELL 5 SPYM limit 78.89 — market-open recomputes and executes (core order never blocked). SAT_ENTRIES_ALLOWED=no (KS-11; also positions 2/2 at the risk-off cap, SAT_SLOTS=0): expect no satellite entries. Candidates planned (WELL, AMT: XLRE; XLP: XLP) so market-open can act if gates clear. Selling the core will drop invested % below the 70% floor — expected consequence of the rule, flagged for the weekly review.

Health: run 07:20 ET | preflight=0 | mode=PAPER | ks=1 | notify=ok | perplexity=ok

## 2026-11-24 — Pre-market Research

### Preflight
NOW_ET=2026-11-24 07:08 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-12-03

### Regime and sectors
REGIME risk-off | SPY 722.29 vs SMA200 732.91 (-1.4%) | 4 consecutive closes below | flip needs 3 consecutive closes on the other side
Top sectors (bars through 2026-11-23): 1 XLP (+8.76) | 2 XLY (+6.59) | 3 XLV (+6.54) | 4 XLU (+6.23) | 5 XLRE (+3.00) | 6 XLF (+2.82) | 7 XLB (+0.52) | 8 XLI | 9 XLC | 10 XLE (-3.26) | 11 XLK (-5.69)

### Kill switches and core
KS-11 FAIL: 3 consecutive losers (last 2026-11-19) < 3 (else 5-day pause)
ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=no | SAT_SLOTS=0 (positions 2/2, today 0/2, week 0/3)
REGIME risk-off (SPY 722.29 vs SMA200 732.91; 4 consecutive closes below)
CORE SPYM: 7 sh = $590.59 (30.9%) | target 30.0% (risk-off) | band +/-5pp
CORE_ACTION=HOLD (in band)
SECTOR_COOLDOWNS=XLV: 2 losers in a row, last 2026-11-19 - 7 trading days left
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | pass G1 44 | G2 68 | G3 14 | G4 68 | G5 47 | G8 43 | ALL 7
Top-7 (7 passers): PG (held), KO (held), XLP, XLV, WELL, JNJ, AMZN
Near misses (one gate, all G3): TJX, CMG, BAC, SCHW, CVX, COP, WMT, PM, NEE, SO, CEG, VST

### Yesterday's candidates (11-23 plan)
- WELL: not filled: KS-11 (G9), no slots; G11 FAIL (ask +4.9%, spread 10.29%)
- AMT: not filled: KS-11 (G9), no slots; G11 ask +3.6% post-core. Not in today's screen top-7 (dropped: G3 no longer printed as passer)
- XLP: not filled: KS-11 (G9), no slots, sector cap

### Candidates
Not used: PG, KO: G0 held. XLP: passes screen but sector already holds KO+PG (sector cap 25%, G9 at execution). XLV, JNJ: XLV cooldown (G9), G6 not checked.

#### 1. WELL — Welltower (XLRE, rank 5)
G1 PASS $240.93 vs cap $286.81 | G2 PASS ADV20 $818M | G3 PASS 240.93 > 235.48 > 223.09 | G4 PASS R5 -1.5% | G5 PASS rank 5, RS63 +5.6% | G8 PASS stop 7.0% (~224.06), target 274.66, qty 1 = $240.93 (12.6%)
G6 PASS — next report 2027-02-09 (estimated, not confirmed) >= 2026-12-03 [perplexity: tradytics.com/finkut.com]; Q3 reported ~Oct 26.
G7 PASS — Senior-housing occupancy/rate growth; Q3 normalized FFO $1.67 (+25% y/y), raised 2026 outlook; RBC sees mid-teens FFO growth 2027-28; Mizuho top healthcare REIT pick (11-18). Risk: REIT rate sensitivity.
News feed: 0 signals (48h).
CANDIDATE: WELL ref=240.93 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

#### 2. AMZN — Amazon (XLY, rank 2)
G1 PASS $255.39 vs cap $286.81 | G2 PASS ADV20 $13847M | G3 PASS 255.39 > 255.07 > 245.38 (thin margin) | G4 PASS R5 -0.9% | G5 PASS rank 2, RS63 +3.5% | G8 PASS stop 9.3% (~231.55), target 303.06, qty 1 = $255.39 (13.4%)
G6 PASS — next report 2027-02-04 (estimated, source updated 2026-11-22) >= 2026-12-03 [perplexity: zacks.com]; Q3 reported late Oct.
G7 PASS — AWS growth >39% y/y with mgmt guiding >40% in 2027-28, AI run rate >$25B, compute booked through 2029 (11-17); #2-ranked sector. Risk: capex >$220B in 2026; G3 margin only $0.32 over SMA50.
News feed: 0 signals (48h).
CANDIDATE: AMZN ref=255.39 stop_pct=9.3 sector=XLY g6=PASS g7=PASS

#### 3. XLP — Consumer Staples Select Sector SPDR (XLP, rank 1)
G1-G5, G8 PASS (screen.py: close 90.38 > 86.52 > 85.04, R5 -2.4%, RS63 +10.2%, stop 7.0%, qty 3 = $271.14, 14.2%). G6 PASS — ETF, no earnings. G7 PASS — #1-ranked sector, defensive leader in risk-off tape. Risk: sector already held via KO+PG (G9 sector cap at execution).
CANDIDATE: XLP ref=90.38 stop_pct=7.0 sector=XLP g6=PASS g7=PASS

### Decision
EVENT_TODAY=none (no timing block). Regime risk-off, core HOLD in band (30.9% vs 30.0%). SAT_ENTRIES_ALLOWED=no (KS-11; positions 2/2 at risk-off cap, SAT_SLOTS=0): expect no satellite entries. Candidates planned (WELL: XLRE; AMZN: XLY; XLP) so market-open can act if gates clear. Invested ~50% (below 70% floor) is a consequence of the risk-off core target — flagged for weekly review.

Health: run 07:15 ET | preflight=0 | mode=PAPER | ks=1 | notify=ok | perplexity=ok

## 2026-11-25 — Pre-market Research

### Preflight
NOW_ET=2026-11-25 07:08 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-12-04

### Regime and sectors
REGIME risk-off | SPY 718.78 vs SMA200 733.04 (-1.9%) | 5 consecutive closes below | flip needs 3 consecutive closes on the other side
Top sectors (bars through 2026-11-24): 1 XLP (+11.61) | 2 XLV (+10.87) | 3 XLY (+7.88) | 4 XLU (+7.00) | 5 XLRE (+5.09) | 6 XLF (+4.37) | 7 XLC (+2.80) | 8 XLB | 9 XLI | 10 XLE | 11 XLK (-8.75)

### Kill switches and core
KS-11 FAIL: 3 consecutive losers (last 2026-11-19) < 3 (else 5-day pause)
ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=no | SAT_SLOTS=0 (positions 2/2, today 0/2, week 0/3)
REGIME risk-off (SPY 718.78 vs SMA200 733.04; 5 consecutive closes below)
CORE SPYM: 7 sh = $580.45 (30.4%) | target 30.0% (risk-off) | band +/-5pp
CORE_ACTION=HOLD (in band)
SECTOR_COOLDOWNS=XLV: 2 losers in a row, last 2026-11-19 - 6 trading days left
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | pass G1 44 | G2 68 | G3 15 | G4 68 | G5 47 | G8 42 | ALL 8
Top-8: PG (held), KO (held), XLP, XLV, JNJ, AMT, WELL, XLF
Near misses (one gate, all G3): GOOGL, NFLX, TMUS, AMZN, CMG, BAC, SCHW, XOM, CVX, COP, WMT, PM

### Yesterday's candidates (11-24 plan)
- WELL: not filled: KS-11 (G9), no slots 2/2 (G11 pass at open)
- AMZN: not filled: KS-11 (G9), no slots. Dropped today: G3 (no longer passes; near miss)
- XLP: not filled: KS-11, no slots, sector cap 33.6% > 25%

### Candidates
Not used: PG, KO (G0 held). XLV, JNJ: XLV sector cooldown (G9), not G6/G7-checked.

#### 1. WELL — Welltower (XLRE, rank 5)
G1-G5, G8 PASS (close 245.14 > 235.73 > 223.33, R5 -0.3%, RS63 +7.7%, stop 7.0% ~227.98, target 279.46, qty 1 = $245.14, 12.8%)
G6 PASS — next report 2027-02-16 (estimated, source updated 2026-11-20) >= 2026-12-04 [perplexity: tipranks.com]
G7 PASS — Senior-housing occupancy/pricing growth; Q3 FFO beat and raised 2026 outlook; Mizuho Outperform PT $270 (11-18); IBD Stock of the Day near buy point (11-20). Risk: REIT rate sensitivity.
News feed: 0 signals (48h).
CANDIDATE: WELL ref=245.14 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

#### 2. XLF — Financial Select Sector SPDR (XLF, rank 6)
G1-G5, G8 PASS (close 56.11 > 55.83 > 54.03, R5 -1.7%, RS63 +2.5% rank 6 OK, stop 7.0% ~52.18, target 63.97, qty 5 = $280.55, 14.7%)
G6 PASS — ETF, no earnings.
G7 PASS — Rank-6 sector ETF in a confirmed uptrend (above SMA50 > SMA200); fallback-eligible diversifier outside staples/healthcare/REIT. Risk: thin G3 margin ($0.28 over SMA50).
CANDIDATE: XLF ref=56.11 stop_pct=7.0 sector=XLF g6=PASS g7=PASS

#### 3. AMT — American Tower (XLRE, rank 5)
G1-G5, G8 PASS (close 182.83 > 179.80 > 178.29, R5 -0.2%, RS63 +10.2%, stop 7.0% ~170.03, target 208.43, qty 1 = $182.83, 9.6%)
G6 PASS — next report 2027-02-23 (estimated, source updated 2026-11-22) >= 2026-12-04 [perplexity: zacks.com]
G7 PASS — $525M DISH/EchoStar settlement cash by 12-31 (8-K 11-23); Deutsche Bank Buy, top tower pick (11-18/19). Risk: rate sensitivity; same sector as WELL.
News feed: 0 signals (48h).
CANDIDATE: AMT ref=182.83 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

#### 4. XLP — Consumer Staples Select Sector SPDR (XLP, rank 1)
G1-G5, G8 PASS (close 91.88 > 86.68 > 85.06, R5 +0.5%, RS63 +12.7%, stop 7.0% ~85.45, qty 3 = $275.64, 14.4%). G6 PASS — ETF. G7 PASS — #1 sector, defensive leader in risk-off tape. Risk: sector already held via KO+PG (sector cap at execution).
CANDIDATE: XLP ref=91.88 stop_pct=7.0 sector=XLP g6=PASS g7=PASS

### Decision
EVENT_TODAY=none (no timing block). Regime risk-off, core HOLD in band (30.4% vs 30.0%). SAT_ENTRIES_ALLOWED=no (KS-11; positions 2/2 at risk-off cap, SAT_SLOTS=0): expect no satellite entries today. Candidates planned (WELL XLRE; XLF; AMT XLRE; XLP) so market-open can act if gates clear. Invested ~50% (below 70% floor) is a consequence of the risk-off core target and KS-11; flagged for weekly review.

Health: run 07:30 ET | preflight=0 | mode=PAPER | ks=1 | notify=ok | perplexity=ok

### 2026-11-26 — pre-market: SKIPPED (market closed)
- Preflight exit 30: not a trading day (Thanksgiving). Next open 2026-11-27 09:30 ET (early close 13:00).
Health: run 07:08 ET | preflight=30 | mode=PAPER | ks=n/a | notify=n/a | perplexity=n/a

## 2026-11-27 — Pre-market Research

### Preflight
NOW_ET=2026-11-27 07:08 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-12-07 | EARLY_CLOSE=yes (13:00 ET)

### Regime and sectors
REGIME risk-off | SPY 716.70 vs SMA200 733.16 (-2.2%) | 6 consecutive closes below | flip needs 3 consecutive closes on the other side
Top: 1 XLP (+14.17) · 2 XLV (+11.75) · 3 XLY (+8.55) · 4 XLU (+8.35) · 5 XLRE (+7.75) · 6 XLF (+6.35) · 7 XLC (+5.13) · … · 11 XLK (-10.62)

### Kill switches and core
All 12 switches PASS (KS-11 now PASS: 3 losers, last 2026-11-19, cooldown elapsed).
ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 2/2, today 0/2, week 0/3)
REGIME risk-off (SPY 716.70 vs SMA200 733.16; 6 consecutive closes below)
CORE SPYM: 7 sh = $599.34 (31.2%) | target 30.0% (risk-off) | band +/-5pp
CORE_ACTION=HOLD (in band)
SECTOR_COOLDOWNS=XLV: 2 losers in a row, last 2026-11-19 - 5 trading days left
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | pass G1 44 | G2 68 | G3 15 | G4 68 | G5 48 | G8 41 | ALL 8
Top 8: PG(XLP) · KO(XLP) · XLP · XLV · WELL(XLRE) · AMT(XLRE) · JNJ(XLV) · XLF — scores +35.91 / +23.59 / +21.94 / +18.80 / +17.53 / +16.69 / +14.54 / +8.69

### Candidates
- PG, KO: held (G0). XLP: XLP sector already 33.9% > 25% cap. XLV, JNJ: XLV sector cooldown (5 days left).

#### 1. WELL — Welltower (XLRE, rank 5)
G1-G5, G8 PASS (close 246.18 > 235.96 > 223.55, R5 -0.4%, RS63 +9.8%, stop 7.0% ~228.95, target 280.65, qty 1 = $246.18, 12.8%)
G6 PASS — next report 2027-02-09 (estimated) >= 2026-12-07 [perplexity: seekingalpha.com/funkfolio]
G7 PASS — Q3 beat (normalized FFO $1.67, occupancy 88.3%) with raised FY guidance (11-24/26); seniors-housing demographics drive NOI growth. Risk: rate sensitivity; pension fund trimmed stake (11-25).
News feed: 0 signals (48h).
CANDIDATE: WELL ref=246.18 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

#### 2. XLF — Financial Select Sector SPDR (XLF, rank 6)
G1-G5, G8 PASS (close 56.51 > 55.84 > 54.05, R5 +0.2%, RS63 +4.7% rank 6 OK, stop 7.0% ~52.55, target 64.42, qty 5 = $282.55, 14.7%)
G6 PASS — ETF, no earnings.
G7 PASS — Rank-6 sector ETF in confirmed uptrend; diversifier outside staples/healthcare/REIT. Risk: thin G3 margin ($0.67 over SMA50).
CANDIDATE: XLF ref=56.51 stop_pct=7.0 sector=XLF g6=PASS g7=PASS

#### 3. AMT — American Tower (XLRE, rank 5)
G1-G5, G8 PASS (close 184.59 > 179.97 > 178.32, R5 -0.1%, RS63 +13.0%, stop 7.0% ~171.67, target 210.43, qty 1 = $184.59, 9.6%)
G6 PASS — next report 2027-02-23 (estimated) >= 2026-12-07 [perplexity: zacks.com]
G7 PASS — $525M DISH/EchoStar settlement cash by 12-31 (8-K 11-23); Q3 AFFO $2.87 with raised 2026 outlook (11-26). Risk: rate sensitivity, DISH churn; same sector as WELL.
News feed: 0 signals (48h).
CANDIDATE: AMT ref=184.59 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

### Yesterday's candidates (2026-11-25 plan; 11-26 holiday)
- WELL: not filled: KS-11 and no slots (2/2)
- XLF: not filled: KS-11 and no slots (2/2)
- AMT: not filled: KS-11 and no slots (2/2)
- XLP: not filled: KS-11, no slots, XLP 33.9% > 25% sector cap

### Decision
EVENT_TODAY=none (no timing block). Regime risk-off, core HOLD in band (31.2% vs 30.0%). KS-11 cleared, but SAT_SLOTS=0 (positions 2/2 at risk-off cap): expect no satellite entries today unless a slot frees. Candidates planned (WELL, XLF, AMT; 2 sectors). Early close 13:00 ET is not a block. Invested ~50% is structural to risk-off core target 30%; flagged for weekly review.

Health: run 07:15 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-11-30 — Pre-market Research

### Preflight
NOW_ET=2026-11-30 07:08 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-12-08

### Regime and sectors
REGIME risk-off | SPY 728.32 vs SMA200 733.34 (-0.7%) | 7 consecutive closes below | flip needs 3 consecutive closes on the other side
Top: 1 XLP (+13.11) · 2 XLV (+10.57) · 3 XLY (+8.70) · 4 XLU (+8.14) · 5 XLRE (+7.52) · 6 XLF (+5.62) · 7 XLC (+5.18) · 8 XLB · … · 11 XLK (-9.44)

### Kill switches and core
All 12 switches PASS.
ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 2/2, today 0/2, week 0/3)
REGIME risk-off (SPY 728.32 vs SMA200 733.34; 7 consecutive closes below)
CORE SPYM: 7 sh = $601.37 (31.2%) | target 30.0% (risk-off) | band +/-5pp
CORE_ACTION=HOLD (in band)
SECTOR_COOLDOWNS=XLV: 2 losers in a row, last 2026-11-19 - 4 trading days left
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | pass G1 44 | G2 68 | G3 18 | G4 67 | G5 48 | G8 42 | ALL 9
Top 9: PG(XLP) +33.02 · XLP +20.00 · KO(XLP) +19.90 · WELL(XLRE) +18.01 · XLV +17.05 · AMT(XLRE) +13.44 · JNJ(XLV) +11.79 · NUE(XLB) +7.91 · XLF +7.48

### Candidates
- PG, KO: held (G0). XLP: sector 33.9% > 25% cap. XLV, JNJ: XLV sector cooldown (4 days left).

#### 1. WELL — Welltower (XLRE, rank 5)
G1-G5, G8 PASS (close 249.69 > 236.31 > 223.76, R5 +2.7%, RS63 +10.2%, stop 7.0% ~232.21, target 284.65, qty 1 = $249.69, 13.0%)
G6 PASS — next report 2027-02-09 (estimated) >= 2026-12-08 [perplexity: seekingalpha.com/symbol/WELL/earnings]
G7 PASS — Q3 beat (normalized FFO $1.67, occupancy 88.3%, SS NOI +21.0%) with raised FY guidance (11-24); ~$15.5B senior-housing acquisitions to feed NOI growth. Risk: rate sensitivity.
News feed: 0 signals (48h).
CANDIDATE: WELL ref=249.69 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

#### 2. XLF — Financial Select Sector SPDR (XLF, rank 6)
G1-G5, G8 PASS (close 57.16 > 55.87 > 54.07, R5 +2.8%, RS63 +3.7% rank 6 OK, stop 7.0% ~53.16, target 65.16, qty 5 = $285.80, 14.8%)
G6 PASS — ETF, no earnings.
G7 PASS — Rank-6 sector ETF in confirmed uptrend; diversifier outside staples/healthcare/REIT. Risk: thin G3 margin ($1.29 over SMA50).
CANDIDATE: XLF ref=57.16 stop_pct=7.0 sector=XLF g6=PASS g7=PASS

#### 3. NUE — Nucor (XLB, rank 8)
G1-G5, G8 PASS (close 256.75 > 253.47 > 230.84, R5 +3.8%, RS63 +7.8% override, stop 7.0% ~238.68, target 292.89, qty 1 = $256.75, 13.3%)
G6 PASS — next report 2027-01-25 (estimated) >= 2026-12-08 [perplexity: clearthesis.ai/earnings/NUE]
G7 PASS — Q3 beat on higher steel prices/shipments, upward estimate revisions (11-25), Zacks Rank #1 (11-26), possible early-Dec dividend raise (prospective). Risk: Asian imports despite tariffs (11-24).
News feed: 0 signals (48h).
CANDIDATE: NUE ref=256.75 stop_pct=7.0 sector=XLB g6=PASS g7=PASS

#### 4. AMT — American Tower (XLRE, rank 5)
G1-G5, G8 PASS (close 184.93 > 180.15 > 178.35, R5 +2.1%, RS63 +10.3%, stop 7.0% ~171.98, target 210.82, qty 1 = $184.93, 9.6%)
G6 PASS — next report 2027-02-25 (estimated) >= 2026-12-08 [perplexity: tipranks.com]
G7 PASS — $525M DISH/EchoStar settlement cash by 12-31 (8-K 11-23); Q3 AFFO $2.87 beat; 2027 tenant-billings growth should improve as DISH churn fades. Risk: rate sensitivity; same sector as WELL.
News feed: 0 signals (48h).
CANDIDATE: AMT ref=184.93 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

### Yesterday's candidates (2026-11-27 plan)
- WELL: not filled: no slots (2/2)
- XLF: not filled: no slots (2/2)
- AMT: not filled: no slots (2/2); also G11 spread 6.08%
- XLP: not planned (sector cap)

### Decision
EVENT_TODAY=none (no timing block). Regime risk-off, core HOLD in band (31.2% vs 30.0%). SAT_SLOTS=0 (positions 2/2 at risk-off cap): expect no satellite entries unless a slot frees. Candidates planned: WELL, XLF, NUE, AMT (3 sectors). Invested ~50% is structural to the risk-off core target; already flagged in LESSONS 11-27 for weekly review.

Health: run 07:20 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-12-01 — Pre-market Research

### Preflight
NOW_ET=2026-12-01 07:08 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-12-09

### Regime and sectors
REGIME risk-off | SPY 732.92 vs SMA200 733.60 (-0.1%) | 8 consecutive closes below | flip needs 3 consecutive closes on the other side
Top: 1 XLP (+9.98) · 2 XLV (+8.13) · 3 XLY (+7.94) · 4 XLC (+7.58) · 5 XLU (+6.65) · 6 XLRE (+4.85) · 7 XLF (+3.80) · 8 XLB · … · 11 XLK (-9.14)

### Kill switches and core
All 12 switches PASS (KS-11 note: 3 consecutive losers, last 2026-11-19, shown PASS by script).
ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 2/2, today 0/2, week 0/3)
REGIME risk-off (SPY 732.92 vs SMA200 733.60; 8 consecutive closes below)
CORE SPYM: 7 sh = $607.30 (31.5%) | target 30.0% (risk-off) | band +/-5pp
CORE_ACTION=HOLD (in band)
SECTOR_COOLDOWNS=XLV: 2 losers in a row, last 2026-11-19 - 3 trading days left
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | pass G1 43 | G2 68 | G3 20 | G4 65 | G5 47 | G8 41 | ALL 11
Top 10: PG(XLP) +29.85 · KO(XLP) +16.70 · XLP +15.87 · XLV +14.10 · WELL(XLRE) +13.29 · AMT(XLRE) +11.51 · AMZN(XLY) +9.49 · JNJ(XLV) +7.97 · NUE(XLB) +7.53 · COP(XLE) +7.49

### Candidates
- PG, KO: held (G0). XLP: sector at cap (>25%). XLV, JNJ: XLV sector cooldown (3 days left). COP: SCREEN_OK but not researched (4 candidates from 3 sectors already; pipeline minimum met).

#### 1. WELL — Welltower (XLRE, rank 6)
G1-G5, G8 PASS (close 245.35 > SMA50 236.64 > SMA200 223.95, R5 +2.1%, RS63 +8.3%, stop 7.0% ~228.18, target 279.70, qty 1 = $245.35, 12.7%)
G6 PASS — next report 2027-02-09 (estimated) >= 2026-12-09 [seekingalpha.com/symbol/WELL/earnings]
G7 PASS — Q3 normalized FFO $1.67 beat ($1.64 cons.) with raised FY26 guidance (11-26); ~$15.5B senior-housing acquisitions feed NOI growth; Barclays PT $273 from $246 (12-01). Risk: rate sensitivity.
News feed: 0 signals (48h).
CANDIDATE: WELL ref=245.35 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

#### 2. AMZN — Amazon (XLY, rank 3)
G1-G5, G8 PASS (close 258.74 > SMA50 255.28 > SMA200 246.33, R5 +4.8%, RS63 +4.1% but XLY rank 3 OK, stop 7.9% ~238.36, target 299.51, qty 1 = $258.74, 13.4%)
G6 PASS — next report 2027-02-04 (estimated) >= 2026-12-09 [fintwit.ai]
G7 PASS — Leader of top-3 sector (XLY) in confirmed uptrend; AWS re:Invent 11-30 to 12-04 plus AI/Decart deal (11-24) and holiday retail strength are near-term drivers. Risk: Bernstein flagged AWS usage ~16% below Q3 levels (11-26); insider scheduled sales.
News feed: 0 signals (48h).
CANDIDATE: AMZN ref=258.74 stop_pct=7.9 sector=XLY g6=PASS g7=PASS

#### 3. NUE — Nucor (XLB, rank 8)
G1-G5, G8 PASS (close 258.87 > SMA50 253.68 > SMA200 231.19, R5 +8.0%, RS63 +8.1% override, stop 7.0% ~240.75, target 295.11, qty 1 = $258.87, 13.4%)
G6 PASS — next report 2027-01-25 (estimated) >= 2026-12-09 [clearthesis.ai/earnings/NUE]
G7 PASS — Q3 EPS $5.80 vs $2.63 y/y on higher steel prices/shipments; BofA Buy PT $300 (11-24), UBS Buy PT $307; possible early-Dec dividend raise (prospective only). Risk: Asian imports despite tariffs (11-24).
News feed: 0 signals (48h).
CANDIDATE: NUE ref=258.87 stop_pct=7.0 sector=XLB g6=PASS g7=PASS

#### 4. AMT — American Tower (XLRE, rank 6)
G1-G5, G8 PASS (close 184.57 > SMA50 180.37 > SMA200 178.33, R5 +0.2%, RS63 +9.5%, stop 7.0% ~171.65, target 210.41, qty 1 = $184.57, 9.6%)
G6 PASS — next report 2027-02-23 (estimated) >= 2026-12-09 [seekingalpha.com/symbol/AMT/earnings]
G7 PASS — $525M DISH/EchoStar settlement cash expected by 12-31 (11-24, subject to court approval); EUR1.2B refinancing done (11-25); data-center/tower leasing demand. Risk: rate sensitivity; DISH churn; same sector as WELL.
News feed: 0 signals (48h).
CANDIDATE: AMT ref=184.57 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

### Rejected screen passers
- PG, KO: G0 (held). XLP: sector cap. XLV, JNJ: sector cooldown. COP: not researched (surplus; screen passed).

### Yesterday's candidates (2026-11-30 plan)
- WELL: not filled: no slots (2/2); G11 spread 11.33%
- XLF: not filled: no slots (2/2)
- NUE: not filled: no slots (2/2); G11 spread 6.40%
- AMT: not filled: no slots (2/2); G11 spread 5.39%

### Decision
EVENT_TODAY=none (no timing block). Regime risk-off, core HOLD in band (31.5% vs 30.0%). SAT_SLOTS=0 (positions 2/2 at risk-off cap): expect no satellite entries unless a slot frees. Candidates planned: WELL, AMZN, NUE, AMT (3 sectors). Invested ~50% is structural to the risk-off target (see LESSONS 11-27).

Health: run 07:20 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-12-02 — Pre-market Research

### Preflight
NOW_ET=2026-12-02 07:08 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-12-10

### Regime and sectors
REGIME risk-off | SPY 739.05 vs SMA200 733.89 (+0.7%) | 1 consecutive close above | flip needs 3 consecutive closes on the other side
Top: 1 XLY (+8.18) · 2 XLC (+8.10) · 3 XLP (+6.30) · 4 XLU · 5 XLV · 6 XLI · 7 XLF · 8 XLRE · 9 XLB · 10 XLE · 11 XLK (-6.22)

### Kill switches and core
All 12 switches PASS (KS-11 note: 3 consecutive losers, last 2026-11-19, shown PASS by script).
ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 2/2, today 0/2, week 0/3)
CORE SPYM: 7 sh = $608.58 (31.5%) | target 30.0% (risk-off) | band +/-5pp
CORE_ACTION=HOLD (in band)
SECTOR_COOLDOWNS=XLV: 2 losers in a row, last 2026-11-19 - 2 trading days left
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | pass G1 44 | G2 68 | G3 20 | G4 66 | G5 50 | G8 43 | ALL 12
Top 10: WMT(XLP) +25.87 · PG(XLP) +24.97 · ANET(XLK) +15.45 · ABBV(XLV) +11.94 · AMZN(XLY) +11.66 · XLP +10.88 · KO(XLP) +10.83 · NUE(XLB) +9.88 · XLV +8.30 · AMT(XLRE) +6.09

### Candidates
Skipped: PG, KO held (G0); WMT, XLP sector XLP at 25% cap; ABBV, XLV sector cooldown (2 days left); AMT screen OK but not researched (3 candidates/3 sectors already).

#### 1. AMZN — Amazon (XLY, rank 1)
G1 PASS $262.48 ≤ $289.39 | G2 PASS $12821M | G3 PASS 262.48>255.36>246.65 | G4 PASS R5 +2.8% | G5 PASS rank 1 | G8 PASS stop 8.0% ~241.37, target 304.71, qty 1 = 13.6%
G6 PASS — next report 2027-02-04 (estimated) ≥ 2026-12-10 [barrons.com research-ratings, updated 2026-11-30]
G7 PASS — Leader of #1 sector in uptrend; Black Friday record $13.1B online sales (11-27), AWS re:Invent 11-30–12-04 with AI chip/Quick launches. Risk: Bernstein AWS usage ~16% below Q3 (11-25).
News feed: 0 signals (48h).
CANDIDATE: AMZN ref=262.48 stop_pct=8.0 sector=XLY g6=PASS g7=PASS

#### 2. NUE — Nucor (XLB, rank 9)
G1 PASS | G2 PASS $401M | G3 PASS 268.83>254.21>231.62 | G4 PASS R5 +8.3% | G5 PASS RS63 +9.7% override | G8 PASS stop 7.0% ~250.01, target 306.47, qty 1 = 13.9%
G6 PASS — next report 2027-01-25 (estimated) ≥ 2026-12-10 [textpopcorn.com/stocks/nue, as of 2026-12-01]
G7 PASS — Steel prices at four-year high on data-center demand and 50% tariffs; Q3 beat on higher prices/shipments, upward estimate revisions, UBS/BofA Buy (11-25). Risk: Asian imports; R5 +8.3% near upper band.
News feed: 0 signals (48h).
CANDIDATE: NUE ref=268.83 stop_pct=7.0 sector=XLB g6=PASS g7=PASS

#### 3. ANET — Arista Networks (XLK, rank 11)
G1 PASS | G2 PASS $1756M | G3 PASS 195.71>189.63>169.69 | G4 PASS R5 +9.8% | G5 PASS RS63 +6.4% override | G8 PASS stop 10.0% ~176.14, target 234.85, qty 1 = 10.1%
G6 PASS — next report 2027-02-11 (estimated) ≥ 2026-12-10 [brv.finance/stocks/ANET/earnings]
G7 PASS — AI-networking demand story, Etherlink expansion, Zacks Rank #1 (11-27), +6.5% on 11-27, presented at UBS conf 12-01. Risk: insider sales ($2.2M 11-30), unconfirmed secondary rumor (11-25), weakest sector.
News feed: 0 signals (48h).
CANDIDATE: ANET ref=195.71 stop_pct=10.0 sector=XLK g6=PASS g7=PASS

### Yesterday's candidates (2026-12-01 plan)
- WELL: not filled: no slots (2/2); G11 spread
- AMZN: not filled: no slots (2/2)
- NUE: not filled: no slots (2/2); G11 spread
- AMT: not filled: no slots (2/2); G11 spread

### Decision
EVENT_TODAY=none (no timing block). Regime risk-off, core HOLD in band (31.5% vs 30.0%). SAT_SLOTS=0 (2/2 at risk-off cap): no satellite entries expected unless a slot frees. Candidates planned: AMZN, NUE, ANET (3 sectors). Invested ~50% structural to risk-off target (LESSONS 11-27). Regime watch: 1 close above SMA200; 2 more flips to risk-on.

Health: run 07:22 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-12-03 — Pre-market Research

### Preflight
NOW_ET=2026-12-03 07:08 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-12-11

### Regime and sectors
REGIME risk-off | SPY 738.86 vs SMA200 734.17 (+0.6%) | 2 consecutive closes above | flip needs 3 consecutive closes on the other side
Top: 1 XLC (+6.92) · 2 XLY (+6.78) · 3 XLP (+6.65) · 4 XLU · 5 XLV · 6 XLRE · 7 XLI · 8 XLF · 9 XLB · 10 XLE · 11 XLK (-5.63)

### Kill switches and core
All 12 switches PASS (KS-11 note: 2 consecutive losers of 2%+, last 2026-11-19).
ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 2/2, today 0/2, week 0/3)
REGIME risk-off (SPY 738.86 vs SMA200 734.17; 2 consecutive closes above)
CORE SPYM: 11 sh = $946.22 (49.3%) | target 50.0% (risk-off) | band +/-5pp
CORE_ACTION=HOLD (in band)
SECTOR_COOLDOWNS=none
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | pass G1 44 | G2 68 | G3 23 | G4 64 | G5 50 | G8 43 | ALL 12
Top 10: PG(XLP) +25.68 · WMT(XLP) +23.28 · ABBV(XLV) +13.21 · XLP +11.96 · KO(XLP) +10.85 · AMZN(XLY) +10.68 · XLV +10.41 · AMT(XLRE) +8.65 · WELL(XLRE) +8.41 · EOG(XLE) +5.90

### Yesterday's candidates (2026-12-02 plan)
- AMZN: not filled: no slots (2/2) (G9)
- NUE: not filled: no slots (2/2); G9, G11
- ANET: not filled: no slots (2/2); G11 spread 5.19%

### Candidates
Skipped: PG, KO held (G0); WMT, XLP at sector cap (2 positions); XLP same sector; WELL screen OK, not researched (same sector as AMT, 3 candidates already).

#### 1. ABBV — AbbVie (XLV, rank 5)
G1 PASS $286.20 ≤ $287.63 | G2 PASS $1691M | G3 PASS 286.20>282.85>244.73 | G4 PASS R5 -4.7% | G5 PASS rank 5 | G8 PASS stop 7.0% ~266.17, target 326.27, qty 1 = 14.9%
G6 PASS — next report 2027-02-03 (estimated) ≥ 2026-12-11 [Perplexity, source updated 2026-12-02]
G7 PASS — Skyrizi/Rinvoq growth (~23%/24% in Q3) now past Humira's peak; raised guidance; bretisilocin to Phase III (12-02); RINVOQ vitiligo/alopecia decisions and Skyrizi Crohn's SC induction ahead. Risk: Humira erosion, sector (XLV) cooldown history.
News feed: 0 signals (48h).
CANDIDATE: ABBV ref=286.20 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 2. AMZN — Amazon (XLY, rank 2)
G1 PASS $262.47 ≤ $287.63 | G2 PASS $13093M | G3 PASS 262.47>255.51>246.95 | G4 PASS R5 +4.0% | G5 PASS rank 2 | G8 PASS stop 7.9% ~241.81, target 303.80, qty 1 = 13.7%
G6 PASS — next report 2027-02-04 (estimated) ≥ 2026-12-11 [Perplexity, sources updated 2026-12-02]
G7 PASS — Leader of #2 sector in uptrend; AWS re:Invent (11-30–12-04), faster AI chip report (12-01), strong holiday sales data. Risk: heavy AI capex, labor pressure, unconfirmed $7.5B Decart report.
News feed: 0 signals (48h).
CANDIDATE: AMZN ref=262.47 stop_pct=7.9 sector=XLY g6=PASS g7=PASS

#### 3. AMT — American Tower (XLRE, rank 6)
G1 PASS $182.89 | G2 PASS $471M | G3 PASS 182.89>180.67>178.23 | G4 PASS R5 +0.0% | G5 PASS rank 6 | G8 PASS stop 7.0% ~170.09, target 208.49, qty 1 = 9.5%
G6 PASS — next report 2027-02-23 (estimated) ≥ 2026-12-11 [Perplexity, source updated 2026-12-02]
G7 PASS — Trend within #6 sector; proposed DISH/EchoStar settlement ($525M cash by 12-31), 2027 organic growth acceleration expected, UBS conf 12-08. Risk: DISH churn, leverage/financing, weak 63d absolute trend (RS63 +9.2% is relative).
News feed: 0 signals (48h).
CANDIDATE: AMT ref=182.89 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

### Decision
EVENT_TODAY=none (no timing block). Regime risk-off (2/3 closes above SMA200; one more flips to risk-on, which would lift the satellite cap to 3 and raise the core target). Core HOLD in band (49.3% vs 50.0%). SAT_SLOTS=0 (2/2 at risk-off cap): no satellite entries unless a slot frees. Candidates planned: ABBV (XLV), AMZN (XLY), AMT (XLRE). NFP 12-04 blocks new satellites tomorrow.

Health: run 07:20 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-12-04 — Pre-market Research

### Preflight
NOW_ET=2026-12-04 07:07 | EVENT_TODAY=NFP | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-12-14

### Regime and sectors
REGIME risk-on | SPY 739.18 vs SMA200 734.43 (+0.6%) | 3 consecutive closes above (flipped from risk-off)
Top: 1 XLP (+8.53) · 2 XLY (+6.52) · 3 XLU (+6.50) · 4 XLV (+5.47) · 5 XLC · 6 XLRE · 7 XLI · 8 XLB · 9 XLF · 10 XLE · 11 XLK (-4.54)

### Kill switches and core
All 12 switches PASS (KS-11 note: 2 consecutive losers of 2%+, last 2026-11-19).
ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=1 (positions 2/3, today 0/2, week 0/3)
CORE SPYM: 11 sh = $952.38 (49.3%) | target 60.9% (risk-on) | band +/-5pp
CORE_ACTION=BUY 2 SPYM limit 87.08 ($174.16)
SECTOR_COOLDOWNS=none
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | pass G1 44 | G2 68 | G3 22 | G4 64 | G5 49 | G8 42 | ALL 10
Top 10: PG(XLP) +28.65 · WMT(XLP) +22.13 · ABBV(XLV) +15.09 · XLP +14.50 · KO(XLP) +12.23 · WELL(XLRE) +11.38 · XLY +10.57 · XLV +10.34 · AMZN(XLY) +6.97 · AMT(XLRE) +6.20

### Yesterday's candidates (2026-12-03 plan)
- ABBV: not filled: no slots 2/2 (G9); also G8 qty 0 at open
- AMZN: not filled: no slots 2/2 (G9)
- AMT: not filled: no slots 2/2 (G9)

### Candidates
Skipped: PG, KO held (G0); WMT, XLP — XLP sector at cap (2 positions). AMZN/AMT screen OK, not shortlisted (ABBV, XLY, WELL already give 3 sectors).

#### 1. ABBV — AbbVie (XLV, rank 4)
G1 PASS $285.60 ≤ $289.53 | G2 PASS $1622M | G3 PASS 285.60>283.26>245.01 | G4 PASS R5 -3.0% | G5 PASS rank 4, RS63 +14.2% | G8 PASS stop 7.0% ~265.61, target 325.58, qty 1 = 14.8%
G6 PASS — next report 2027-02-03 (estimated) ≥ 2026-12-14 [Perplexity, sources updated 2026-12-02/04]
G7 PASS — Skyrizi/Rinvoq growth past Humira; RINVOQ vitiligo FDA approval (11-29), pipeline catalysts (Piper Sandler 12-02). Risk: Humira erosion; XLV volatility.
News feed: 0 signals (48h).
CANDIDATE: ABBV ref=285.60 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 2. XLY — Consumer Discretionary SPDR (XLY, rank 2)
G1 PASS $120.77 | G2 PASS $1085M | G3 PASS 120.77>115.45>115.44 | G4 PASS R5 +2.8% | G5 PASS rank 2, RS63 +8.1% | G8 PASS stop 7.0% ~112.32, target 137.68, qty 2 = 12.5%
G6 PASS — ETF, no single-issuer earnings (n/a)
G7 PASS — #2 sector in uptrend, reclaimed SMA50; holiday spending (Adobe: Thanksgiving online +10.4% y/y), BofA staples→discretionary rotation (11-27). Risk: SMA50≈SMA200 (thin trend margin); Black Friday foot traffic -2.9%.
News feed: 0 signals (48h).
CANDIDATE: XLY ref=120.77 stop_pct=7.0 sector=XLY g6=PASS g7=PASS

#### 3. WELL — Welltower (XLRE, rank 6)
G1 PASS $250.74 | G2 PASS $755M | G3 PASS 250.74>237.54>224.47 | G4 PASS R5 +1.9% | G5 PASS rank 6, RS63 +8.4% | G8 PASS stop 7.0% ~233.19, target 285.84, qty 1 = 13.0%
G6 PASS — next report 2027-02-09 (estimated) ≥ 2026-12-14 [Perplexity]
G7 PASS — Trend leader in #6 sector, 10.2% above SMA200 with price at -1.7% of 52w high; Barclays PT raised to $273 (12-01, Hold). Risk: rate sensitivity; no fresh company catalyst found.
News feed: 0 signals (48h).
CANDIDATE: WELL ref=250.74 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

### Decision
EVENT_TODAY=NFP → market-open opens NO new satellites today (candidates stand for the next session). Regime flipped to risk-on: core target 60.9%, CORE_ACTION=BUY 2 SPYM (core orders are never blocked). SAT_SLOTS=1 once entries reopen. Candidates planned: ABBV (XLV), XLY (XLY), WELL (XLRE).

Health: run 07:25 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-12-07 — Pre-market Research

### Preflight
NOW_ET=2026-12-07 07:08 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-12-15

### Regime and sectors
REGIME risk-on | SPY 728.08 vs SMA200 734.65 (-0.9%) | 1 consecutive closes below | flip needs 3 consecutive closes on the other side
Top: 1 XLP (+10.38) · 2 XLV (+8.19) · 3 XLU (+7.72) · 4 XLY (+6.48) · 5 XLC · 6 XLRE · 7 XLI · 8 XLB · 9 XLE · 10 XLF · 11 XLK (-6.25)

### Kill switches and core
All 12 switches PASS (KS-11 note: 2 consecutive losers of 2%+, last 2026-11-19).
ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=1 (positions 2/3, today 0/2, week 0/3)
REGIME risk-on (SPY 728.08 vs SMA200 734.65; 1 consecutive closes below)
CORE SPYM: 13 sh = $1,113.06 (58.0%) | target 60.7% | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none
Note: regime watch — SPY closed below SMA200 on 12-04 (1 of 3 closes needed for risk-off).

### Screen
Screened 68 (0 no data) | pass G1 44 | G2 68 | G3 23 | G4 67 | G5 53 | G8 43 | ALL 10
Top 10: PG(XLP) +30.65 · WMT(XLP) +25.37 · XLP +17.87 · WELL(XLRE) +16.82 · KO(XLP) +16.64 · XLV +14.99 · ANET(XLK) +14.09 · AMT(XLRE) +12.96 · XLY +11.41 · JNJ(XLV) +4.02

### Yesterday's candidates (2026-12-04 plan)
- ABBV: dropped: G1/G8 (price 288.69 > cap 288.67 at open; now outside top-10); NFP block
- XLY: not filled: NFP day (G10); stands
- WELL: not filled: NFP day (G10); stands

### Candidates
Skipped: PG, KO held (G0); WMT, XLP — XLP sector at cap (2 positions). JNJ not shortlisted (ranks below; XLV covered by XLV ETF).

#### 1. WELL — Welltower (XLRE, rank 6)
G1 PASS $254.11 ≤ $287.93 | G2 PASS $725M | G3 PASS 254.11>237.95>224.70 | G4 PASS R5 +1.8% | G5 PASS rank 6, RS63 +13.1% | G8 PASS stop 7.0% ~236.32, target 289.69, qty 1 = 13.2%
G6 PASS — next report 2027-02-09 (estimated) ≥ 2026-12-15 [Perplexity: marketscreener calendar, 12-07]
G7 PASS — Trend leader in #6 sector, 13.1% RS63, within 0.4% of 52w high; Barclays PT raised to $273 on higher FFO estimates (12-01). Risk: rate sensitivity; no fresh company-specific event.
News feed: 0 signals (48h).
CANDIDATE: WELL ref=254.11 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

#### 2. XLV — Health Care Select SPDR (XLV, rank 2)
G1 PASS $185.38 | G2 PASS $2222M | G3 PASS 185.38>179.10>162.05 | G4 PASS R5 +0.6% | G5 PASS rank 2, RS63 +13.6% | G8 PASS stop 7.0% ~172.40, target 211.33, qty 1 = 9.7%
G6 PASS — ETF, no single-issuer earnings (n/a)
G7 PASS — #2 sector in a confirmed uptrend (RS63 +13.6%), defensive leadership while XLK is rank 11. Risk: R21 -2.3% pullback; sector rotation back to tech.
News feed: 0 signals (48h).
CANDIDATE: XLV ref=185.38 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 3. XLY — Consumer Discretionary SPDR (XLY, rank 4)
G1 PASS $119.95 | G2 PASS $1003M | G3 PASS 119.95>115.64>115.46 | G4 PASS R5 -0.0% | G5 PASS rank 4, RS63 +9.9% | G8 PASS stop 7.0% ~111.55, target 136.74, qty 2 = 12.5%
G6 PASS — ETF, n/a
G7 PASS — #4 sector, RS63 +9.9%; holiday spending and staples→discretionary rotation carried from 12-04 research. Risk: SMA50≈SMA200 (thin trend margin); SPY near SMA200.
News feed: 0 signals (48h).
CANDIDATE: XLY ref=119.95 stop_pct=7.0 sector=XLY g6=PASS g7=PASS

Also screen OK, not carried (G6 PASS both; only 1 slot): AMT (XLRE, same sector as WELL; earnings 2027-02-25 est.), ANET (XLK rank 11 via RS63 override, R5 +12.2%, 10% stop, Form 144 insider sale 12-03). Neither written as CANDIDATE.

### Decision
EVENT_TODAY=none → market-open may open 1 satellite (SAT_SLOTS=1). Priority by rank: WELL, XLV, XLY (3 sectors). Core HOLD. FOMC 12-09, CPI 12-10 will block entries on those days.

Health: run 07:20 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-12-08 — Pre-market Research

### Preflight
NOW_ET=2026-12-08 07:08 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-12-16

### Regime and sectors
REGIME risk-on | SPY 721.14 vs SMA200 734.81 (-1.9%) | 2 consecutive closes below | flip needs 3 consecutive closes on the other side
Top: 1 XLP (+9.41) · 2 XLV (+9.30) · 3 XLC (+5.68) · 4 XLU (+5.54) · 5 XLY (+5.07) · 6 XLRE (+3.94) · 7 XLI · 8 XLB · 9 XLE · 10 XLF · 11 XLK (-6.01)

### Kill switches and core
All 12 switches PASS (KS-11 note: 2 consecutive losers of 2%+, last 2026-11-19).
ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 3/3, today 0/2, week 1/3)
REGIME risk-on (SPY 721.14 vs SMA200 734.81; 2 consecutive closes below)
CORE SPYM: 13 sh = $1,108.44 (58.0%) | target 62.4% | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none
Note: regime watch — a 3rd close below SMA200 (today's) flips risk-off: core target 50%, satellites cap 2.

### Screen
Screened 68 (0 no data) | pass G1 43 | G2 68 | G3 22 | G4 67 | G5 52 | G8 42 | ALL 9
Top 10: WMT(XLP) +24.43 · XLV +17.67 · XLP +17.35 · KO(XLP) +16.01 · WELL(XLRE) +15.77 · NUE(XLB) +14.87 · AMT(XLRE) +12.79 · XLY +9.46 · JNJ(XLV) +5.40

### Yesterday's candidates (2026-12-07 plan)
- WELL: FILLED 1 @ 257.25, stop 7% set
- XLV: not filled: no slot (qty 0 / slots full)
- XLY: not filled: no slot (qty 0 / slots full)

### Candidates
Skipped: WMT, XLP, KO — XLP at sector cap / held (G0). WELL held. JNJ below XLV ETF in rank, same sector. AMT: SCREEN_OK but same sector as WELL; not carried (G6 not checked).
SAT_SLOTS=0 today: no entries possible; pipeline only.

#### 1. XLV — Health Care Select SPDR (XLV, rank 2)
G1 PASS $185.34 ≤ $286.51 | G2 PASS $2189M | G3 PASS 185.34>179.39>162.20 | G4 PASS R5 +1.1% | G5 PASS rank 2, RS63 +16.7% | G8 PASS stop 7.0% ~172.37, target 211.29, qty 1 = 9.7%
G6 PASS — ETF, n/a
G7 PASS — #2 sector in a confirmed uptrend (RS63 +16.7%); strongest S&P sector on 12-04 (+1.6%) while the market fell. Risk: CMS proposed rule overhang, rotation back to tech.
News feed: 0 signals (48h).
CANDIDATE: XLV ref=185.34 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 2. NUE — Nucor (XLB, rank 8)
G1 PASS $266.56 ≤ $286.51 | G2 PASS $351M | G3 PASS 266.56>255.70>233.29 | G4 PASS R5 +3.0% | G5 PASS rank 8 fails, RS63 +9.8% override | G8 PASS stop 7.0% ~247.90, target 303.88, qty 1 = 14.0%
G6 PASS — next report 2027-01-25 (estimated) ≥ 2026-12-16 [Perplexity: agatewire.com, updated 12-08]
G7 PASS — Capacity expansion (Berkeley galvanizing line, Gallatin/Brandenburg commissioned) with data-center/infrastructure demand; UBS Buy, Wells Fargo PT $308 (12-04). Risk: 12-02 profit-taking after a sharp run-up, cyclical steel pricing.
News feed: 0 signals (48h).
CANDIDATE: NUE ref=266.56 stop_pct=7.0 sector=XLB g6=PASS g7=PASS

#### 3. XLY — Consumer Discretionary SPDR (XLY, rank 5)
G1 PASS $117.33 | G2 PASS $993M | G3 PASS 117.33>115.77>115.46 | G4 PASS R5 -2.5% | G5 PASS rank 5, RS63 +8.8% | G8 PASS stop 7.0% ~109.12, target 133.76, qty 2 = 12.3%
G6 PASS — ETF, n/a
G7 PASS — #5 sector, RS63 +8.8%; record holiday shopping (219.7M, 12-06), Amazon/Tesla catalysts. Risk: SMA50≈SMA200 (thin margin), high yields, narrow breadth.
News feed: 0 signals (48h).
CANDIDATE: XLY ref=117.33 stop_pct=7.0 sector=XLY g6=PASS g7=PASS

### Decision
EVENT_TODAY=none but SAT_SLOTS=0 (3/3 positions): market-open opens no satellites; core HOLD (58.0% vs 62.4%, in band). Watch for risk-off flip on a 3rd close below SMA200. FOMC 12-09, CPI 12-10 block entries.

Health: run 07:25 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-12-09 — Pre-market Research

### Preflight
NOW_ET=2026-12-09 07:07 | EVENT_TODAY=FOMC | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-12-17

### Regime and sectors
REGIME risk-off | SPY 724.36 vs SMA200 735.02 (-1.5%) | 3 consecutive closes below | flip needs 3 consecutive closes on the other side
Top: 1 XLP (+9.67) · 2 XLV (+8.88) · 3 XLC (+6.99) · 4 XLY (+5.18) · 5 XLU (+4.83) · 6 XLRE (+4.08) · 7 XLI · 8 XLB · 9 XLE · 10 XLF · 11 XLK (-5.87)

### Kill switches and core
All 12 switches PASS.
ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 3/2, today 0/2, week 1/3)
REGIME risk-off (SPY 724.36 vs SMA200 735.02; 3 consecutive closes below)
CORE SPYM: 13 sh = $1,101.79 (57.7%) | target 50.0% (risk-off) | band +/-5pp
CORE_ACTION=SELL 2 SPYM limit 85.11 ($170.22) -> bash scripts/alpaca.sh order '{"symbol":"SPYM","qty":"2","side":"sell","type":"limit","limit_price":"85.11","time_in_force":"day","client_order_id":"core-2026-12-09"}'
MAINTENANCE=none
(Nothing executed here; market-open recomputes. Core orders are not blocked on FOMC.)

### Screen
Screened 68 (0 no data) | pass G1 44 | G2 68 | G3 23 | G4 68 | G5 50 | G8 43 | ALL 13
Top 10: PG(XLP) +33.41 · WMT(XLP) +25.40 · PLTR(XLK) +22.01 · XLP +17.54 · KO(XLP) +17.30 · XLV +16.93 · WELL(XLRE) +15.49 · ANET(XLK) +12.77 · NUE(XLB) +11.84 · AMT(XLRE) +11.65

### Yesterday's candidates (2026-12-08 plan)
- XLV: not filled: no slot (3/3)
- NUE: not filled: no slot (3/3)
- XLY: not filled: no slot (3/3)

### Candidates
Skipped: PG, KO, WELL held (G0). WMT: SCREEN_OK but XLP already holds 2 positions (sector cap). AMT: same sector as WELL. ANET/PLTR (XLK, rank 11): not carried, G6 not checked (pipeline filled by others). PLTR passed screen (stop 9.9%).
SAT_SLOTS=0 and FOMC today: no entries possible; pipeline only.

#### 1. XLV — Health Care Select SPDR (rank 2)
G1 PASS $185.10 ≤ $286.43 | G2 PASS $2189M | G3 PASS 185.10>179.67>162.33 | G4 PASS R5 +2.4% | G5 PASS rank 2, RS63 +16.1% | G8 PASS stop 7.0% ~172.14, target 211.01, qty 1 = 9.7%
G6 PASS — ETF, n/a
G7 PASS — #2 sector in a confirmed uptrend (RS63 +16.1%), defensive leadership while tech lags. Risk: policy overhang, rotation back to tech.
News feed: 0 signals (48h).
CANDIDATE: XLV ref=185.10 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 2. NUE — Nucor (XLB, rank 8)
G1 PASS $263.76 ≤ $286.43 | G2 PASS $351M | G3 PASS 263.76>256.08>233.71 | G4 PASS R5 -1.9% | G5 PASS rank 8 fails, RS63 +7.3% override | G8 PASS stop 7.0% ~245.30, target 300.69, qty 1 = 13.8%
G6 PASS — next report 2027-01-25 (estimated, not confirmed) ≥ 2026-12-17 [Perplexity: agatewire.com, signaledge.tech, updated 12-08/09]
G7 PASS — Capacity ramp (new mills/lines), falling capex lifting free cash flow, tariff protection and data-center/infrastructure steel demand; Jefferies Buy, preferred steel name (12-03). Risk: 12-02 profit-taking after a run-up, cyclical steel pricing.
News feed: 0 signals (48h).
CANDIDATE: NUE ref=263.76 stop_pct=7.0 sector=XLB g6=PASS g7=PASS

#### 3. XLY — Consumer Discretionary SPDR (rank 4)
G1 PASS $117.19 | G2 PASS $986M | G3 PASS 117.19>115.94>115.47 | G4 PASS R5 -3.5% | G5 PASS rank 4, RS63 +9.2% | G8 PASS stop 7.0% ~108.99, target 133.60, qty 2 = 12.3%
G6 PASS — ETF, n/a
G7 PASS — #4 sector, RS63 +9.2%; holiday shopping season strength. Risk: SMA50≈SMA200 (thin margin), narrow breadth.
News feed: 0 signals (48h).
CANDIDATE: XLY ref=117.19 stop_pct=7.0 sector=XLY g6=PASS g7=PASS

### Decision
REGIME FLIPPED risk-off (3rd close below SMA200). Core target 50%: CORE_ACTION=SELL 2 SPYM for market-open to execute (not blocked by FOMC). Satellites cap 2 but 3 held — no new entries (SAT_SLOTS=0); no forced exit of existing satellites (stops live). FOMC 12-09 also blocks new satellites. Candidates XLV, NUE, XLY logged for pipeline continuity.

Health: run 07:20 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-12-10 — Pre-market Research

### Preflight
NOW_ET=2026-12-10 07:07 | EVENT_TODAY=CPI | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-12-18

### Regime and sectors
REGIME risk-off | SPY 724.75 vs SMA200 735.21 (-1.4%) | 4 consecutive closes below | flip needs 3 consecutive closes on the other side
Top: 1 XLP (+9.31) · 2 XLV (+8.32) · 3 XLC (+5.82) · 4 XLU (+5.37) · 5 XLRE (+4.88) · 6 XLY (+4.38) · 7 XLB (+3.95) · 8 XLI · 9 XLE · 10 XLF · 11 XLK (-5.46)

### Kill switches and core
All 12 switches PASS.
ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 3/2, today 0/2, week 1/3)
REGIME risk-off (SPY 724.75 vs SMA200 735.21; 4 consecutive closes below)
CORE SPYM: 11 sh = $932.56 (49.0%) | target 50.0% (risk-off) | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | pass G1 44 | G2 68 | G3 22 | G4 66 | G5 48 | G8 43 | ALL 12
Top 10: PG(XLP) +32.13 · WMT(XLP) +25.82 · AMT(XLRE) +16.87 · XLP +16.49 · XLV +15.98 · KO(XLP) +15.64 · WELL(XLRE) +14.33 · NUE(XLB) +13.84 · ANET(XLK) +11.77 · XLY +8.69

### Yesterday's candidates (2026-12-09 plan)
- XLV: not filled: no slot (3/2), FOMC
- NUE: not filled: no slot (3/2), FOMC
- XLY: not filled: no slot (3/2), FOMC

### Candidates
Skipped: PG, KO, WELL held (G0). WMT: XLP already holds 2 (sector cap). ANET (XLK rank 11): not carried, pipeline filled by others.

#### 1. XLV — Health Care Select SPDR (rank 2)
G1 PASS $183.81 ≤ $285.47 | G2 PASS $2196M | G3 PASS 183.81>179.93>162.46 | G4 PASS R5 -0.0% | G5 PASS rank 2, RS63 +15.3% | G8 PASS stop 7.0% ~170.94, target 209.54, qty 1 = 9.7%
G6 PASS — ETF, n/a
G7 PASS — #2 sector in a confirmed uptrend (RS63 +15.3%), defensive leadership while tech lags. Risk: rotation back to tech.
News feed: 0 signals (48h).
CANDIDATE: XLV ref=183.81 stop_pct=7.0 sector=XLV g6=PASS g7=PASS

#### 2. NUE — Nucor (XLB, rank 7)
G1 PASS $266.22 ≤ $285.47 | G2 PASS $352M | G3 PASS 266.22>256.68>234.17 | G4 PASS R5 +2.9% | G5 PASS rank 7, RS63 +8.6% | G8 PASS stop 7.0% ~247.58, target 303.49, qty 1 = 14.0%
G6 PASS — next report 2027-02-01 (estimated, not confirmed) ≥ 2026-12-18 [Perplexity: wsj.com, barrons.com]
G7 PASS — Capacity ramp (West Virginia sheet mill, Berkeley galvanizing line since Oct) shifting capex to cash generation; tariffs and data-center/infrastructure steel demand; Jefferies top steel pick (12-03). Risk: cyclical steel pricing, tariff reversal.
News feed: 0 signals (48h).
CANDIDATE: NUE ref=266.22 stop_pct=7.0 sector=XLB g6=PASS g7=PASS

#### 3. AMT — American Tower (XLRE, rank 5)
G1 PASS $190.65 ≤ $285.47 | G2 PASS $432M | G3 PASS 190.65>182.54>178.21 | G4 PASS R5 +4.2% | G5 PASS rank 5, RS63 +14.6% | G8 PASS stop 7.0% ~177.30, target 217.34, qty 1 = 10.0%
G6 PASS — next report 2027-02-25 (estimated) ≥ 2026-12-18 [Perplexity: wsj.com, marketscreener.com]
G7 PASS — Tower/CoreSite data-center demand; Barclays Overweight, PT $223 (12-07); steady $1.79 distribution; XLRE rank 5 with RS63 +14.6%. Risk: rate sensitivity, same sector as WELL (slot 2 of 2 in XLRE).
News feed: 0 signals (48h).
CANDIDATE: AMT ref=190.65 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

#### 4. XLY — Consumer Discretionary SPDR (rank 6)
G1 PASS $116.71 | G2 PASS $985M | G3 PASS 116.71>116.09>115.47 | G4 PASS R5 -3.8% | G5 PASS rank 6, RS63 +8.6% | G8 PASS stop 7.0% ~108.54, target 133.05, qty 2 = 12.3%
G6 PASS — ETF, n/a
G7 PASS — #6 sector, RS63 +8.6%, holiday-season consumer strength. Risk: SMA50≈SMA200 (thin margin), pullback R21 -3.6%.
News feed: 0 signals (48h).
CANDIDATE: XLY ref=116.71 stop_pct=7.0 sector=XLY g6=PASS g7=PASS

### Decision
HOLD justified: CPI today blocks new satellite entries (G10) and SAT_SLOTS=0 (3 held vs cap 2 in risk-off). Core HOLD (49.0% vs target 50%, in band). Candidates XLV, NUE, AMT, XLY logged for pipeline continuity; no orders in this routine.

Health: run 07:15 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-12-16 — Pre-market Research

### Preflight
NOW_ET=2026-12-16 07:09 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-12-24

### Regime and sectors
REGIME risk-off | SPY 688.57 vs SMA200 735.40 (-6.4%) | 8 consecutive closes below | flip needs 3 consecutive closes on the other side
Top: 1 XLP (+9.04) · 2 XLRE (+8.55) · 3 XLV (+7.69) · 4 XLY (+7.65) · 5 XLU (+6.95) · 6 XLC (+6.18) · 7 XLI (+3.04) · 8 XLB · 9 XLF · 10 XLE · 11 XLK (-5.34)

### Kill switches and core
All 12 switches PASS.
ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 2/2, today 0/2, week 0/3)
REGIME risk-off (SPY 688.57 vs SMA200 735.40; 8 consecutive closes below)
CORE SPYM: 11 sh = $892.54 (48.2%) | target 50.0% (risk-off) | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | pass G1 price 44 | G2 liquidity 68 | G3 trend 10 | G4 not-chasing 68 | G5 sector 48 | G8 size 43 | ALL 6
Table (only 6 passers): PG(XLP) +30.53 · CMG(XLY) +25.78 · WELL(XLRE) +21.66 · AMT(XLRE) +21.60 · RTX(XLI) +14.75 · ANET(XLK) +7.75

### Yesterday's candidates
- 2026-12-15: no plan existed (pre-market and market-open never committed). Nothing to grade. KO stopped out midday (~-1.2%).

### Candidates
Skipped: PG, WELL held (G0). ANET: XLK rank 11 (G5 passes only via RS63 +5.1%, weakest score; not needed, 3 candidates in 3 sectors).

#### 1. CMG — Chipotle (XLY, rank 4)
G1 PASS $37.10 ≤ $277.97 | G2 PASS $588M | G3 PASS 37.10>34.20>33.78 | G4 PASS R5 -2.8% | G5 PASS rank 4, RS63 +18.8% | G8 PASS stop 7.5% ~34.31, target 42.68, qty 7 = 14.0%
G6 PASS — next report 2027-02-02 (confirmed, announced 2026-12-10) ≥ 2026-12-24 [newsroom.chipotle.com]
G7 PASS — Traffic recovery: JPM PT $42 and Q4 comp forecast raised to 3% (12-09), Mizuho/Jefferies PT raises (12-10), +$1.3B buyback (12-14). Driver: 2027 traffic/menu momentum. Risk: valuation after a +6% jump, SMA50≈SMA200 margin thin.
News feed: 0 signals (48h).
CANDIDATE: CMG ref=37.10 stop_pct=7.5 sector=XLY g6=PASS g7=PASS

#### 2. AMT — American Tower (XLRE, rank 2)
G1 PASS $191.53 | G2 PASS $482M | G3 PASS 191.53>184.72>178.26 | G4 PASS R5 +2.6% | G5 PASS rank 2, RS63 +17.3% | G8 PASS stop 7.0% ~178.12, target 218.34, qty 1 = 10.3%
G6 PASS — next report 2027-02-23 (estimated) ≥ 2026-12-24 [wsj.com, marketscreener.com]
G7 PASS — CEO: 2026 is the trough, DISH churn fades in 2027; CoreSite data-center demand; Jefferies PT $217, MS PT $225 (12-11). Risk: rates/debt; WELL already holds one XLRE slot (slot 2 of 2).
News feed: 0 signals (48h).
CANDIDATE: AMT ref=191.53 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS

#### 3. RTX — RTX Corp (XLI, rank 7)
G1 PASS $199.65 | G2 PASS $822M | G3 PASS 199.65>196.07>195.24 | G4 PASS R5 -1.9% | G5 PASS rank 7, RS63 +10.1% | G8 PASS stop 7.0% ~185.67, target 227.60, qty 1 = 10.8%
G6 PASS — next report 2027-01-26 (estimated) ≥ 2026-12-24 [wsj.com]
G7 PASS — Defense backlog: F135 $637.6M mod and $2.5B sustainment (12-09), €2.4B Patriot sale (12-10), $2.42B MAPS deal (12-15), 2027 top pick at $235 PT. Risk: sector rank 7 is the cutoff; SMA50≈SMA200.
News feed: 0 signals (48h).
CANDIDATE: RTX ref=199.65 stop_pct=7.0 sector=XLI g6=PASS g7=PASS

### Decision
HOLD justified: SAT_SLOTS=0 (2/2 positions in risk-off), no event block today. Core HOLD (48.2% vs 50% target, in band). If a slot frees (PG/WELL stop), market-open may use CMG/AMT/RTX in this order. No orders in this routine.

Health: run 07:20 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-12-17 — Pre-market Research

### Preflight
NOW_ET=2026-12-17 07:09 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2026-12-28

### Regime and sectors
REGIME risk-off | SPY 696.15 vs SMA200 735.48 (-5.3%) | 9 consecutive closes below | flip needs 3 consecutive closes on the other side
Top: 1 XLRE (+7.72) · 2 XLP (+7.21) · 3 XLC (+6.66) · 4 XLV (+6.48) · 5 XLY (+6.15) · 6 XLU (+5.19) · 7 XLI (+3.01) · 8 XLB · 9 XLF · 10 XLE · 11 XLK (-3.56)

### Kill switches and core
All 12 switches PASS.
ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 2/2, today 0/2, week 0/3)
REGIME risk-off (SPY 696.15 vs SMA200 735.48; 9 consecutive closes below)
CORE SPYM: 11 sh = $909.04 (48.6%) | target 50.0% (risk-off) | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | pass G1 price 45 | G2 liquidity 68 | G3 trend 10 | G4 not-chasing 67 | G5 sector 48 | G8 size 44 | ALL 6
Table (only 6 passers): PG(XLP) +28.70 · PLTR(XLK) +22.52 · WELL(XLRE) +22.41 · ANET(XLK) +18.54 · CMG(XLY) +16.82 · RTX(XLI) +13.70

### Yesterday's candidates
- CMG: not filled: G9 no slots (2/2)
- AMT: not filled: G9 no slots (2/2); today dropped: G4 FAIL (close 195.61 vs SMA20+2xATR 193.87)
- RTX: not filled: G9 no slots (2/2)

### Candidates
Skipped: PG, WELL held (G0). AMT: G4 FAIL. ANET: same sector as PLTR (XLK), lower rank, not needed (3 candidates in 3 sectors).

#### 1. CMG — Chipotle (XLY, rank 5)
G1 PASS $35.46 ≤ $280.48 | G2 PASS $594M | G3 PASS 35.46>34.30>33.78 | G4 PASS R5 -13.1% | G5 PASS rank 5, RS63 +14.5% | G8 PASS stop 8.1% ~32.59, target 41.20, qty 7 = 13.3%
G6 PASS — next report 2027-02-02 (confirmed, announced 2026-12-10) ≥ 2026-12-28 [morningstar/pr-newswire]
G7 PASS — Traffic recovery: JPM PT $36→$42, Mizuho $35→$43, Jefferies $32→$38 (12-10), UBS 2027 growth initiatives (12-11), +$1.3B buyback (12-11). Driver: 2027 traffic/menu momentum. Risk: R5 -13.1% pullback after the analyst-driven jump; SMA50 close to SMA200.
News feed: 0 signals (48h).
CANDIDATE: CMG ref=35.46 stop_pct=8.1 sector=XLY g6=PASS g7=PASS

#### 2. RTX — RTX Corp (XLI, rank 7)
G1 PASS $196.61 | G2 PASS $814M | G3 PASS 196.61>196.33>195.19 | G4 PASS R5 -4.4% | G5 PASS rank 7, RS63 +10.3% | G8 PASS stop 7.0% ~182.85, target 224.14, qty 1 = 10.5%
G6 PASS — next report 2027-01-26 (estimated, not confirmed) ≥ 2026-12-28 [wsj.com, morfit.com]
G7 PASS — Defense backlog: €2.42B Patriot GEM-T award (NSPA), Netherlands picks Collins MAPS Gen II (12-10..15), LTAMDS radar capacity expansion (12-10), RBC 2027 top pick $235 PT. Risk: sector rank 7 is the cutoff; SMA50≈SMA200 margin thin.
News feed: 0 signals (48h).
CANDIDATE: RTX ref=196.61 stop_pct=7.0 sector=XLI g6=PASS g7=PASS

#### 3. PLTR — Palantir (XLK, rank 11)
G1 PASS $182.96 | G2 PASS $3410M | G3 PASS 182.96>180.43>157.39 | G4 PASS R5 -2.9% | G5 PASS rank 11 but RS63 +12.5% (override >5%) | G8 PASS stop 8.6% ~167.27, target 214.34, qty 1 = 9.8%
G6 PASS — next report 2027-02-01 (estimated, not confirmed) ≥ 2026-12-28 [tickerprofile.com, aladdinreport.com]
G7 PASS — Driver: commercial AIP expansion (Thinking Machines Lab partnership 12-10) plus defense/government demand (Ukraine Mission Defense Partners funding talks, unconfirmed). Risk: valuation, higher-rate pressure, Mizuho PT cut $245→$230 (12-16); weakest sector (XLK rank 11).
News feed: 0 signals (48h).
CANDIDATE: PLTR ref=182.96 stop_pct=8.6 sector=XLK g6=PASS g7=PASS

### Decision
HOLD justified: SAT_SLOTS=0 (2/2 positions in risk-off), no event block today (EVENT_TODAY=none). Core HOLD (48.6% vs 50% target, in band). If a slot frees (PG/WELL stop), market-open may use CMG, RTX, PLTR in that order. No orders in this routine.

Health: run 07:25 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-12-23 — Pre-market Research

### Preflight
NOW_ET=2026-12-23 07:09 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2027-01-04

### Regime and sectors
REGIME risk-off | SPY 728.70 vs SMA200 736.43 (-1.0%) | 13 consecutive closes below | flip needs 3 consecutive closes on the other side
Top: 1 XLC (+9.46) · 2 XLY (+5.58) · 3 XLRE (+4.69) · 4 XLU (+4.40) · 5 XLV (+2.98) · 6 XLI (+1.87) · 7 XLP (+1.70) · 8 XLF · 9 XLE · 10 XLB · 11 XLK (-2.83)

### Kill switches and core
All 12 switches PASS.
ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 2/2, today 0/2, week 0/3)
REGIME risk-off (SPY 728.70 vs SMA200 736.43; 13 consecutive closes below)
CORE SPYM: 11 sh = $944.55 (49.3%) | target 50.0% (risk-off) | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | pass G1 price 44 | G2 liquidity 68 | G3 trend 15 | G4 not-chasing 59 | G5 sector 53 | G8 size 42 | ALL 6
Table: PG(XLP) +21.64 · WELL(XLRE) +18.60 · NUE(XLB) +17.58 · CMG(XLY) +16.58 · RTX(XLI) +14.28 · XLY(XLY) +11.49
Near misses (one gate): ANET G4; PLTR G4; NFLX G3; TMUS G3; AMZN G4; TJX G3; JNJ G3; UNP G3; CVX G3; COP G3; WMT G3; KO G3

### Yesterday's candidates
- None: the 2026-12-22 pre-market and market-open never committed (MISSING_COMMITS in the 12-22 EOD), so there were no CANDIDATE lines. Latest earlier candidates CMG/RTX/PLTR (12-17): not filled: G9 no slots (2/2). PLTR dropped today: G4.

### Candidates
Skipped: PG, WELL held (G0). XLY ETF: same sector as CMG, not needed. PLTR, ANET, AMZN: G4 FAIL.

#### 1. CMG — Chipotle (XLY, rank 2)
G1 PASS $36.81 ≤ $287.21 | G2 PASS $642M | G3 PASS 36.81>34.65>33.77 | G4 PASS R5 -0.8% | G5 PASS rank 2, RS63 +17.6% | G8 PASS stop 8.5% ~33.68, target 43.06, qty 7 = 13.5%
G6 PASS — next report 2027-02-02 (confirmed) ≥ 2027-01-04 [analystradar.com, morfit.com]
G7 PASS — Driver: buyback +$1.3B (12-16), nationwide AI "Cook to Needs" rollout, leader of the #2 sector (RS63 +17.6%). Risk: nonstick-grill/PFAS controversy, $83M Foster Food Group claim, possible Starbucks-transaction uncertainty.
News feed: 0 signals (48h).
CANDIDATE: CMG ref=36.81 stop_pct=8.5 sector=XLY g6=PASS g7=PASS

#### 2. RTX — RTX Corp (XLI, rank 6)
G1 PASS $206.84 | G2 PASS $826M | G3 PASS 206.84>197.80>195.09 | G4 PASS R5 +3.6% | G5 PASS rank 6, RS63 +12.7% | G8 PASS stop 7.0% ~192.36, target 235.80, qty 1 = 10.8%
G6 PASS — next report 2027-01-26 (estimated, not confirmed) ≥ 2027-01-04 [tickerprofile.com]
G7 PASS — Driver: defense backlog — $1.9B Germany Patriot fire-unit contract (12-17), Tomahawk production ramp under $22.9B contract (12-18), $134M Patriot radar support (12-18). Risk: rank-6 sector, SMA50 within ~1.4% of SMA200 margin.
News feed: 0 signals (48h).
CANDIDATE: RTX ref=206.84 stop_pct=7.0 sector=XLI g6=PASS g7=PASS

#### 3. NUE — Nucor (XLB, rank 10)
G1 PASS $269.43 | G2 PASS $407M | G3 PASS 269.43>258.32>237.75 | G4 PASS R5 +11.8% | G5 PASS rank 10 but RS63 +14.2% (override >5%) | G8 PASS stop 7.0% ~250.57, target 307.15, qty 1 = 14.1%
G6 PASS — next report 2027-01-27 (confirmed, company-announced 12-17) ≥ 2027-01-04 [investors.nucor.com]
G7 PASS — Driver: Q4 EPS guide $6.70–6.80 above $6.65 consensus (12-17), 2027 nonresidential demand (data centers, energy, infrastructure), dividend raised to $0.58. Risk: R5 +11.8% near chase limit; weak sector rank 10; CEO transition 2027-05-01.
News feed: 0 signals (48h).
CANDIDATE: NUE ref=269.43 stop_pct=7.0 sector=XLB g6=PASS g7=PASS

### Decision
HOLD justified: SAT_SLOTS=0 (2/2 positions in risk-off), EVENT_TODAY=none. Core HOLD (49.3% vs 50% target, in band). If a slot frees (PG/WELL stop), market-open may use CMG, RTX, NUE in that order. No orders in this routine.

Health: run 07:20 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-12-24 — Pre-market Research

### Preflight
NOW_ET=2026-12-24 07:09 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | PREFLIGHT_EXIT=0 | EARNINGS_OK_FROM=2027-01-05 | EARLY_CLOSE=yes (13:00 ET)

### Regime and sectors
REGIME risk-off | SPY 734.44 vs SMA200 736.72 (-0.3%) | 14 consecutive closes below | flip needs 3 consecutive closes on the other side
Top: 1 XLC (+8.73) · 2 XLRE (+6.91) · 3 XLU (+6.40) · 4 XLY (+5.57) · 5 XLV (+4.30) · 6 XLP (+4.26) · 7 XLI (+3.09) · 8 XLF · 9 XLE · 10 XLB · 11 XLK (-4.51)

### Kill switches and core
All 12 switches PASS.
ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 2/2, today 0/2, week 0/3)
REGIME risk-off (SPY 734.44 vs SMA200 736.72; 14 consecutive closes below)
CORE SPYM: 11 sh = $953.04 (49.4%) | target 50.0% (risk-off) | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | pass G1 price 45 | G2 liquidity 68 | G3 trend 18 | G4 not-chasing 57 | G5 sector 53 | G8 size 43 | ALL 6
Top: PG(XLP) +25.27 · CMG(XLY) +20.23 · NUE(XLB) +19.19 · RTX(XLI) +18.20 · SO(XLU) +16.31 · XLY(XLY) +11.37
Near misses (one gate): ANET G4; PLTR G4; GOOGL G3; TMUS G3; AMZN G4; TJX G3; JNJ G3; UNP G3; CVX G3; COP G3; WMT G3; KO G3

### Yesterday's candidates
- CMG, RTX, NUE (12-23 market-open): not filled: G9 no slots (2/2). Re-screened today, all still pass.

### Candidates
Skipped: PG (held, G0). XLY ETF: same sector as CMG (XLY ETF would be a second XLY name; not needed). PLTR, ANET, AMZN: G4 FAIL. GOOGL, TMUS, TJX, JNJ, UNP, CVX, COP, WMT, KO: G3 FAIL.

#### 1. CMG — Chipotle (XLY, rank 4)
G1 PASS $37.04 ≤ $289.46 | G2 PASS $634M | G3 PASS 37.04>34.78>33.78 | G4 PASS R5 +4.5% | G5 PASS rank 4, RS63 +20.0% | G8 PASS stop 8.2% ~34.01, target 43.10, qty 7 = 13.4%
G6 PASS — next report 2027-02-02 (confirmed) ≥ 2027-01-05 [analystradar.com]
G7 PASS — Driver: leader of a top-4 sector (RS63 +20.0%), expanded buyback, nationwide "Cook to Needs" AI rollout (12-18). Risk: PTFE grill/PFAS backlash (12-17..12-23), analyst target cuts (RBC 12-18).
News feed: 0 signals (48h).
CANDIDATE: CMG ref=37.04 stop_pct=8.2 sector=XLY g6=PASS g7=PASS

#### 2. RTX — RTX Corp (XLI, rank 7)
G1 PASS $209.39 | G2 PASS $809M | G3 PASS 209.39>198.33>195.10 | G4 PASS R5 +6.5% | G5 PASS rank 7, RS63 +15.3% | G8 PASS stop 7.0% ~194.73, target 238.70, qty 1 = 10.9%
G6 PASS — next report 2027-01-26 (estimated, not confirmed) ≥ 2027-01-05 [tickerprofile.com]
G7 PASS — Driver: defense backlog — $1.9B Germany Patriot contract (12-17), Tomahawk ramp under $22.9B contract (12-18), $692M Army modification (12-22). Risk: sector rank 7 is the cutoff; DZ Bank target trim (12-23).
News feed: 0 signals (48h).
CANDIDATE: RTX ref=209.39 stop_pct=7.0 sector=XLI g6=PASS g7=PASS

#### 3. SO — Southern Co (XLU, rank 3)
G1 PASS $93.43 | G2 PASS $581M | G3 PASS 93.43>93.11>92.68 | G4 PASS R5 +3.0% | G5 PASS rank 3, RS63 +17.0% | G8 PASS stop 7.0% ~86.89, target 106.51, qty 3 = 14.5%
G6 PASS — next report 2027-02-18 (estimated, not confirmed) ≥ 2027-01-05 [tipranks.com]
G7 PASS — Driver: leader of the #3 sector; data-center load growth (21 GW signed large-load contracts, +59% data-center usage). Risk: G3 margin thin (SMA50 93.11 vs SMA200 92.68); Mizuho/Morgan Stanley target cuts (12-18); FERC transmission complaint.
News feed: 0 signals (48h).
CANDIDATE: SO ref=93.43 stop_pct=7.0 sector=XLU g6=PASS g7=PASS

#### 4. NUE — Nucor (XLB, rank 10)
G1 PASS $274.08 | G2 PASS $403M | G3 PASS 274.08>258.73>238.27 | G4 PASS R5 +12.5% (max 15%) | G5 PASS rank 10, RS63 +14.8% (override) | G8 PASS stop 7.0% ~254.89, target 312.45, qty 1 = 14.2%
G6 PASS — next report 2027-01-27 (confirmed, company-announced 12-17) ≥ 2027-01-05 [morningstar.com PR]
G7 PASS — Driver: Q4 EPS guide $6.70–6.80 above prior quarter $5.80 (12-17), higher steel-mill earnings; Goldman/Wells target raises. Risk: R5 +12.5% near chase limit; insider sale ~$2M (12-22).
News feed: 0 signals (48h).
CANDIDATE: NUE ref=274.08 stop_pct=7.0 sector=XLB g6=PASS g7=PASS

### Decision
HOLD justified: SAT_SLOTS=0 (2/2 positions in risk-off), EVENT_TODAY=none. Core HOLD (49.4% vs 50% target, in band). If a slot frees (PG/WELL stop), market-open may use CMG, NUE, RTX, SO in that order. Early close 13:00 ET (not a block). No orders in this routine.

Health: run 07:22 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

### 2026-12-25 — pre-market: SKIPPED (market closed)
Health: run 07:09 ET | preflight=30 | mode=PAPER | ks=n/a | notify=n/a | perplexity=n/a

## 2026-12-28 — Pre-market Research

### Preflight
NOW_ET=2026-12-28 07:09 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none

### Regime and sectors
REGIME risk-off | SPY 740.23 vs SMA200 737.04 (+0.4%) | 1 consecutive closes above | flip needs 3 consecutive closes on the other side
Top sectors (bars through 2026-12-24): 1 XLC +9.27 | 2 XLRE +6.84 | 3 XLU +6.15 | 4 XLY +4.89 | 5 XLP +3.20 | 6 XLV | 7 XLI | 11 XLK -3.46

### Kill switches and core
All 13 switches PASS (ks=0 failing).
ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 2/2, today 0/2, week 0/3)
REGIME risk-off (SPY 740.23 vs SMA200 737.04; 1 consecutive closes above)
CORE SPYM: 11 sh = $951.83 (49.3%) | target 50.0% (risk-off) | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | pass G1 price 43 | G2 liquidity 68 | G3 trend 18 | G4 not-chasing 52 | G5 sector 53 | G8 size 41 | ALL 7
| # | Ticker | Sector (rank) | Close | R5 | R21 | R63 | RS63 | vs 52wH | Stop | Qty | Score |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | PG | XLP (5) | 176.49 | +2.7% | +2.3% | +20.7% | +24.7% | -1.0% | 7.0% | 1 | +24.40 |
| 2 | CMG | XLY (4) | 37.17 | +7.5% | +0.3% | +18.6% | +22.7% | -10.3% | 8.0% | 7 | +21.34 |
| 3 | NUE | XLB (10) | 275.76 | +8.7% | +11.2% | +11.5% | +15.6% | -4.2% | 7.0% | 1 | +19.67 |
| 4 | RTX | XLI (7) | 211.38 | +7.5% | +8.2% | +11.6% | +15.6% | -6.8% | 7.0% | 1 | +18.26 |
| 5 | SO | XLU (3) | 94.38 | +2.9% | +0.3% | +13.9% | +17.9% | -5.2% | 7.0% | 3 | +16.56 |
| 6 | WMT | XLP (5) | 124.71 | +3.8% | -5.7% | +15.5% | +19.5% | -7.7% | 7.0% | 2 | +15.16 |
| 7 | XLY | XLY (4) | 119.01 | +3.2% | +1.1% | +7.6% | +11.7% | -4.8% | 7.0% | 2 | +10.73 |
Near misses (one gate): ANET G4; PLTR G4; TMUS G3; AMZN G4; TJX G3; JNJ G3; CVX G3; COP G3; KO G3; PM G3; NEE G3; AMT G4

### Yesterday's candidates
- None (12-25 holiday, no candidates; last session record SKIPPED).

### Candidates (≥2, from ≥2 sectors)
Note: SAT_SLOTS=0 (2/2 positions held: PG XLP, WELL; risk-off cap 2) — market-open cannot buy today unless a slot frees. PG is already held (G0), skipped as candidate.
G1–G5, G8 PASS for CMG, NUE, RTX, SO, WMT (screen.py candidate tables, SCREEN_OK lines below). G6/G7 checked for CMG and SO (two sectors); NUE/RTX/WMT not checked further (pipeline minimum met).

#### 1. CMG — Chipotle Mexican Grill (XLY, rank 4)
SCREEN_OK: CMG ref=37.17 stop_pct=8.0 sector=XLY (qty 7 = $260.19, 13.5%; target 43.09)
| G6 | PASS | next earnings 2027-02-02 (confirmed) vs EARNINGS_OK_FROM 2027-01-06 — source [2] analystradar.com |
| G7 | PASS | Driver: 63-day RS +22.7% in a top-4 sector, 2.1% Q3 comps after three positive traffic quarters, $1.3B added buyback authorization (12-11), AI "Cook to Needs" rollout. Risk: grill/PFAS controversy (12-21) and removal of nonstick plates at ~2,000 stores — cost/operational noise. |
Newsfeed 48h: 0 signals.

#### 2. SO — Southern Company (XLU, rank 3)
SCREEN_OK: SO ref=94.38 stop_pct=7.0 sector=XLU (qty 3 = $283.14, 14.7%; target 107.59)
| G6 | PASS | next earnings 2027-02-18 (estimated, not confirmed) vs EARNINGS_OK_FROM 2027-01-06; last report <45d ago not needed — source [1] tipranks |
| G7 | PASS | Driver: leader of a top-3 sector (RS63 +17.9%) with Southeast data-center load growth and large capex plan; 25 straight dividend increases. Risk: ~half of 21 GW Georgia data-center contracts still unapproved (12-22), PSC approval risk. |
Newsfeed 48h: 0 signals.

CANDIDATE: CMG ref=37.17 stop_pct=8.0 sector=XLY g6=PASS g7=PASS
CANDIDATE: SO ref=94.38 stop_pct=7.0 sector=XLU g6=PASS g7=PASS

### Decision
Core HOLD (SPYM 49.3% vs 50% target, in band). No satellite slot free (2/2 in risk-off) — candidates CMG, SO are on file but market-open cannot enter unless a slot opens. EVENT_TODAY=none (no timing block).

Health: run 07:20 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-12-29 — Pre-market Research

### Preflight
NOW_ET=2026-12-29 07:09 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | EARNINGS_OK_FROM=2027-01-07

### Regime and sectors
REGIME risk-off | SPY 738.58 vs SMA200 737.40 (+0.2%) | 2 consecutive closes above | flip needs 3 consecutive closes on the other side (a third close above on 12-29 would flip to risk-on)
Top sectors (bars through 2026-12-28): 1 XLC +8.37 | 2 XLRE +6.37 | 3 XLU +5.84 | 4 XLY +5.04 | 5 XLP +2.87 | 6 XLI | 7 XLV | 11 XLK -3.04

### Kill switches and core
All 13 switches PASS (ks=0 failing).
ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 2/2, today 0/2, week 0/3)
REGIME risk-off (SPY 738.58 vs SMA200 737.40; 2 consecutive closes above)
CORE SPYM: 11 sh = $954.58 (49.4%) | target 50.0% (risk-off) | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | pass G1 price 43 | G2 liquidity 68 | G3 trend 20 | G4 not-chasing 54 | G5 sector 53 | G8 size 41 | ALL 6
| # | Ticker | Sector (rank) | Close | R5 | R21 | R63 | RS63 | vs 52wH | Stop | Qty | Score |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | PG | XLP (5) | 175.35 | +0.6% | +1.2% | +17.7% | +21.2% | -1.6% | 7.0% | 1 | +20.28 |
| 2 | RTX | XLI (6) | 210.25 | +4.2% | +7.2% | +12.0% | +15.6% | -7.3% | 7.0% | 1 | +17.63 |
| 3 | CMG | XLY (4) | 36.84 | +3.1% | -1.5% | +15.7% | +19.2% | -11.1% | 7.8% | 7 | +16.92 |
| 4 | SO | XLU (3) | 94.43 | +2.9% | -0.6% | +14.7% | +18.2% | -5.2% | 7.0% | 3 | +16.37 |
| 5 | XLRE | XLRE (2) | 45.18 | +2.0% | +3.0% | +9.3% | +12.8% | -2.7% | 7.0% | 6 | +12.77 |
| 6 | XLY | XLY (4) | 118.51 | +0.7% | +0.9% | +8.7% | +12.3% | -5.2% | 7.0% | 2 | +11.16 |
Near misses (one gate): ANET G4; PLTR G4; NFLX G3; TMUS G3; AMZN G4; TJX G3; JNJ G3; CVX G3; COP G3; WMT G3; KO G3; PM G3

### Yesterday's candidates
- CMG: not filled: SAT_SLOTS=0 (G9: positions 2/2, sats 36.4% > 35%).
- SO: not filled: SAT_SLOTS=0 (G9: positions 2/2, sats 37.6% > 35%).

### Candidates
Note: SAT_SLOTS=0 (2/2: PG, WELL; risk-off cap 2) — market-open cannot buy unless a slot frees. PG held (G0). Screen passers: RTX, CMG, SO, XLRE all G1–G5, G8 PASS (screen.py candidate); XLY not shortlisted (same sector as CMG).

#### RTX — RTX Corp (XLI, rank 6)
SCREEN_OK: RTX ref=210.25 stop_pct=7.0 sector=XLI (qty 1 = $210.25, 10.9%; target 239.69)
| G6 | PASS | next earnings 2027-01-26 (estimated, not confirmed) vs EARNINGS_OK_FROM 2027-01-07 — source [1] merlintrader.com |
| G7 | PASS | Driver: RS63 +15.6% in XLI, record backlog (~$268B per coverage), missile/Tomahawk production contracts (12-22/12-24). Risk: JPM cut 2027 EPS 4.3% (12-22) on GTF engine-maintenance execution. |
Newsfeed 48h: 0 signals.

#### CMG — Chipotle (XLY, rank 4)
SCREEN_OK: CMG ref=36.84 stop_pct=7.8 sector=XLY (qty 7 = $257.88, 13.3%; target 42.62)
| G6 | PASS | next earnings 2027-02-02 (confirmed, checked 12-28) vs 2027-01-07 — analystradar.com |
| G7 | PASS | Driver: RS63 +19.2% in top-4 sector, positive traffic trend, $1.3B buyback authorization (12-11). Risk: PFAS/grill controversy (12-21). |
Newsfeed 48h: 0 signals.

#### SO — Southern Company (XLU, rank 3)
SCREEN_OK: SO ref=94.43 stop_pct=7.0 sector=XLU (qty 3 = $283.29, 14.7%; target 107.65)
| G6 | PASS | next earnings 2027-02-18 (estimated, checked 12-28) vs 2027-01-07 — tipranks |
| G7 | PASS | Driver: leader of top-3 sector (RS63 +18.2%), data-center load growth and capex plan, 25 straight dividend raises. Risk: ~half of Georgia data-center contracts unapproved (PSC). |
Newsfeed 48h: 0 signals.

XLRE (XLRE, rank 2): screen passes; G6/G7 not checked (pipeline minimum met with 3 candidates / 3 sectors).

CANDIDATE: RTX ref=210.25 stop_pct=7.0 sector=XLI g6=PASS g7=PASS
CANDIDATE: CMG ref=36.84 stop_pct=7.8 sector=XLY g6=PASS g7=PASS
CANDIDATE: SO ref=94.43 stop_pct=7.0 sector=XLU g6=PASS g7=PASS

### Decision
Core HOLD (49.4% vs 50% target). No free satellite slot (2/2) — candidates on file for if a slot opens. Regime flip to risk-on possible today if SPY closes above SMA200 (3rd close) → cap rises to 3. EVENT_TODAY=none (no timing block).

Health: run 07:15 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-12-30 — Pre-market Research

### Preflight
NOW_ET=2026-12-30 07:09 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | EARNINGS_OK_FROM=2027-01-08

### Regime and sectors
REGIME risk-off | SPY 736.27 vs SMA200 737.77 (-0.2%) | 1 consecutive closes below | flip needs 3 consecutive closes on the other side
Top sectors (bars through 2026-12-29): 1 XLC +7.30 | 2 XLRE +6.38 | 3 XLU +6.01 | 4 XLY +4.88 | 5 XLP +3.94 | 6 XLV | 7 XLE | 8 XLI | 11 XLK -4.05

### Kill switches and core
All 13 switches PASS (ks=0 failing).
ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 2/2, today 0/2, week 0/3)
REGIME risk-off (SPY 736.27 vs SMA200 737.77; 1 consecutive closes below)
CORE SPYM: 11 sh = $954.03 (49.5%) | target 50.0% (risk-off) | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | pass G1 price 44 | G2 liquidity 68 | G3 trend 22 | G4 not-chasing 60 | G5 sector 53 | G8 size 42 | ALL 9
| # | Ticker | Sector (rank) | Close | R5 | R21 | R63 | RS63 | vs 52wH | Stop | Qty | Score |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | PG | XLP (5) | 175.31 | +1.3% | +1.4% | +18.2% | +21.9% | -1.6% | 7.0% | 1 | +22.01 |
| 2 | CMG | XLY (4) | 37.26 | +3.3% | -0.2% | +16.9% | +20.5% | -10.0% | 7.8% | 7 | +19.90 |
| 3 | WELL | XLRE (2) | 263.08 | +2.9% | +5.4% | +13.0% | +16.6% | -1.7% | 7.0% | 1 | +18.75 |
| 4 | RTX | XLI (8) | 208.96 | +1.7% | +5.3% | +11.8% | +15.4% | -7.9% | 7.0% | 1 | +17.53 |
| 5 | COP | XLE (7) | 139.56 | +5.4% | +2.0% | +11.3% | +14.9% | -9.5% | 7.0% | 2 | +15.37 |
| 6 | SO | XLU (3) | 94.09 | +2.1% | -1.0% | +12.8% | +16.4% | -5.5% | 7.0% | 3 | +15.36 |
| 7 | XLRE | XLRE (2) | 44.87 | +2.1% | +1.7% | +8.5% | +12.2% | -3.4% | 7.0% | 6 | +12.47 |
| 8 | XLY | XLY (4) | 118.42 | +0.7% | -1.3% | +8.5% | +12.1% | -5.3% | 7.0% | 2 | +10.96 |
| 9 | CVX | XLE (7) | 215.13 | +5.3% | +1.3% | +5.3% | +8.9% | -9.0% | 7.0% | 1 | +9.00 |
Near misses (one gate): ANET G4; PLTR G4; GOOGL G3; NFLX G3; TMUS G3; AMZN G4; TJX G3; JNJ G3; XOM G3; SLB G3; WMT G3; KO G3

### Yesterday's candidates
- RTX: not filled: SAT_SLOTS=0 (G9: positions 2/2).
- CMG: not filled: SAT_SLOTS=0 (G9: positions 2/2, sats > 35%).
- SO: not filled: SAT_SLOTS=0 (G9: positions 2/2, sats > 35%).

### Candidates
Note: SAT_SLOTS=0 (2/2: PG, WELL; risk-off cap 2). PG and WELL held (G0). Regime flipped no closer: SPY closed below SMA200 on 12-29 (1 close below), so the risk-on flip counter reset. Market-open cannot buy unless a slot frees. screen.py candidate run for CMG, SO, RTX, COP: all G1–G5, G8 PASS. COP not taken to G6/G7 (XLE; pipeline minimum met with 3 candidates in 3 sectors).

#### CMG — Chipotle (XLY, rank 4)
SCREEN_OK: CMG ref=37.26 stop_pct=7.8 sector=XLY (qty 7 = $260.82, 13.5%; target 43.04)
| G6 | PASS | next earnings 2027-02-02, confirmed (company-announced 2026-12-10) vs EARNINGS_OK_FROM 2027-01-08 — slowbull.net, ainvest.com |
| G7 | PASS | Driver: RS63 +20.5% in top-4 sector, $1.3B buyback added 12-11 (~$2.2B authorized), 2027 opening targets reiterated 12-24. Risk: grill-coating backlash and remediation across ~2,000 restaurants (12-27/28). |
Newsfeed 48h: 0 signals.

#### SO — Southern Company (XLU, rank 3)
SCREEN_OK: SO ref=94.09 stop_pct=7.0 sector=XLU (qty 3 = $282.27, 14.6%; target 107.26)
| G6 | PASS | next earnings 2027-02-18, estimated (source updated 12-28) vs 2027-01-08 — marketscreener |
| G7 | PASS | Driver: leader of top-3 sector (RS63 +16.4%), 25 straight dividend raises, 2026 adj. EPS guide $4.70. Risk: valuation questioned; equity-unit lock-up expired 12-27 (possible supply). |
Newsfeed 48h: 0 signals.

#### RTX — RTX Corp (XLI, rank 8)
SCREEN_OK: RTX ref=208.96 stop_pct=7.0 sector=XLI (qty 1 = $208.96, 10.8%; target 238.21)
| G5 | PASS | via RS63 override (+15.4% > +5%); sector rank 8 > 7 |
| G6 | PASS | next earnings 2027-01-26, estimated, not confirmed (marketbeat, merlintrader) vs EARNINGS_OK_FROM 2027-01-08 |
| G7 | PASS | Driver: RS63 +15.4%, ~$340B backlog, Patriot Germany ~$1.9B and Navy/FMS missile awards (12-23/24). Risk: engine-maintenance execution (GTF); sector rank 8 so entry relies on RS override. |
Newsfeed 48h: 0 signals.

CANDIDATE: CMG ref=37.26 stop_pct=7.8 sector=XLY g6=PASS g7=PASS
CANDIDATE: SO ref=94.09 stop_pct=7.0 sector=XLU g6=PASS g7=PASS
CANDIDATE: RTX ref=208.96 stop_pct=7.0 sector=XLI g6=PASS g7=PASS

### Decision
Core HOLD (49.5% vs 50% target, in band). No free satellite slot (2/2) — candidates on file if a slot frees (a stop-out of PG/WELL). Regime still risk-off (cap 2). EVENT_TODAY=none (no timing block). Perplexity ok.

Health: run 07:20 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

## 2026-12-31 — Pre-market Research

### Preflight
NOW_ET=2026-12-31 07:09 | EVENT_TODAY=none | PAUSED=no | MISSING_COMMITS=none | EARNINGS_OK_FROM=2027-01-11

### Regime and sectors
REGIME risk-off | SPY 729.61 vs SMA200 738.07 (-1.1%) | 2 consecutive closes below | flip needs 3 consecutive closes on the other side
Top sectors (bars through 2026-12-30): 1 XLRE +7.21 | 2 XLC +6.38 | 3 XLU +6.26 | 4 XLY +5.37 | 5 XLP +5.34 | 6 XLV +5.33 | 7 XLE +3.70 | 8 XLF | 9 XLI | 10 XLB | 11 XLK -4.35

### Kill switches and core
All 13 switches PASS (ks=0 failing).
ORDERS_ALLOWED=yes | BUYS_ALLOWED=yes | SAT_ENTRIES_ALLOWED=yes | SAT_SLOTS=0 (positions 2/2, today 0/2, week 0/3)
REGIME risk-off (SPY 729.61 vs SMA200 738.07; 2 consecutive closes below)
CORE SPYM: 11 sh = $941.05 (49.2%) | target 50.0% (risk-off) | band +/-5pp
CORE_ACTION=HOLD (in band)
MAINTENANCE=none

### Screen
Screened 68 (0 no data) | pass G1 price 44 | G2 liquidity 68 | G3 trend 18 | G4 not-chasing 66 | G5 sector 53 | G8 size 43 | ALL 10
| # | Ticker | Sector (rank) | Close | R5 | R21 | R63 | RS63 | vs 52wH | Stop | Qty | Score |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | AMT | XLRE (1) | 196.76 | -1.9% | +6.6% | +20.2% | +24.5% | -4.2% | 7.0% | 1 | +28.06 |
| 2 | NUE | XLB (10) | 278.15 | +3.2% | +7.4% | +19.0% | +23.3% | -3.3% | 7.0% | 1 | +27.27 |
| 3 | PG | XLP (5) | 173.85 | -0.1% | +0.5% | +19.7% | +24.0% | -2.5% | 7.0% | 1 | +24.48 |
| 4 | WELL | XLRE (1) | 261.72 | +1.2% | +6.7% | +13.7% | +18.0% | -2.2% | 7.0% | 1 | +21.56 |
| 5 | CMG | XLY (4) | 37.25 | +1.2% | +0.1% | +16.6% | +20.9% | -10.1% | 7.0% | 7 | +21.18 |
| 6 | RTX | XLI (9) | 209.30 | +1.2% | +5.2% | +12.7% | +17.1% | -7.8% | 7.0% | 1 | +19.88 |
| 7 | AMZN | XLY (4) | 271.84 | -0.4% | +5.1% | +9.1% | +13.4% | -5.3% | 7.0% | 1 | +16.19 |
| 8 | COP | XLE (7) | 138.39 | +2.3% | -0.1% | +10.6% | +14.9% | -10.3% | 7.0% | 2 | +15.10 |
| 9 | XLRE | XLRE (1) | 44.29 | +0.1% | +1.4% | +8.3% | +12.6% | -4.7% | 7.0% | 6 | +13.50 |
| 10 | XLY | XLY (4) | 117.68 | -0.3% | -2.2% | +8.1% | +12.5% | -5.9% | 7.0% | 2 | +11.59 |
Near misses (one gate): ANET G4; PLTR G4; GOOGL G3; NFLX G3; TMUS G3; TJX G3; JNJ G3; XOM G3; CVX G3; SLB G3; WMT G3; KO G3

### Yesterday's candidates
- CMG: not filled: SAT_SLOTS=0 (G9: positions 2/2; sats 36.4% > 35%).
- SO: not filled: SAT_SLOTS=0 (G9: positions 2/2; sats 37.4% > 35%); dropped from today's screen (G3 now fails, not in top 10).
- RTX: not filled: SAT_SLOTS=0 (G9: positions 2/2).

### Candidates
Note: SAT_SLOTS=0 (2/2: PG, WELL; risk-off cap 2). PG, WELL held (G0). Market-open cannot buy unless a slot frees. `screen.py candidate AMT NUE CMG RTX`: all G1–G5, G8 PASS. 4 candidates, 4 sectors (XLRE, XLB, XLY, XLI). AMZN/COP/XLRE/XLY not taken further (pipeline minimum met; XLRE and AMZN share sector with WELL / CMG).

#### 1. AMT — American Tower (XLRE, rank 1)
SCREEN_OK: AMT ref=196.76 stop_pct=7.0 sector=XLRE (qty 1 = $196.76, 10.3%; target 224.31)
| G6 | PASS | next earnings 2027-02-23, estimated (marketscreener) vs EARNINGS_OK_FROM 2027-01-11 |
| G7 | PASS | Driver: leader of #1 sector (RS63 +24.5%), 3rd raise of 2026 outlook on data-center demand, ~$525M DISH settlement cash due by 12-31 (12-25). Risk: 10-day win streak/new 52-wk high — pullback risk; XLRE concentration with held WELL (sector cap 2). |
Newsfeed 48h: 0 signals.

#### 2. NUE — Nucor (XLB, rank 10)
SCREEN_OK: NUE ref=278.15 stop_pct=7.0 sector=XLB (qty 1 = $278.15, 14.5%; target 317.09)
| G5 | PASS | via RS63 override (+23.3% > +5%); sector rank 10 > 7 |
| G6 | PASS | next earnings 2027-01-27, confirmed (company announcement, updated 2026-12-28) vs 2027-01-11 |
| G7 | PASS | Driver: RS63 +23.3%, Goldman preferred steel pick (12-25) on volume growth and mill ramp-ups. Risk: CEO Form 144 ~$4.2M sale (12-24, routine pre-succession); entry relies on RS override. |
Newsfeed 48h: 0 signals.

#### 3. CMG — Chipotle (XLY, rank 4)
SCREEN_OK: CMG ref=37.25 stop_pct=7.0 sector=XLY (qty 7 = $260.75, 13.6%; target 42.47)
| G6 | PASS | next earnings 2027-02-02, confirmed (company-announced 2026-12-10) vs 2027-01-11 — slowbull.net |
| G7 | PASS | Driver: RS63 +20.9% in top-4 sector, $1.3B buyback added 12-11 (~$2.2B capacity), record openings. Risk: grill-coating backlash (shares -10.7% that week, recovered). |
Newsfeed 48h: 0 signals.

#### 4. RTX — RTX Corp (XLI, rank 9)
SCREEN_OK: RTX ref=209.30 stop_pct=7.0 sector=XLI (qty 1 = $209.30, 10.9%; target 238.60)
| G5 | PASS | via RS63 override (+17.1% > +5%); sector rank 9 > 7 |
| G6 | PASS | next earnings 2027-01-26, estimated, not confirmed (marketbeat, analystradar) vs 2027-01-11 |
| G7 | PASS | Driver: RS63 +17.1%, ~$340B backlog, Navy jammer $548.5M / Patriot Germany $1.9B awards (12-24/28), Citi Buy (12-29). Risk: engine-maintenance execution; sector rank 9 so entry relies on RS override. |
Newsfeed 48h: 0 signals.

CANDIDATE: AMT ref=196.76 stop_pct=7.0 sector=XLRE g6=PASS g7=PASS
CANDIDATE: NUE ref=278.15 stop_pct=7.0 sector=XLB g6=PASS g7=PASS
CANDIDATE: CMG ref=37.25 stop_pct=7.0 sector=XLY g6=PASS g7=PASS
CANDIDATE: RTX ref=209.30 stop_pct=7.0 sector=XLI g6=PASS g7=PASS

### Decision
Core HOLD (49.2% vs 50% target, in band). No free satellite slot (2/2) — candidates on file if a slot frees (stop-out of PG/WELL). Regime risk-off (2 closes below SMA200; cap 2). EVENT_TODAY=none (no timing block). Perplexity ok.

Health: run 07:25 ET | preflight=0 | mode=PAPER | ks=0 | notify=ok | perplexity=ok

### 2027-01-01 — pre-market: SKIPPED (market closed)
- New Year's Day; next open 2027-01-04.
Health: run 07:09 ET | preflight=30 | mode=PAPER | ks=n/a | notify=n/a | perplexity=n/a
