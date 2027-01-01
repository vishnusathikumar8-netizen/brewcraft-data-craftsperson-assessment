# Brewcraft Coffee Co. — Data Craftsperson assessment
Local review build. Engine: SQLite (runnable anywhere; SQL kept portable, DuckDB/Postgres notes in docs).
Grain: fact_sales = one valid order line; join key = (source_system, order_id) — order_id alone collides across channels.
Rebuild: `python3 build.py` (loads raw CSVs unchanged, runs sql/01..04, exports outputs/, runs tests).
Power BI: see powerbi/ (DAX, RLS, model spec, mock). .pbix must be created in Power BI Desktop from spec.

## Results
Corrected FY26 Net Revenue ₹2,16,25,180 vs Marketing ₹1,40,30,048. See docs/CFO_memo.md.
Deliverables: outputs/data_quality_log.csv (Part A), sql/01-04 + tests/ (Part B), powerbi/ DAX+RLS+mock (Part C, .pbix to build in Desktop), docs/code_review_monthly_revenue.md + CFO_memo.md + AI_log.md (Part D).
