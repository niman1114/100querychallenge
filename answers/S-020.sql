-- S-020: receiptの売上金額が高い順にランクを付与（同額でも別順位）し、先頭10件を表示
-- 1回目: RANK() のまま OVER に customer_id を足した → 同額・同ID（ZZ000000000000）でまだ同順位
-- 2回目: ROW_NUMBER() に変えて正解（同点でも連番を振る）
SELECT customer_id, amount, 
ROW_NUMBER() OVER(ORDER BY amount DESC)AS rank
FROM receipt
ORDER BY rank
LIMIT 10
