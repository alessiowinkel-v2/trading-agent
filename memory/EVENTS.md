# Events — the ONLY timing blocks

On these dates no NEW satellite entries are placed (gate G10). Nothing else is ever a timing block (see TRADING-STRATEGY.md). Core orders and exits are never blocked.
Update from the official calendars. When fewer than 8 weeks of dates remain, the Friday review adds the next ones with `python3 scripts/rules.py event add <DATE> <FOMC|CPI|NFP> --source "<url>"`. The agent only ever adds FOMC/CPI/NFP dates; removing a date or adding another kind of event is the user's.

- FOMC: decision day (2nd day of the meeting) — federalreserve.gov/monetarypolicy/fomccalendars.htm. 2027 dates are tentative until confirmed at the preceding meeting.
- CPI: bls.gov/schedule/news_release/cpi.htm
- NFP (Employment Situation): bls.gov/schedule/news_release/empsit.htm

Seeded 2026-10-27. Covers through 2027-12-10.

| Date | Event | Note |
|------|-------|------|
| 2026-10-28 | FOMC | Oct 27-28 meeting |
| 2026-11-06 | NFP | October report |
| 2026-11-10 | CPI | October CPI |
| 2026-12-04 | NFP | November report |
| 2026-12-09 | FOMC | Dec 8-9 meeting |
| 2026-12-10 | CPI | November CPI |
| 2027-01-08 | NFP | December report |
| 2027-01-13 | CPI | December CPI |
| 2027-01-27 | FOMC | Jan 26-27 (tentative) |
| 2027-02-05 | NFP | January report |
| 2027-02-11 | CPI | January CPI |
| 2027-03-05 | NFP | February report |
| 2027-03-10 | CPI | February CPI |
| 2027-03-17 | FOMC | Mar 16-17 (tentative) |
| 2027-04-02 | NFP | March report |
| 2027-04-13 | CPI | March CPI |
| 2027-04-28 | FOMC | Apr 27-28 (tentative) |
| 2027-05-07 | NFP | April report |
| 2027-05-12 | CPI | April CPI |
| 2027-06-04 | NFP | May report |
| 2027-06-09 | FOMC | Jun 8-9 (tentative) |
| 2027-06-10 | CPI | May CPI |
| 2027-07-02 | NFP | June report |
| 2027-07-14 | CPI | June CPI |
| 2027-07-28 | FOMC | Jul 27-28 (tentative) |
| 2027-08-06 | NFP | July report |
| 2027-08-11 | CPI | July CPI |
| 2027-09-03 | NFP | August report |
| 2027-09-14 | CPI | August CPI |
| 2027-09-15 | FOMC | Sep 14-15 (tentative) |
| 2027-10-08 | NFP | September report |
| 2027-10-14 | CPI | September CPI |
| 2027-10-27 | FOMC | Oct 26-27 (tentative) |
| 2027-11-05 | NFP | October report |
| 2027-11-10 | CPI | October CPI |
| 2027-12-03 | NFP | November report |
| 2027-12-08 | FOMC | Dec 7-8 (tentative) |
| 2027-12-10 | CPI | November CPI |
