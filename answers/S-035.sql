-- S-035: 非会員を除き、顧客ごとの売上合計が全顧客の平均以上の顧客を10件表示
-- 1回目: 平均の列に名前なし、不要な GROUP BY/HAVING、表の名前どうしを比較
-- 2回目: => （正しくは >=）、表の名前 sum を比較していた（正しくは列 sum_amount）
-- 3回目: 正解。WITH を2つ作り、FROM に2つの表を並べて比較（平均の表は1行なので全行に付く）
-- 別解: WHERE sum_amount >= (SELECT AVG(sum_amount) FROM sum)  ← サブクエリ
WITH sum AS (
SELECT customer_id, SUM(AMOUNT) AS sum_amount FROM receipt
WHERE customer_id NOT LIKE 'Z%'
GROUP BY customer_id
),

avg_amount AS(
SELECT AVG(sum_amount) AS avg FROM sum
)

SELECT sum.customer_id, sum_amount FROM avg_amount, sum
WHERE sum_amount >= avg 
LIMIT 10
