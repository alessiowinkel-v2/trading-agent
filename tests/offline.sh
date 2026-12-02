#!/usr/bin/env bash
# Offline end-to-end test: runs the scripts against tests/mock_alpaca.py in a
# throwaway copy of the repo (your working tree and remote are never touched).
# Usage: bash tests/offline.sh

set -uo pipefail

# This test must never reach a real endpoint or webhook: scripts/env.sh lets an exported
# variable win over .env, so drop anything the shell inherited before pointing at the mock.
unset ALPACA_API_KEY ALPACA_SECRET_KEY ALPACA_ENDPOINT ALPACA_DATA_ENDPOINT ALPACA_DATA_FEED \
      NOTIFY_WEBHOOK_URL NOTIFY_MENTION PERPLEXITY_API_KEY PERPLEXITY_AUTH ALPACA_AUTH \
      ANTHROPIC_API_KEY LIVE_TRADING_CONFIRMED ALPACA_DRY_RUN

SRC="$(cd "$(dirname "$0")/.." && pwd)"
# A git worktree's .git is only a pointer to the shared repository: the copy below would then
# share its config, and `git remote remove origin` would delete the REAL remote. Refuse.
if [[ -f "$SRC/.git" ]]; then
    echo "offline.sh: $SRC is a git worktree (.git is a file) - run it from a normal checkout" >&2
    exit 2
fi
PY="$(command -v python3 || command -v python)"
py() { "$PY" "$@" | tr -d '\r'; }
PORT="${PORT:-8765}"
W="$(mktemp -d)"
cp -r "$SRC/." "$W/"
cd "$W"
rm -f .env memory/STATE.json memory/PAUSED.flag
# The copy must never be able to push anywhere.
git remote remove origin 2>/dev/null || true
export GIT_PUSH_DISABLED=1

export MOCK_WEBHOOK_LOG="$W/webhook.log"
export MOCK_WIDE_FILE="$W/wide.txt"
MOCK_OPEN=1 "$PY" tests/mock_alpaca.py "$PORT" &
MOCK_PID=$!
trap 'kill $MOCK_PID 2>/dev/null; rm -rf "$W"' EXIT
sleep 1.5

cat > .env <<EOF
ALPACA_ENDPOINT=http://127.0.0.1:$PORT/paper-api/v2
ALPACA_DATA_ENDPOINT=http://127.0.0.1:$PORT/data/v2
ALPACA_API_KEY=test
ALPACA_SECRET_KEY=test
NOTIFY_WEBHOOK_URL=http://127.0.0.1:$PORT/webhook
EOF
eval "$(py scripts/tlib.py now)"
sed -i "s/^- start_date: .*/- start_date: $DATE/; s/^- account_number: .*/- account_number: PA0TEST/" memory/PROJECT-CONTEXT.md
git config user.name >/dev/null || git config user.name test
git config user.email >/dev/null || git config user.email test@example.com

pass=0
fail=0
check() {  # check <label> <command...>: passes if the command succeeds
    local label="$1"
    shift
    if "$@" >/dev/null 2>&1; then echo "PASS  $label"; pass=$((pass + 1)); else echo "FAIL  $label"; fail=$((fail + 1)); fi
}
has() { grep -q -- "$2" <<<"$1"; }   # has <text> <pattern>
A="bash scripts/alpaca.sh"

echo "== preflight"
out="$(bash scripts/preflight.sh market-open 2>&1)"
check "preflight market-open exits 0" has "$out" "PREFLIGHT_EXIT=0"
check "Phase-1 commit subjects don't count as deployed routines (no false alert)" has "$out" "MISSING_COMMITS=none"
check "preflight prints EARNINGS_OK_FROM" has "$out" "EARNINGS_OK_FROM="
out="$(MOCK_OPEN=0 bash scripts/preflight.sh eod 2>&1)"
check "preflight eod exits 0" has "$out" "PREFLIGHT_EXIT=0"

echo "== screen"
out="$(py scripts/screen.py sectors 2>&1)"; echo "$out" | head -n 4
check "sectors prints REGIME + 11 ranked rows" test "$(grep -c '^| [0-9]' <<<"$out")" -eq 11
out="$(py scripts/screen.py watchlist 2>&1)"; echo "$out" | head -n 6
check "watchlist screen ran" has "$out" "WATCHLIST SCREEN"
check "watchlist dropped >\$300 names via G1" has "$out" "pass G1 price"
SYM="$(grep -E '^\| 1 \|' <<<"$out" | awk -F'|' '{gsub(/ /,"",$3); print $3}')"
echo "   top passer: ${SYM:-none}"
out="$(py scripts/screen.py candidate NVDA 2>&1)"
check "candidate table has G8" has "$out" "| G8 |"
check "screen prints SCREEN_OK, never CANDIDATE" bash -c '! grep -q "^CANDIDATE:" <<<"$1"' _ "$out"
out="$(py scripts/screen.py candidate QLD 2>&1)"
check "screen fails G1 for an off-watchlist ticker" has "$out" "NOT A CANDIDATE: fails G1"

echo "== core buy"
out="$(py scripts/ks.py 2>&1)"
check "ks.py KS-9 PASS (account matches)" has "$out" "KS-9 account | PASS"
cmd="$(grep -o "bash scripts/alpaca.sh order '[^']*'" <<<"$(grep CORE_ACTION= <<<"$out")")"
check "core action is a BUY command" has "$cmd" '"side":"buy"'
o="$(eval "$cmd" 2>/dev/null)"
check "core order filled" has "$o" '"status": "filled"'
out="$(py scripts/ks.py 2>&1)"
check "second core action is DONE_TODAY" has "$out" "CORE_ACTION=DONE_TODAY"
check "invested >= 70% after core buy" py -c "import re,sys; m=re.search(r'invested ([0-9.]+)%', sys.argv[1]); sys.exit(0 if float(m.group(1))>=70 else 1)" "$out"

echo "== satellite entry"
if [[ -n "$SYM" ]]; then
    ref="$(grep -E '^\| 1 \|' <<<"$(py scripts/screen.py watchlist 2>/dev/null)" | awk -F'|' '{gsub(/ /,"",$5); print $5}')"
    out="$(py scripts/ks.py --check "$SYM" 2>&1)"
    check "check refuses $SYM before it is a research CANDIDATE" has "$out" "PLAN FAIL"
    printf '\n## %s - Pre-market Research (offline test)\nSCREEN_OK: %s ref=%s stop_pct=7.0 sector=XLP\n' "$DATE" "$SYM" "$ref" >> memory/RESEARCH-LOG.md
    out="$(py scripts/ks.py --check "$SYM" 2>&1)"
    check "a pasted SCREEN_OK line authorises nothing (G6/G7 not done)" has "$out" "PLAN FAIL"
    printf 'CANDIDATE: %s ref=%s stop_pct=7.0 sector=XLP g6=FAIL g7=PASS\n' "$SYM" "$ref" >> memory/RESEARCH-LOG.md
    out="$(py scripts/ks.py --check "$SYM" 2>&1)"
    check "a CANDIDATE line with g6=FAIL authorises nothing" has "$out" "PLAN FAIL"
    printf 'CANDIDATE: %s ref=%s stop_pct=7.0 sector=XLP g6=PASS g7=PASS\nCANDIDATE: QLD ref=100 stop_pct=7.0 sector=XLK g6=PASS g7=PASS\n' "$SYM" "$ref" >> memory/RESEARCH-LOG.md
    out="$(py scripts/ks.py --check QLD 2>&1)"
    check "off-watchlist QLD (2x leveraged) fails G1 even with a CANDIDATE line" has "$out" "G1 FAIL"
    out="$(py scripts/ks.py --check "$SYM" XLK 2>&1)"; grep -E 'PLAN |G[0-9]+ |VERDICT' <<<"$out"
    check "unplanned XLK is refused even if live gates pass" has "$(sed -n '/CHECK XLK/,$p' <<<"$out")" "VERDICT SKIP - fails PLAN"
    check "check verdict BUY for $SYM" has "$out" "VERDICT BUY"
    check "tight quote: G11 prices from the ask" has "$out" "from ask (quote spread ok)"
    echo "$SYM" > "$W/wide.txt"                 # IEX-style 6% quote spread on a liquid name
    wout="$(py scripts/ks.py --check "$SYM" 2>&1)"
    check "wide IEX quote no longer fails G11: priced from the last trade" has "$wout" "G11 PASS .*from last trade"
    check "...and the buy limit is capped at last trade + max_spread (1%)" py -c "
import json,re,sys
m=re.search(r\"VERDICT BUY -> bash scripts/alpaca.sh order '(.*?)'\", sys.argv[1]); lim=float(json.loads(m.group(1))['limit_price']); ref=float(sys.argv[2])
sys.exit(0 if ref <= lim <= ref*1.0101 else 1)" "$wout" "$ref"
    rm -f "$W/wide.txt"
    buy="$(grep -o "bash scripts/alpaca.sh order '[^']*'" <<<"$(grep 'VERDICT BUY' <<<"$out")")"
    o="$(eval "$buy" 2>/dev/null)"
    oid="$(py -c 'import json,sys; print(json.loads(sys.argv[1])["id"])' "$o" 2>/dev/null)"
    w="$($A wait-fill "$oid" 10 2>/dev/null)"
    check "satellite filled" has "$w" '"status": "filled"'
    fq="$(py -c 'import json,sys; print(json.loads(sys.argv[1])["filled_qty"])' "$w")"
    stop="$(grep -o "bash scripts/alpaca.sh order '[^']*'" <<<"$(grep 'THEN' <<<"$out")" | sed "s/<filled_qty>/$fq/")"
    so="$(eval "$stop" 2>/dev/null)"
    check "trailing stop accepted" has "$so" '"type": "trailing_stop"'
    stop_id="$(py -c 'import json,sys; print(json.loads(sys.argv[1])["id"])' "$so" 2>/dev/null)"
    out="$(py scripts/ks.py --check "$SYM" 2>&1)"
    check "G0 blocks a second buy of $SYM" has "$out" "G0 FAIL"
    out="$(py scripts/ks.py --write-state 2>&1)"
    check "KS-10 PASS with stop in place" has "$out" "KS-10 stops | PASS"
    check "STATE.json written" test -f memory/STATE.json
    $A cancel "$stop_id" >/dev/null 2>&1
    out="$(py scripts/ks.py 2>&1)"
    check "KS-10 FAIL after stop cancelled" has "$out" "KS-10 stops | FAIL"
    check "ORPHAN command printed" has "$out" "ORPHAN $SYM"
    orphan="$(grep -o "bash scripts/alpaca.sh order '[^']*'" <<<"$(grep "ORPHAN $SYM" <<<"$out")")"
    eval "$orphan" >/dev/null 2>&1
    out="$(py scripts/ks.py --write-state 2>&1)"
    check "KS-10 PASS after orphan stop placed" has "$out" "KS-10 stops | PASS"
    check "KS-8 reconcile PASS" has "$out" "KS-8 reconcile | PASS"
    lim="$(py -c "print('%.2f' % ($ref*1.01))")"
    $A order '{"symbol":"'"$SYM"'","qty":"1","side":"buy","type":"limit","limit_price":"'"$lim"'","time_in_force":"day","client_order_id":"sat-'"$DATE"'-'"$SYM"'-extra"}' >/dev/null 2>&1
    out="$(py scripts/ks.py 2>&1)"
    check "partially covered position: ORPHAN asks only for the uncovered share" has "$out" "ORPHAN $SYM: 1 sh without a stop"
    check "...and its command uses qty 1" has "$(grep "ORPHAN $SYM" <<<"$out")" '"qty":"1"'
    check "KS-8 still reconciles after the extra fill" has "$out" "KS-8 reconcile | PASS"
    check "core target keeps room for the free satellite slots" has "$out" "kept for 2 free slots"
    check "KS-12 PASS: params inside hard limits" has "$out" "KS-12 rules | PASS\|KS-12 rules | WARN"
fi

echo "== guards"
D="$DATE"
r() { $A order "$1" 2>&1 >/dev/null; }
check "refuse missing client_order_id" has "$(r '{"symbol":"SPYM","qty":"1","side":"buy","type":"limit","limit_price":"80","time_in_force":"day"}')" REFUSED
check "refuse fractional qty" has "$(r '{"symbol":"SPYM","qty":"0.5","side":"buy","type":"limit","limit_price":"80","time_in_force":"day","client_order_id":"test-'$D'-a"}')" REFUSED
check "refuse market buy" has "$(r '{"symbol":"SPYM","qty":"1","side":"buy","type":"market","time_in_force":"day","client_order_id":"test-'$D'-b"}')" REFUSED
check "refuse buy beyond cash" has "$(r '{"symbol":"SPYM","qty":"20","side":"buy","type":"limit","limit_price":"80","time_in_force":"day","client_order_id":"test-'$D'-c"}')" REFUSED
check "refuse short sale" has "$(r '{"symbol":"KO","qty":"1","side":"sell","type":"limit","limit_price":"70","time_in_force":"day","client_order_id":"test-'$D'-d"}')" REFUSED
check "refuse option symbol" has "$(r '{"symbol":"SPY261218C00700000","qty":"1","side":"buy","type":"limit","limit_price":"1","time_in_force":"day","client_order_id":"test-'$D'-e"}')" REFUSED
check "refuse close-all without ALPACA_ALLOW_BULK" has "$($A close-all 2>&1)" REFUSED
o1="$($A order '{"symbol":"SPYM","qty":"1","side":"buy","type":"limit","limit_price":"1.00","time_in_force":"day","client_order_id":"test-'$D'-dup"}' 2>&1)"
o2="$($A order '{"symbol":"SPYM","qty":"1","side":"buy","type":"limit","limit_price":"1.00","time_in_force":"day","client_order_id":"test-'$D'-dup"}' 2>&1)"
check "duplicate client_order_id rejected" has "$o2" "must be unique"
# The $1.00 order above is still working (limit far below market), so $1 of cash is reserved:
# a buy priced at cash - $0.50 fits in cash but not in cash minus reservations.
lim="$(py -c "import json,sys; print('%.2f' % (float(json.loads(sys.argv[1])['cash']) - 0.5))" "$($A account)")"
check "working buy order reserves cash" has "$(r '{"symbol":"KO","qty":"1","side":"buy","type":"limit","limit_price":"'"$lim"'","time_in_force":"day","client_order_id":"test-'$D'-res"}')" "reserved"
check "refuse widening a trailing stop" has "$($A order-replace "$(py -c 'import json,sys; print([o["id"] for o in json.loads(sys.argv[1]) if o["type"]=="trailing_stop"][0])' "$($A orders open)")" '{"trail":"14"}' 2>&1)" REFUSED

echo "== pause and live guards"
echo test > memory/PAUSED.flag
out="$(bash scripts/preflight.sh market-open 2>&1)"
check "preflight exit 20 when paused" has "$out" "PREFLIGHT_EXIT=20"
check "buys refused while paused" has "$(r '{"symbol":"KO","qty":"1","side":"buy","type":"limit","limit_price":"75","time_in_force":"day","client_order_id":"test-'$D'-p"}')" "paused"
rm -f memory/PAUSED.flag
out="$(ALPACA_ENDPOINT=http://127.0.0.1:$PORT/live/v2 bash scripts/preflight.sh market-open 2>&1)"
check "preflight exit 50 on live endpoint without confirmation" has "$out" "PREFLIGHT_EXIT=50"
check "orders refused on live endpoint without confirmation" has "$(ALPACA_ENDPOINT=http://127.0.0.1:$PORT/live/v2 $A order '{}' 2>&1)" "LIVE_TRADING_CONFIRMED"
sed -i "s/^- account_number: .*/- account_number: PA9WRONG/" memory/PROJECT-CONTEXT.md
out="$(py scripts/ks.py 2>&1)"
check "KS-9 FAIL on wrong account number" has "$out" "KS-9 account | FAIL"
check "ORDERS_ALLOWED=no on KS-9" has "$out" "ORDERS_ALLOWED=no"
check "maintenance prints no order commands while KS-9 fails" has "$(grep -A3 '^MAINTENANCE' <<<"$out")" "BLOCKED - no orders"
out="$(NOTIFY_WEBHOOK_URL=http://127.0.0.1:$PORT/webhook/fail py scripts/ks.py --write-state 2>&1)"
check "undelivered KS alert is reported as FAILED" has "$out" "ALERT FAILED"
out="$(py scripts/ks.py --write-state 2>&1)"
check "...and is retried (and delivered) on the next run" has "$out" "ALERT sent for newly failing: .*KS-9"
sed -i "s/^- account_number: .*/- account_number: PA0TEST/" memory/PROJECT-CONTEXT.md
sed -i "s/^- start_date: .*/- start_date: UNSET/" memory/PROJECT-CONTEXT.md
check "UNSET start_date fails KS-9" has "$(py scripts/ks.py 2>&1)" "start_date is UNSET"
sed -i "s/^- start_date: .*/- start_date: $DATE/" memory/PROJECT-CONTEXT.md

echo "== latches"
cp memory/STATE.json /tmp/state.bak.$$
py -c "
import json, sys; sys.path.insert(0, 'scripts'); import tlib
s = json.load(open('memory/STATE.json'))
d = tlib.et_today().isoformat()
cfg = tlib.account_config()
s['latch'] = {'KS-1': {'date': d, 'start_date': cfg['start_date'], 'start_equity': float(cfg['start_equity'])},
              'KS-3': {'date': d, 'start_date': cfg['start_date'], 'start_equity': float(cfg['start_equity'])}}
json.dump(s, open('memory/STATE.json', 'w'))"
out="$(py scripts/ks.py 2>&1)"
check "KS-1 stays FAILED (latched) after equity recovers" has "$out" "KS-1 daily DD | FAIL"
check "KS-3 stays FAILED (latched)" has "$out" "KS-3 total DD | FAIL"
check "latched KS-1/KS-3 block buys" has "$out" "BUYS_ALLOWED=no"
check "KS-3 drives the core target to 30%" has "$out" "target 30.0% (KS-3 halt)"
check "...but never sells core shares bought today (no day trade)" has "$out" "CORE_ACTION=DONE_TODAY"
sed -i "s/^- start_equity: .*/- start_equity: 2001/" memory/PROJECT-CONTEXT.md
out="$(py scripts/ks.py 2>&1)"
check "a new start_equity (manual reset) clears the KS-3 latch" has "$out" "KS-3 total DD | PASS"
sed -i "s/^- start_equity: .*/- start_equity: 2000/" memory/PROJECT-CONTEXT.md
cp /tmp/state.bak.$$ memory/STATE.json

echo "== rules: the agent amends its own rules, inside hard limits"
R="$PY scripts/rules.py"
SAT="TRADING_NOW_UTC=2026-12-05T15:00:00Z"     # Saturday 10:00 ET: inside the weekly-review window
WED="TRADING_NOW_UTC=2026-12-02T16:00:00Z"     # Wednesday 11:00 ET: outside it
EV="KO and PG held both slots on 2026-11-23, 11-24 and 11-25 while AMZN passed every gate"
EX="at least one more filled entry per month"
cp memory/TRADING-STRATEGY.md /tmp/strategy.bak.$$; cp memory/WATCHLIST.md /tmp/watch.bak.$$; cp memory/EVENTS.md /tmp/events.bak.$$
rm -f memory/RULES.json memory/RULES-CHANGELOG.md memory/RULES-FROZEN.flag
pget() { py -c "import sys; sys.path.insert(0,'scripts'); import tlib; print(tlib.params()['$1'])"; }
check "no baseline yet -> KS-12 WARN, not a block" has "$(py scripts/ks.py 2>&1)" "KS-12 rules | WARN"
check "adopt records the baseline" has "$(env $SAT $R adopt --reason 'offline test baseline')" "AMENDED A001"
check "status: hard limits ok, no drift" bash -c 'o="$('"$PY"' scripts/rules.py status)"; grep -q "HARD_LIMITS=ok" <<<"$o" && grep -q "DRIFT=none" <<<"$o"'
check "refuse a change outside the weekly-review window" has "$(env $WED $R set sat_max_positions 4 --evidence "$EV" --expect "$EX")" "REFUSED: rule changes are only accepted in the weekly review"
check "refuse a change without real evidence" has "$(env $SAT $R set sat_max_positions 4 --evidence 'feels right' --expect "$EX")" "REFUSED: --evidence"
check "refuse a user-only param (deployment floor)" has "$(env $SAT $R set deploy_floor 0.5 --evidence "$EV" --expect "$EX")" "REFUSED: deploy_floor is user-only"
check "refuse loosening a kill switch" has "$(env $SAT $R set ks3_total_dd 0.25 --evidence "$EV" --expect "$EX")" "REFUSED: ks3_total_dd=0.25 is outside the hard limits"
check "refuse a value outside the hard limits" has "$(env $SAT $R set sat_max_positions 9 --evidence "$EV" --expect "$EX")" "outside the hard limits"
check "refuse a step larger than the maximum" has "$(env $SAT $R set sat_total_max 0.20 --evidence "$EV" --expect "$EX")" "larger than the maximum"
check "a combination that breaks a relation between params is a violation" py -c "
import sys; sys.path.insert(0,'scripts'); import rules, tlib
P = dict(tlib.params()); P['entries_per_week'] = 1.0
assert any('relation broken: entries_per_day <= entries_per_week' in v for v in rules.violations(P))"
check "refuse on a live endpoint" has "$(env $SAT ALPACA_ENDPOINT=http://127.0.0.1:$PORT/live/v2 $R set sat_max_positions 4 --evidence "$EV" --expect "$EX")" "REFUSED: live account"
echo x > memory/RULES-FROZEN.flag
check "refuse while RULES-FROZEN.flag exists" has "$(env $SAT $R set sat_max_positions 4 --evidence "$EV" --expect "$EX")" "REFUSED: memory/RULES-FROZEN.flag"
rm -f memory/RULES-FROZEN.flag
before="$(wc -l < "$W/webhook.log")"
out="$(env $SAT $R set sat_max_positions 4 --evidence "$EV" --expect "$EX")"; echo "   $out" | head -n 1
check "a valid change is applied" has "$out" "AMENDED A002: sat_max_positions 3 -> 4"
check "...with a review date 14 days later" has "$out" "REVIEW_ON=2026-12-19"
check "...the params block now says 4" test "$(pget sat_max_positions)" = "4.0"
check "...the comment-free line format is preserved" grep -q "^sat_max_positions: 4$" memory/TRADING-STRATEGY.md
check "...the user was told" test "$(( $(wc -l < "$W/webhook.log") - before ))" -eq 1
check "...and the changelog has the evidence" grep -q "A002 - sat_max_positions 3 -> 4" memory/RULES-CHANGELOG.md
check "KS-12 still PASS after a logged change" has "$(py scripts/ks.py 2>&1)" "KS-12 rules | PASS"
check "refuse changing the same param again (cooldown)" has "$(env $SAT $R set sat_max_positions 3 --evidence "$EV" --expect "$EX")" "REFUSED: sat_max_positions was changed"
check "tightening a kill switch is allowed" has "$(env $SAT $R set ks1_daily_dd 0.02 --evidence "$EV" --expect "$EX")" "AMENDED A003: ks1_daily_dd 0.03 -> 0.02"
check "refuse a third param change in one week" has "$(env $SAT $R set entries_per_week 4 --evidence "$EV" --expect "$EX")" "REFUSED: already 2 param changes"
check "a review is not due before its date" has "$(env $SAT $R status)" "REVIEWS_DUE=none"
check "...and is due on it" has "$(env TRADING_NOW_UTC=2026-12-19T15:00:00Z $R status)" "A002 sat_max_positions 3 -> 4 .*decide now"
check "revert restores the old value" has "$(env $SAT $R revert A002 --reason 'offline test: no extra entries, more idle slots')" "AMENDED A004: sat_max_positions 4 -> 3 (revert of A002)"
check "...in the params block" test "$(pget sat_max_positions)" = "3.0"
check "keep closes a review" has "$(env $SAT $R keep A003 --note 'offline test: no KS-1 trip since the change')" "KEPT A003"
sed -i "s/^sat_max_positions: .*/sat_max_positions: 2/" memory/TRADING-STRATEGY.md        # hand edit, inside the limits
check "a hand edit inside the limits is KS-12 WARN (reported, not blocked)" has "$(py scripts/ks.py 2>&1)" "KS-12 rules | WARN | params block was edited outside"
check "...and blocks further agent changes" has "$(env TRADING_NOW_UTC=2026-12-26T15:00:00Z $R set entries_per_week 4 --evidence "$EV" --expect "$EX")" "REFUSED: params block was edited outside"
check "...until the user adopts it" has "$($R adopt --reason 'offline test: user set 2 slots')" "AMENDED A005"
sed -i "s/^sat_max_pct: .*/sat_max_pct: 0.60/" memory/TRADING-STRATEGY.md                  # hand edit, outside the limits
out="$(py scripts/ks.py 2>&1)"
check "a param outside the hard limits fails KS-12" has "$out" "KS-12 rules | FAIL | sat_max_pct=0.6 outside hard limits"
check "...and blocks every buy" has "$out" "BUYS_ALLOWED=no"
check "...and cannot be adopted" has "$($R adopt --reason 'offline test')" "REFUSED: cannot adopt"
cp /tmp/strategy.bak.$$ memory/TRADING-STRATEGY.md
rm -f memory/RULES.json; $R adopt --reason 'offline test baseline 2' >/dev/null
check "refuse a leveraged product on the watchlist" has "$(env $SAT $R watchlist add TQQQ XLK 'ProShares UltraPro QQQ' --evidence "$EV")" "REFUSED: TQQQ looks like a leveraged"
check "refuse an unknown sector" has "$(env $SAT $R watchlist add ZTS XYZ 'Zoetis' --evidence "$EV")" "REFUSED: sector must be"
check "watchlist add" has "$(env $SAT $R watchlist add ZTS XLV 'Zoetis' --evidence "$EV")" "AMENDED A002: watchlist + ZTS"
check "...the screen universe now has it" test "$(py -c "import sys; sys.path.insert(0,'scripts'); import tlib; print(tlib.sector_of('ZTS'))")" = "XLV"
check "watchlist remove" has "$(env $SAT $R watchlist remove ZTS --evidence "$EV")" "AMENDED A003: watchlist - ZTS"
check "...and it is gone" test "$(py -c "import sys; sys.path.insert(0,'scripts'); import tlib; print(tlib.sector_of('ZTS'))")" = "UNKNOWN"
check "refuse removing a held symbol" has "$(env $SAT $R watchlist remove "$SYM" --evidence "$EV")" "REFUSED: $SYM is held"
check "event add" has "$(env $SAT $R event add 2029-03-14 CPI --source 'bls.gov/schedule/news_release/cpi.htm')" "AMENDED A004: event + 2029-03-14 CPI"
check "...G10 will see it" test "$(py scripts/tlib.py events 2029-03-14)" = "CPI"
check "refuse a duplicate event" has "$(env $SAT $R event add 2029-03-14 CPI --source 'bls.gov/schedule/news_release/cpi.htm')" "REFUSED: 2029-03-14 CPI is already listed"
check "refuse an event in the past" has "$(env $SAT $R event add 2026-01-14 CPI --source 'bls.gov/schedule/news_release/cpi.htm')" "REFUSED: 2026-01-14 must be a future weekday"
check "only FOMC/CPI/NFP can be added (closed list)" bash -c '! '"$PY"' scripts/rules.py event add 2029-03-15 PPI --source bls.gov/schedule >/dev/null 2>&1'
cp /tmp/watch.bak.$$ memory/WATCHLIST.md; cp /tmp/events.bak.$$ memory/EVENTS.md
rm -f memory/RULES.json; $R adopt --reason 'offline test baseline 3' >/dev/null
check "a small loss is a scratch for KS-11, a 2%+ loss counts, a gain resets" py -c "
import sys; sys.path.insert(0,'scripts'); import ks
P={'ks11_min_loss':0.02}
assert ks.trip_kind(P,{'pnl':-3.35,'pnl_pct':-0.012})=='scratch'
assert ks.trip_kind(P,{'pnl':-7.74,'pnl_pct':-0.028})=='loss'
assert ks.trip_kind(P,{'pnl':1.0,'pnl_pct':0.01})=='win'
assert ks.trip_kind({},{'pnl':-0.01,'pnl_pct':-0.0001})=='loss'"
out="$(py scripts/backtest.py regime --riskoff 0.40 2>&1)"
check "backtest prints current vs proposed regime rules" bash -c 'grep -q "| current rules |" <<<"$1" && grep -q "| PROPOSED |" <<<"$1" && grep -q "PROPOSED vs current" <<<"$1"' _ "$out"

echo "== misc fixes"
check "wait-fill on a failing poll times out with exit 4 (not 1)" bash -c 'bash scripts/alpaca.sh wait-fill no-such-order 6 >/dev/null 2>&1; [ $? -eq 4 ]'
check "parse_ts handles 5-digit fractions" py -c "import sys; sys.path.insert(0,'scripts'); import tlib; tlib.parse_ts('2026-10-27T13:23:45.12345Z')"
check "preflight computes EARNINGS_OK_FROM from the calendar" has "$(bash scripts/preflight.sh pre-market 2>&1)" "EARNINGS_OK_FROM=20"

echo "== EOD, week, notify, commits, cadence"
out="$(MOCK_OPEN=0 py scripts/ks.py --eod --write-state 2>&1)"; grep -E '^### |\*\*Portfolio' <<<"$out"
check "EOD block printed" has "$out" "EOD Snapshot"
check "week block printed" has "$(py scripts/ks.py --week 2>&1)" "WEEK STATS"
check "notify delivered (exit 0)" bash scripts/notify.sh "offline test"
NOTIFY_WEBHOOK_URL="http://127.0.0.1:$PORT/webhook/fail" bash scripts/notify.sh "x" >/dev/null 2>&1
check "notify exits 2 when the webhook fails" test $? -eq 2
check "gitpush rejects a bad subject" bash -c '! bash scripts/gitpush.sh "nonsense"'
check "gitpush commits pre-market" bash scripts/gitpush.sh "pre-market $DATE: OK - offline test"
check "gitpush commits market-open" bash scripts/gitpush.sh "market-open $DATE: OK - offline test"
git commit -q --allow-empty -m "midday 2026-01-05: OK - fake history so midday counts as deployed"
out="$(MOCK_OPEN=0 bash scripts/preflight.sh eod 2>&1)"
check "eod preflight detects the missing midday commit" has "$out" "MISSING_COMMITS=midday $DATE"
before="$(wc -l < "$W/webhook.log")"
out="$(PREFLIGHT_NO_ALERT=1 bash scripts/preflight.sh eod 2>&1)"
check "PREFLIGHT_NO_ALERT (local only) suppresses the alert" has "$out" "ALERT (suppressed, local test)"
check "...and nothing reaches the webhook" test "$(wc -l < "$W/webhook.log")" -eq "$before"
check "watchdog grid shows OK for market-open" has "$(bash scripts/watchdog.sh grid "$MONDAY")" "| $DATE | OK | OK | MISSING"
check "already_ran: market-open committed OK today -> yes" has "$(bash scripts/already_ran.sh market-open)" "ALREADY_RAN=yes"
check "already_ran: eod not committed today -> no" has "$(bash scripts/already_ran.sh eod)" "ALREADY_RAN=no"
git commit -q --allow-empty -m "eod $DATE: ABORTED - offline test"
check "already_ran: an ABORTED run does not count (backup retries)" has "$(bash scripts/already_ran.sh eod)" "ALREADY_RAN=no"
check "already_ran: rejects an unknown routine" bash -c '! bash scripts/already_ran.sh lunch >/dev/null 2>&1'
check "memtail returns the latest dated entry" has "$(bash scripts/memtail.sh memory/LESSONS.md 1)" "Suggested rule change"
check "webhook received messages" test -s "$W/webhook.log"

echo "== news sleeve: scanner plumbing"
rm -rf memory/news
out="$($A news NVDA,BTCUSD,SPY 2>&1)"
check "alpaca.sh news returns articles" has "$out" '"headline"'
out="$($A crypto-price BTC/USD 2>&1)"
check "alpaca.sh crypto-price prints a status line" has "$out" "BTC/USD bid=.*status=OK"
out="$($A crypto-bars BTC/USD 3 15Min 2>&1)"
check "alpaca.sh crypto-bars returns 15Min bars" has "$out" '"BTC/USD"'
out="$($A bars-intraday SPY 1Min "$(py -c 'import sys; sys.path.insert(0,"scripts"); import tlib,datetime as d; print(tlib.iso(tlib.utc_now()-d.timedelta(minutes=30)))')" "$(py -c 'import sys; sys.path.insert(0,"scripts"); import tlib; print(tlib.iso(tlib.utc_now()))')" 2>&1)"
check "alpaca.sh bars-intraday returns minute bars" test "$(py -c 'import json,sys; print(len(json.loads(sys.argv[1])["bars"]))' "$out")" -ge 20
check "news universe parses 74 symbols" has "$(py scripts/newslib.py universe)" "74 symbols"
out="$(py scripts/newsscan.py --lookback-hours 3 --no-classify 2>&1)"; echo "   $out"
check "first scan keeps 3 universe headlines (drops off-universe + duplicate id)" has "$out" "NEWSSCAN ok new=3"
raw="memory/news/raw/$(py -c 'import sys; sys.path.insert(0,"scripts"); import tlib; print(tlib.et_today().strftime("%Y-%m"))').jsonl"
check "raw jsonl written" test "$(wc -l < "$raw")" -eq 3
check "NVDA headline keeps NVDA as primary ticker (named in headline)" has "$(grep 62600001 "$raw")" '"ticker":"NVDA"'
check "5-symbol Fed story maps to SPY" has "$(grep 62600004 "$raw")" '"ticker":"SPY"'
check "crypto row carries a crypto price snapshot" has "$(grep 62600002 "$raw")" '"feed":"crypto-us"'
check "stock row carries a price snapshot" has "$(grep 62600001 "$raw")" '"feed":"iex"'
out="$(py scripts/newsscan.py --no-classify 2>&1)"
check "second scan adds nothing (cursor + dedup)" has "$out" "NEWSSCAN ok new=0"
check "state.json has a cursor and last_ok" bash -c 'grep -q cursor_updated_at memory/news/state.json && grep -q last_ok_utc memory/news/state.json'
check "gitpush accepts a newsscan subject" bash -c 'bash scripts/gitpush.sh "newsscan 2026-10-27 21:00Z: OK - 3 new headlines" >/dev/null 2>&1'
check "gitpush still rejects a bad subject" bash -c '! bash scripts/gitpush.sh "scanner 2026-10-27: OK - x" >/dev/null 2>&1'
py scripts/newslib.py mark-commit
out="$(bash scripts/newsscan.sh --no-classify 2>&1)"
check "newsscan.sh: nothing new and heartbeat not due -> no commit" has "$out" "no commit"
py -c "
import json; s=json.load(open('memory/news/state.json')); s['last_commit_utc']='2026-01-01T00:00:00Z'; json.dump(s, open('memory/news/state.json','w'))"
out="$(bash scripts/newsscan.sh --no-classify 2>&1)"
check "newsscan.sh: heartbeat commit when the last commit is old" has "$out" "0 new (heartbeat)"
check "...its subject carries the UTC date and time" has "$(git log -1 --format=%s)" "^newsscan $(date -u +%Y-%m-%d) [0-9][0-9]:[0-9][0-9]Z: OK"
out="$(ALPACA_DATA_ENDPOINT=http://127.0.0.1:1/data/v2 py scripts/newsscan.py 2>&1)"
check "scanner aborts loudly when the API is unreachable" has "$out" "NEWSSCAN ABORTED"
check "...and records the error in state.json" has "$(cat memory/news/state.json)" '"last_error": "AlpacaError'
check "watchdog sees a fresh scanner as healthy" bash -c '! bash scripts/watchdog.sh nightly 2>&1 | grep -q "newsscan=STALE"'
py -c "
import json; s=json.load(open('memory/news/state.json')); s['last_ok_utc']='2026-01-01T00:00:00Z'; json.dump(s, open('memory/news/state.json','w'))"
check "watchdog flags a stale scanner" bash -c 'bash scripts/watchdog.sh nightly 2>&1 | grep -q "newsscan=STALE"'

echo "== watchdog: late GitHub cron runs"
out="$(TRADING_NOW_UTC=2026-11-04T10:16:00Z bash scripts/watchdog.sh nightly 2>&1)"      # Wed 05:16 EST, 6 h late
check "a nightly run before 18:00 ET checks yesterday, not today" has "$out" "checking 2026-11-03"
out="$(TRADING_NOW_UTC=2026-11-04T23:30:00Z bash scripts/watchdog.sh nightly 2>&1)"      # Wed 18:30 EST
check "a nightly run after 18:00 ET checks today" has "$out" "checking 2026-11-04"
out="$(TRADING_NOW_UTC=2026-11-04T14:00:00Z bash scripts/watchdog.sh midday 2>&1)"       # Wed 09:00 EST
check "a midday run before 10:45 ET checks nothing and passes" bash -c 'grep -q "too early" <<<"$1" && ! grep -q ALERT <<<"$1"' _ "$out"
out="$(TRADING_NOW_UTC=2026-11-07T15:00:00Z bash scripts/watchdog.sh nightly 2>&1)"      # Sat 10:00 EST -> Friday incl. weekly
check "a Saturday-morning nightly run checks Friday incl. weekly" has "$out" "weekly 2026-11-06: MISSING"

echo "== news sleeve: loop"
out="$(NEWSLOOP_MINUTES=0 NEWSLOOP_NO_PULL=1 NEWSLOOP_SCORE=always NEWSLOOP_CHAIN=1 GH_TOKEN=x GITHUB_REPOSITORY=none/none bash scripts/newsloop.sh 2>&1)"
check "a loop that ends before its full window never chains a successor" bash -c '! grep -q "successor dispatched" <<<"$1"' _ "$out"
check "newsloop runs one scan iteration when its window is 0" has "$out" "iteration 1 .*"
check "...the scan inside it succeeds" has "$out" "NEWSSCAN ok"
check "...and the forced nightly score commits" has "$out" "NEWSSCORE ok"
check "...and the loop ends cleanly" has "$out" "done after 1 iterations"
check "score-due is false right after an attempt" bash -c '! '"$PY"' scripts/newslib.py score-due'

echo "== news sleeve: classifier (mock)"
rm -rf memory/news
out="$(py scripts/newsclassify.py 2>&1)"
check "classifier with nothing pending is a no-op" has "$out" "NEWSCLASSIFY ok classified=0"
out="$(printf '[{"id":1,"ticker":"KO","tickers":[],"asset":"stock","headline":"x","summary":"","ts_news":"t"}]' | CLAUDE_DRY=1 ANTHROPIC_API_KEY=dry bash scripts/claude.sh json scripts/prompts/classify-schema.json --system scripts/prompts/classify-v1.md 2>&1)"
check "claude.sh dry run builds a structured-output request" bash -c 'grep -q "\"output_config\"" <<<"$1" && grep -q "\"type\": \"json_schema\"" <<<"$1" && grep -q "\"fallbacks\": \"default\"" <<<"$1"' _ "$out"
check "...with no sampling parameters" bash -c '! grep -q temperature <<<"$1"' _ "$out"
out="$(py scripts/newsscan.py --lookback-hours 3 2>&1)"   # ANTHROPIC_API_KEY was unset above
check "without an API key the classifier skips and the scan still succeeds" has "$out" "NEWSCLASSIFY skipped.*reason=no_api_key"
check "...and the scan line reports 0 signals" has "$out" "NEWSSCAN ok new=3.*signals=0"
check "...pending headlines are recorded in state" has "$(cat memory/news/state.json)" "ANTHROPIC_API_KEY missing - 3 headlines pending"
before="$(wc -l < "$W/webhook.log")"
out="$(CLAUDE_MOCK=1 py scripts/newsclassify.py 2>&1)"; echo "   $out"
check "mock classifier classifies the 3 pending rows" has "$out" "NEWSCLASSIFY ok classified=3 signals=3"
sigf="memory/news/signals/$(py -c 'import sys; sys.path.insert(0,"scripts"); import tlib; print(tlib.et_today().strftime("%Y-%m"))').jsonl"
check "signals file has 3 rows" test "$(wc -l < "$sigf")" -eq 3
check "NVDA guidance -> bull guidance 0.85" has "$(grep 62600001 "$sigf")" '"direction":"bull".*"status":"open"'
check "classifier model + prompt version recorded" has "$(grep 62600001 "$sigf")" '"prompt_version":"classify-v1"'
check "Fed story stays on SPY" has "$(grep 62600004 "$sigf")" '"ticker":"SPY"'
check "token usage and cost accounted" has "$(cat memory/news/state.json)" '"cost_usd"'
check "one strong new signal alerted (NVDA 0.85 m2), weaker ones not" test "$(( $(wc -l < "$W/webhook.log") - before ))" -eq 1
out="$(CLAUDE_MOCK=1 py scripts/newsclassify.py 2>&1)"
check "second classify run finds nothing pending" has "$out" "classified=0 signals=0"
# near-duplicate: same ticker, almost the same words, within 24 h -> no API call
NOWISO="$(py -c 'import sys; sys.path.insert(0,"scripts"); import tlib; print(tlib.iso(tlib.utc_now()))')"
printf '{"id":62600099,"ts_news":"%s","ts_updated":"%s","ts_ingest":"%s","source":"benzinga","url":"u","headline":"Nvidia Raises Its Full-Year Guidance On Strong Data Center Demand","summary":"","symbols":["NVDA"],"tickers":[{"ticker":"NVDA","asset":"stock"}],"ticker":"NVDA","asset":"stock","benchmark":"SPY","px":null,"status":"raw"}\n' "$NOWISO" "$NOWISO" "$NOWISO" >> "$raw"
out="$(CLAUDE_MOCK=1 py scripts/newsclassify.py 2>&1)"
check "near-duplicate headline is tagged without an API call" has "$out" "dup=1 unscorable=0 retry=0 calls=0"
check "...as duplicate_of the original id" has "$(grep 62600099 "$sigf")" '"novelty":"duplicate_of:62600001"'
# coverage failure: the model omits an item -> unscorable, never a guess
printf '{"id":62600098,"ts_news":"%s","ts_updated":"%s","ts_ingest":"%s","source":"benzinga","url":"u","headline":"BADJSON Coca-Cola Announces Recall Of Bottled Water","summary":"","symbols":["KO"],"tickers":[{"ticker":"KO","asset":"stock"}],"ticker":"KO","asset":"stock","benchmark":"SPY","px":null,"status":"raw"}\n' "$NOWISO" "$NOWISO" "$NOWISO" >> "$raw"
out="$(CLAUDE_MOCK=1 py scripts/newsclassify.py 2>&1)"
check "an item missing from the model response is retried, not written" has "$out" "unscorable=0 retry=1"
check "...it has no signal row yet" bash -c "! grep -q 62600098 '$sigf'"
out="$(CLAUDE_MOCK=1 py scripts/newsclassify.py 2>&1)"
check "...second miss: still retrying" has "$out" "unscorable=0 retry=1"
out="$(CLAUDE_MOCK=1 py scripts/newsclassify.py 2>&1)"
check "...third miss: marked unscorable" has "$out" "unscorable=1 retry=0"
check "...with the reason and attempt count recorded" has "$(grep 62600098 "$sigf")" 'missing from response (after 3 attempts)'
check "...and its retry counter is cleared" bash -c "! grep -q 62600098 memory/news/state.json"
# alert budget + held-symbol bear rule
before="$(wc -l < "$W/webhook.log")"
printf '{"id":62600097,"ts_news":"%s","ts_updated":"%s","ts_ingest":"%s","source":"benzinga","url":"u","headline":"Regulators Open Probe Into Walmart Pricing Practices","summary":"","symbols":["WMT"],"tickers":[{"ticker":"WMT","asset":"stock"}],"ticker":"WMT","asset":"stock","benchmark":"SPY","px":null,"status":"raw"}\n{"id":62600096,"ts_news":"%s","ts_updated":"%s","ts_ingest":"%s","source":"benzinga","url":"u","headline":"Microsoft To Acquire Cloud Security Startup","summary":"","symbols":["MSFT"],"tickers":[{"ticker":"MSFT","asset":"stock"}],"ticker":"MSFT","asset":"stock","benchmark":"SPY","px":null,"status":"raw"}\n' "$NOWISO" "$NOWISO" "$NOWISO" "$NOWISO" "$NOWISO" "$NOWISO" >> "$raw"
py -c "
import json; s=json.load(open('memory/STATE.json')) if __import__('os').path.exists('memory/STATE.json') else {}
s['positions']={'WMT':1.0}; json.dump(s, open('memory/STATE.json','w'))"
out="$(CLAUDE_MOCK=1 ALERT_BUDGET=1 py scripts/newsclassify.py 2>&1)"
check "held-symbol bear alerts even when the daily budget is spent" test "$(( $(wc -l < "$W/webhook.log") - before ))" -eq 1
check "...and the MSFT deal (0.9 m3) was held back by the budget" has "$out" "alerts=1"
check "the held-position alert is flagged" has "$(tail -n 1 "$W/webhook.log")" "HELD POSITION"
out="$(bash scripts/newsfeed.sh --since 24 2>&1)"; echo "$out" | head -n 4
check "newsfeed lists open signals" has "$out" "| NVDA | bull | 2 | 0.85 | guidance |"
check "newsfeed filters by symbol" has "$(bash scripts/newsfeed.sh --since 24 --symbols SPY)" "1 signals for SPY"

echo "== news sleeve: scorer"
# slot rules are pure functions of the calendar: Friday 15:00 ET -> Monday 10:12; Tuesday 11:00 -> 13:07 same day
out="$(py scripts/newsscore.py --slot-of 2026-11-06T20:00:00Z SPY)"      # Fri 15:00 EST
check "Friday afternoon headline -> Monday 10:12 ET routine slot" has "$out" "routine_slot=2026-11-09T15:12:00Z"
check "...crypto 15m slot is the next quarter hour >= +15 min" has "$out" "crypto_15m=2026-11-06T20:15:00Z"
out="$(py scripts/newsscore.py --slot-of 2026-11-10T16:00:00Z NVDA)"     # Tue 11:00 EST
check "Tuesday 11:00 ET headline -> 13:07 same day" has "$out" "routine_slot=2026-11-10T18:07:00Z"
out="$(py scripts/newsscore.py --slot-of 2026-11-10T14:30:00Z NVDA)"     # Tue 09:30 EST
check "Tuesday 09:30 ET headline -> 10:12 same day" has "$out" "routine_slot=2026-11-10T15:12:00Z"
# backdate the three mock signals 8 trading days so every horizon resolves against the flat mock prices
py - <<'PYEOF'
import json, sys, datetime as d
sys.path.insert(0, 'scripts'); import tlib, newslib
rows = newslib.recent_rows('signals', 2)
old = tlib.utc_now() - d.timedelta(days=12)
old = old.replace(hour=15, minute=0, second=0, microsecond=0)   # 10:00/11:00 ET on a weekday or earlier
while tlib.to_et(old).weekday() >= 5:
    old -= d.timedelta(days=1)
for r in rows:
    if r.get('status') == 'open':
        r['ts_news'] = tlib.iso(old)
newslib.rewrite_jsonl(newslib.month_file(tlib.et_today(), 'signals'), rows)
PYEOF
out="$(py scripts/newsscore.py 2>&1)"; echo "   $out"
check "scorer resolves the backdated signals" has "$out" "NEWSSCORE ok touched=5 changed=5 scored_total=5"
check "scorecard json + md written" bash -c 'test -f memory/news/scorecard.json && test -f memory/NEWS-SCORECARD.md'
check "gate is NOT MET with a tiny sample (and says why)" has "$out" "gate=NOT MET (only .* weeks scanned; only 5 of 150"
check "stock bull: net_excess = ret - SPY ret - 0.10% (benchmark and cost applied)" bash -c "grep '\"id\":62600001,' '$sigf' | $PY -c '
import json,sys; s=json.loads(sys.stdin.read()); o=s[\"outcomes\"][\"routine\"][\"d3\"]
ok = abs(o[\"excess\"]-(o[\"ret\"]-o[\"bench\"]))<2e-6 and abs(o[\"net_excess\"]-(o[\"excess\"]-0.001))<2e-6 and o[\"bench\"]!=0
sys.exit(0 if ok else 1)'"
check "flat crypto prices: bear net excess equals minus the 0.60% crypto cost" bash -c "grep 62600002 '$sigf' | $PY -c 'import json,sys; s=json.loads(sys.stdin.read()); sys.exit(0 if abs(s[\"outcomes\"][\"routine\"][\"d3\"][\"net_excess\"] + 0.006) < 1e-9 else 1)'"
check "stock bear: net_excess = -(excess) - cost (sign convention)" bash -c "grep 62600004 '$sigf' | $PY -c '
import json,sys; s=json.loads(sys.stdin.read()); o=s[\"outcomes\"][\"routine\"][\"d3\"]
sys.exit(0 if abs(o[\"net_excess\"]-(-o[\"excess\"]-0.001))<1e-6 else 1)'"
check "h1 diagnostic recorded for an in-hours stock headline" has "$(grep 62600001 "$sigf")" '"h1":{'
check "SPY as ticker has no benchmark (bench 0)" bash -c "grep 62600004 '$sigf' | grep -q '\"bench\":0.0'"
check "crypto signal also has the 15-minute lane entry" has "$(grep 62600002 "$sigf")" '"crypto-15m":{'
check "entry slot recorded at a routine time" bash -c "grep 62600001 '$sigf' | grep -qE '\"routine\":\{[^}]*\"ts\":\"[0-9T:-]*(15:12|18:07|14:12|17:07):00Z'"
out="$(py scripts/newsscore.py --explain 62600001 2>&1)"
check "--explain prints the bars used" has "$out" "routine d3: NVDA"
check "memtail reads the scorecard entry" has "$(bash scripts/memtail.sh memory/NEWS-SCORECARD.md 1)" "GATE: NOT MET"
out="$(py scripts/newsscore.py 2>&1)"
check "re-run is idempotent (nothing changes)" has "$out" "touched=0 changed=0"
echo "== news sleeve: dashboard"
out="$(py scripts/dashboard.py --check 2>&1)"; echo "   $out"
check "dashboard data builds and validates" has "$out" "DASHBOARD ok"
check "...with the mock EOD snapshot and the mock signals" has "$out" "eod_days=1 .*signals=7"
out="$(py scripts/dashboard.py --out "$W/_site" 2>&1)"
check "dashboard site built" has "$out" "DASHBOARD built"
check "site has index, app, style, data" bash -c "test -f '$W/_site/index.html' && test -f '$W/_site/app.js' && test -f '$W/_site/style.css' && test -f '$W/_site/data.json'"
check "data.json carries equity series, cadence and news feed" "$PY" -c "
import json,sys; d=json.load(open(sys.argv[1]))
assert d['account']['series']['dates'] and d['cadence'] and d['news']['feed'] and 'gate' in d['news']['scorecard']" "$W/_site/data.json"
check "data.json contains no API keys (key formats, not the word)" bash -c "! grep -qE 'APCA-API|sk-ant-[A-Za-z0-9_-]{8}|PK[A-Z0-9]{18}|https://discord(app)?\.com/api/webhooks' '$W/_site/data.json'"
rm -rf memory/news memory/NEWS-SCORECARD.md

echo "== SIP refused -> IEX fallback"
kill $MOCK_PID 2>/dev/null
sleep 0.5
MOCK_SIP_403=1 "$PY" tests/mock_alpaca.py "$PORT" &
MOCK_PID=$!
sleep 1.5
out="$(py scripts/screen.py watchlist --equity 2000 2>&1)"
check "watchlist falls back to IEX and skips G2" has "$out" "feed iex"

echo "== bear market -> regime risk-off, core target = core_riskoff_target"
kill $MOCK_PID 2>/dev/null
sleep 0.5
MOCK_BEAR=1 "$PY" tests/mock_alpaca.py "$PORT" &
MOCK_PID=$!
sleep 1.5
out="$(py scripts/ks.py 2>&1)"
check "KS-8 blocks orders when holdings vanish (mock restarted, state kept)" has "$out" "CORE_ACTION=BLOCKED (KS-8)"
rm -f memory/STATE.json                     # now simulate a fresh, empty account
out="$(py scripts/ks.py 2>&1)"; grep -E '^REGIME|^CORE' <<<"$out"
check "regime risk-off in a downtrend" has "$out" "REGIME risk-off"
check "core target drops to the risk-off target (50%)" has "$out" "target 50.0% (risk-off)"
check "core buys only up to 50% in risk-off" has "$out" "CORE_ACTION=BUY 1[12] SPYM"
printf '\n## %s — Pre-market Research (offline test 2)\nCANDIDATE: KO ref=70.00 stop_pct=7.0 sector=XLP g6=PASS g7=PASS\nCANDIDATE: PM ref=160.00 stop_pct=7.0 sector=XLP g6=PASS g7=PASS\nCANDIDATE: WMT ref=103.00 stop_pct=7.0 sector=XLP g6=PASS g7=PASS\n' "$DATE" >> memory/RESEARCH-LOG.md
out="$(py scripts/ks.py --check KO PM WMT 2>&1)"
check "three same-sector candidates in one check: only two approved" test "$(grep -c 'VERDICT BUY' <<<"$out")" -eq 2
check "...the third is refused for sector/slot room" has "$(sed -n '/CHECK WMT/,$p' <<<"$out")" "VERDICT SKIP - fails G9"

echo "== calendar failure"
kill $MOCK_PID 2>/dev/null
sleep 0.5
MOCK_CAL_FAIL=1 "$PY" tests/mock_alpaca.py "$PORT" &
MOCK_PID=$!
sleep 1.5
out="$(bash scripts/preflight.sh market-open 2>&1)"
check "calendar failure -> exit 40, never a SKIPPED trading day" has "$out" "PREFLIGHT_EXIT=40"

echo
echo "offline: $pass passed, $fail failed"
((fail == 0))
