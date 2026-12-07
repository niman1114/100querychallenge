-- S-033: receiptの店舗コードごとに売上金額の平均を計算し、330以上のものを抽出
-- 1回目: HAVING avg_amount → エラー（HAVING では AS の名前は使えない）
-- 2回目: HAVING amount → エラー（集計後は1件ずつの amount は使えない）
-- 3回目: HAVING に集計関数 AVG(amount) をそのまま書いて正解
SELECT store_cd, AVG(amount) AS avg_amount FROM receipt
GROUP BY store_cd
HAVING AVG(amount) >= 330
