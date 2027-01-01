# AI log
| Where used | Kept | Corrected / checked |
|---|---|---|
|Profiling scripts (Python) over every CSV/XLSX|Duplicate/status/FX/price-ratio checks|Verified counts by independent SQL in DQ log; caught AI initially missing marketplace pence headers and 10x refunds — found via header-vs-line and refund-vs-line reconciliation|
|SQL staging/reporting draft|CTE dedupe, as-of FX, star schema|Ran build + 10 tests; fixed targets header-row bug and bridge tie-out; checked FY totals monthly vs yearly|
|DAX/RLS/memo drafting|Measure definitions, memo structure|Every number traced to outputs/*.csv; Marketing literal query run (~Rs7.85L) to prove dashboard divergence; .pbix not fabricated — spec + mock instead|
