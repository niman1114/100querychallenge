-- S-041: 日付ごとに売上金額を集計し、前回売上があった日からの増減を計算、10件表示
-- 1つ前の行の値は LAG(列) OVER (ORDER BY 並び順) で取れる（ウィンドウ関数）
-- 1回目: LIMIT 10 が抜けていた
-- 補足: WITH の中の ORDER BY は不要（並び順は OVER の中と外側の ORDER BY で決まる）
WITH ymd_amount AS(
SELECT sales_ymd, SUM(amount) AS sum_amount FROM receipt
GROUP BY sales_ymd
ORDER BY sales_ymd ASC
)

SELECT sales_ymd, sum_amount, LAG(sum_amount)OVER(ORDER BY sales_ymd) AS 前の日のamount, sum_amount - LAG(sum_amount)OVER(ORDER BY sales_ymd) AS 増減
FROM ymd_amount
LIMIT 10
