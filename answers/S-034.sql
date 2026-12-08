-- S-034: 非会員（Zで始まる顧客ID）を除き、顧客ごとの売上合計の平均を求める
-- 1回目: 列名のつづり誤り（sum_acount）。構造は最初から正しかった
-- WITH で「顧客ごとの合計」→ 外側で「その平均」の2段階
-- 注意: sum は関数名（SUM）と同じなので、WITH の名前には customer_sum などが無難
WITH sum AS (
SELECT customer_id, SUM(AMOUNT) AS sum_amount FROM receipt
WHERE customer_id NOT LIKE 'Z%'
GROUP BY customer_id
)

SELECT AVG(sum_amount) FROM sum
