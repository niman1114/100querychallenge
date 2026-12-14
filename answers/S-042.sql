-- S-042: 日付ごとの売上合計に、前回・前々回・3回前の売上日とその売上を横に並べる、10件表示
-- LAG(列, n) で n 個前の行の値。日付も金額も毎回 OVER (ORDER BY ...) が必要
-- 1回目: カンマ抜け2か所・余分なカンマ1か所、日付の LAG に OVER なし、数字で始まる列名（2つ前…）
WITH ymd_amount AS(
SELECT sales_ymd, SUM(amount) AS sum_amount FROM receipt
GROUP BY sales_ymd
)

SELECT 
sales_ymd, 
sum_amount, 
LAG(sales_ymd) OVER(ORDER BY sales_ymd) AS 一つ前の日,
LAG(sum_amount)OVER(ORDER BY sales_ymd) AS 一つ前のamount,
LAG(sales_ymd, 2) OVER(ORDER BY sales_ymd)  AS 二つ前の日,
LAG(sum_amount, 2)OVER(ORDER BY sales_ymd) AS 二つ前のamount,
LAG(sales_ymd, 3) OVER(ORDER BY sales_ymd)  AS 三つ前の日,
LAG(sum_amount, 3)OVER(ORDER BY sales_ymd) AS 三つ前のamount
FROM ymd_amount
LIMIT 10
