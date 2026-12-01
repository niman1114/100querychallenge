-- S-027: receiptの店舗コードごとに売上金額の平均を計算し、降順でTOP5を表示
-- 1回目: GROUP BY と LIMIT 5 が抜けていた
-- 2回目: GROUP BY store_id（列名の誤り、正しくは store_cd）
SELECT store_cd, AVG(amount) AS avg_amount
FROM receipt
GROUP BY store_cd
ORDER BY avg_amount DESC
LIMIT 5
