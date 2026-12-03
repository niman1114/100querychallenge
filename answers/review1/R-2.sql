-- 復習 R-2: 非会員を除いて顧客ごとの売上合計を求め、合計10,000以上の顧客を多い順に10件
-- 非会員の除外は集計の前（WHERE）、合計での絞り込みは集計の後
-- WITH で段階を分け、外側の WHERE で絞り込んだ（正解）
-- 別解: WITH を使わず HAVING SUM(amount) >= 10000
WITH amount_sum AS (
SELECT customer_id, SUM(amount) AS amount_total FROM receipt
WHERE customer_id <> 'ZZ000000000000'
GROUP BY customer_id
)
SELECT customer_id, amount_total FROM amount_sum
WHERE amount_total >= 10000
ORDER BY amount_total DESC
LIMIT 10
