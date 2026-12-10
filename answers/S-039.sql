-- S-039: 売上日数の上位20人と、売上金額合計の上位20人を、それぞれ作って完全外部結合（非会員除外）
-- 1回目: OUTER JOIN（FULL が必要）、cutomer_id（つづり）、COUNT(sales_ymd) は行数で日数ではない
-- 2回目: COUNT(DISTINCT sales_ymd) で日数に直し、FULL OUTER JOIN で正解
-- 注意: 同数20位が複数いると、LIMIT 20 でどれが入るかはたまたま決まる
WITH sales_cnt AS(
SELECT customer_id, COUNT(DISTINCT(sales_ymd)) AS ymd_cnt FROM receipt
WHERE customer_id NOT LIKE 'Z%'
GROUP BY customer_id
ORDER BY ymd_cnt DESC 
LIMIT 20
),

sales_amount AS (
SELECT customer_id, SUM(amount) AS total_amount FROM receipt
WHERE customer_id NOT LIKE 'Z%'
GROUP BY customer_id
ORDER BY total_amount DESC 
LIMIT 20
)

SELECT * 
FROM sales_cnt
FULL OUTER JOIN sales_amount ON sales_cnt.customer_id = sales_amount.customer_id
