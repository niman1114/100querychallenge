-- S-019: receiptの売上金額が高い順にランクを付与（同額は同順位）し、先頭10件を表示
-- 1回目: RANK(amount) → エラー。RANK() のカッコは空にし、順序は OVER (ORDER BY ...) で指定する
SELECT customer_id, amount, 
RANK() OVER(ORDER BY amount DESC)AS rank
FROM receipt
ORDER BY rank
LIMIT 10
