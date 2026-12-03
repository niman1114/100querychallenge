-- 復習 R-3: 店舗ごとに売上金額が一番高いレシート明細を表示（10件）
-- 1回目: WITH の名前（amount_rnk）と FROM の名前（amount_rank）が不一致
-- 構造（WITH で順位を付ける → 外側で rank = 1）は最初から正しかった
WITH amount_rnk AS(
SELECT store_cd, customer_id, amount, RANK() OVER(PARTITION BY store_cd ORDER BY amount DESC) AS rank
FROM receipt)
SELECT store_cd, customer_id, amount FROM amount_rnk
WHERE rank = 1
LIMIT 10
