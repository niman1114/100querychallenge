-- S-032: receiptの売上金額について、25%刻みでパーセンタイル値を求める
-- 1回目: PERCENTILE（関数名誤り）、OVER を使った（集計関数なので WITHIN GROUP）、PERTITION 等
-- 2回目: 最後の列の後ろに余分なカンマ
-- 3回目: 正解。集計関数は1つの SELECT にカンマで並べられる
SELECT 
PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY amount) AS p1_amount,
PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY amount) AS p2_amount,
PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY amount) AS p3_amount,
PERCENTILE_CONT(1) WITHIN GROUP (ORDER BY amount) AS p4_amount
FROM receipt
