-- S-024: receiptの顧客IDごとに最も新しい売上年月日を求め、10件表示
-- 1回目: LIMIT 10 が抜けて8,307行出ていた
SELECT customer_id, MAX(sales_ymd) AS last_day FROM receipt
GROUP BY customer_id LIMIT 10
