# Memo to CFO — Brewcraft FY26 revenue (1 page)
**Corrected FY26 Net Revenue: ₹2,16,25,180** (Net Sales ₹2,27,56,171 − Refunds ₹11,30,992), not Marketing's ₹1,40,30,048. Confidence: **high on direction and ±~1% on total** — every line reconciles to headers after documented fixes; residual uncertainty is 30 imputed prices, 10 out-of-range dated orders excluded, and orphan customers kept.

## 1. Targets (revised US Q4 applied; targets ₹ lakhs→INR)
| Region | FY26 Net Revenue | Target | Attainment |
|---|---:|---:|---:|
| India | ₹1,20,09,312 | ₹1,12,25,000 | **107.0%** |
| UK | ₹58,46,339 | ₹64,75,000 | 90.3% |
| US | ₹37,69,528 | ₹47,00,000 | 80.2% |
| **Total** | **₹2,16,25,180** | **₹2,24,00,000** | **96.5%** |

## 2. Growth FY26 vs FY25 (₹1,93,98,367 → ₹2,16,25,180, **+11.5%**; orders 4,864→5,463)
India **+33.7%** (₹89.84L→₹120.09L) drives all growth; UK −0.6% (₹58.78L→₹58.46L); US **−16.9%** (₹45.37L→₹37.70L, orders 1,127→837). Channel: Marketplace **+54.7%** (₹37.77L→₹58.43L, India marketplace orders 759→1,310) vs Web +7.4%. Driver is India marketplace volume, not price: India AOV broadly flat (~₹3,650–3,730 web); US decline is order volume, partly offset by higher AOV/return rate.

## 3. Returns — yes, Equipment, one product, from Oct-2025
Equipment return rate **7.5%** of net sales vs 2.4–3.1% other categories. **Burr Grinder Pro (BC-EQ-03): 11.5%** (₹3,11,156 refunds / ₹26,97,703 sales, 24 of 205 units). 14 returns Oct–Dec 2025 are coded "Defective – burr misalignment" costing **₹1,85,757** — a batch/quality issue starting Oct-2025, not chronic. French Press (8.9%) is second but spread over time/reasons. Action: quarantine/inspect grinder batch sold autumn 2025, supplier claim.

## 4. Why Marketing differs (₹1,40,30,048 → ₹2,16,25,180; bridge in outputs/reconciliation_bridge.csv)
1. **Marketplace omitted entirely:** +₹58,42,816.
2. **No FX conversion + exact-'Delivered' filter:** GBP/USD summed as rupees and Shipped/Returned/status variants dropped; net of refunds/shipping/test/duplicates this block is +₹17,52,316 to reach corrected Web ₹1,57,82,364.
3. Their query also cannot reproduce their number: run literally it returns ~₹7.85L (returns join + `reason<>'Changed mind'` keeps only orders with non-changed-mind returns, fan-out multiplies order_total by lines×returns, region is customer country not shipping country, UTC months, shipping included, duplicates/test included). Dashboard and query have diverged — retire both.

**Ask:** approve Finance definitions as single source, fix grinder batch, investigate US order decline. Assumptions/decisions: docs/assumptions.md; full DQ log: outputs/data_quality_log.csv.
