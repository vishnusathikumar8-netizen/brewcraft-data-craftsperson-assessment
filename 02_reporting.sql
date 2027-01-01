-- Reporting star schema. fact_sales grain: one valid order line. fact_refunds: one valid return.
DROP TABLE IF EXISTS dim_date; DROP TABLE IF EXISTS dim_region; DROP TABLE IF EXISTS dim_customer;
DROP TABLE IF EXISTS dim_product; DROP TABLE IF EXISTS fact_sales; DROP TABLE IF EXISTS fact_refunds;

CREATE TABLE dim_date AS
WITH RECURSIVE d(x) AS (SELECT '2024-04-01' UNION ALL SELECT date(x,'+1 day') FROM d WHERE x<'2026-03-31')
SELECT x date_key,CAST(strftime('%Y',x) AS INTEGER) calendar_year,CAST(strftime('%m',x) AS INTEGER) calendar_month,
 substr(x,1,7) year_month,
 CASE WHEN CAST(strftime('%m',x) AS INTEGER)>=4 THEN 'FY'||substr(CAST(CAST(strftime('%Y',x) AS INTEGER)+1 AS TEXT),3,2)
      ELSE 'FY'||substr(strftime('%Y',x),3,2) END fiscal_year,
 ((CAST(strftime('%m',x) AS INTEGER)+8)%12)+1 fiscal_month_no,
 'Q'||(((CAST(strftime('%m',x) AS INTEGER)+8)%12)/3+1) fiscal_quarter
FROM d;
CREATE TABLE dim_region(region TEXT PRIMARY KEY); INSERT INTO dim_region VALUES('India'),('UK'),('US');
CREATE TABLE dim_customer AS SELECT customer_id,full_name,email,country,signup_date,is_test,person_key FROM stg_customers
 UNION ALL SELECT 'UNKNOWN','Unknown (orphan customer ref)',NULL,NULL,NULL,0,'UNKNOWN';
CREATE TABLE dim_product AS SELECT * FROM stg_products;

-- as-of FX: latest rate_date <= transaction date (INR=1)
CREATE TABLE fact_sales AS
SELECT i.line_id,i.source_system channel_code,
 CASE i.source_system WHEN 'WEB' THEN 'Web' ELSE 'Marketplace' END channel,
 i.order_id,o.order_date date_key,o.region,o.customer_id,i.product_sku,
 i.quantity,i.unit_price,i.line_discount,o.currency,
 i.net_sales_local,
 CASE WHEN o.currency='INR' THEN 1.0 ELSE (SELECT f.rate_inr FROM stg_fx f
   WHERE f.from_currency=o.currency AND f.rate_date<=o.order_date ORDER BY f.rate_date DESC LIMIT 1) END fx_rate,
 i.net_sales_local*(CASE WHEN o.currency='INR' THEN 1.0 ELSE (SELECT f.rate_inr FROM stg_fx f
   WHERE f.from_currency=o.currency AND f.rate_date<=o.order_date ORDER BY f.rate_date DESC LIMIT 1) END) net_sales_inr,
 i.fix_flag
FROM stg_order_items i JOIN stg_orders o ON o.source_system=i.source_system AND o.order_id=i.order_id
WHERE o.is_valid=1;

CREATE TABLE fact_refunds AS
WITH line_val AS (SELECT source_system,order_id,product_sku,SUM(net_sales_local) v FROM stg_order_items GROUP BY 1,2,3)
SELECT r.return_id,r.source_system channel_code,CASE r.source_system WHEN 'WEB' THEN 'Web' ELSE 'Marketplace' END channel,
 r.order_id,r.return_date date_key,o.region,o.customer_id,r.product_sku,r.quantity,r.reason,r.currency,
 CASE WHEN lv.v>0 AND r.refund_raw>5*lv.v AND r.refund_raw<15*lv.v THEN r.refund_raw/10.0 ELSE r.refund_raw END refund_local,
 CASE WHEN r.currency='INR' THEN 1.0 ELSE (SELECT f.rate_inr FROM stg_fx f
   WHERE f.from_currency=r.currency AND f.rate_date<=r.return_date ORDER BY f.rate_date DESC LIMIT 1) END fx_rate,
 (CASE WHEN lv.v>0 AND r.refund_raw>5*lv.v AND r.refund_raw<15*lv.v THEN r.refund_raw/10.0 ELSE r.refund_raw END)*
 (CASE WHEN r.currency='INR' THEN 1.0 ELSE (SELECT f.rate_inr FROM stg_fx f
   WHERE f.from_currency=r.currency AND f.rate_date<=r.return_date ORDER BY f.rate_date DESC LIMIT 1) END) refund_inr,
 CASE WHEN lv.v>0 AND r.refund_raw>5*lv.v AND r.refund_raw<15*lv.v THEN 'refund_divided_10' END fix_flag
FROM stg_returns r
JOIN stg_orders o ON o.source_system=r.source_system AND o.order_id=r.order_id AND o.is_valid=1
LEFT JOIN line_val lv ON lv.source_system=r.source_system AND lv.order_id=r.order_id AND lv.product_sku=r.product_sku
WHERE r.return_date BETWEEN '2024-04-01' AND '2026-03-31';
