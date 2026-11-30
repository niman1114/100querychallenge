-- S-025: receiptの顧客IDごとに最も古い売上年月日を求め、10件表示
-- 1回目: SELECT に customer_id がなく、誰の日付か分からなかった
SELECT customer_id, MIN(sales_ymd) AS sales_ymd FROM receipt
GROUP BY customer_id LIMIT 10
