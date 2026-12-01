-- S-026: receiptの顧客IDごとに最新・最古の売上年月日を求め、両者が異なるデータを10件表示
-- 1回目: GROUP BY と「異なる」の条件が抜けていた
-- 2回目: HAVING max <> min → エラー（HAVING ではエイリアスが使えない）
-- 3回目: HAVING に集計関数をそのまま書いて正解
SELECT customer_id, MAX(sales_ymd) AS max, MIN(sales_ymd) AS min
FROM receipt
GROUP BY customer_id
HAVING  MAX(sales_ymd)  <> MIN(sales_ymd)
LIMIT 10
