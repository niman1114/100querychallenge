-- S-028: receiptの店舗コードごとに売上金額の中央値を計算し、降順でTOP5を表示
-- PostgreSQLに MEDIAN はないので PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY 列) を使う
-- 1回目: ORDER BY amount → エラー（集計後は元の amount は使えない）。中央値の列で並べる
SELECT store_cd, PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY amount) AS median_val
FROM receipt
GROUP BY store_cd
ORDER BY median_val DESC
LIMIT 5
