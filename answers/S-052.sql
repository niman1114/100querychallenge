-- S-052: 顧客ごとの売上金額合計を、2,000円以下=0、2,000円超=1 に二値化（Z始まりの非会員は除外）して10件表示
-- WITH で顧客ごとに合計 → 外側で CASE WHEN により 0/1
-- 1回目: CASE の書き方（WHEN 抜け、中のカンマ、AS を中に書いた、END 抜け）、
--        CTE名 tortal/total の不一致、cutomer_id、sum_amount 列と LIMIT 10 の抜け
-- 2つ目の WHEN は ELSE 1 でも同じ（sum_amount が NULL にならないため）
WITH total_amount AS(
SELECT customer_id, SUM(amount) AS sum_amount
FROM receipt
GROUP BY customer_id
)
SELECT 
customer_id, 
sum_amount,
CASE
WHEN sum_amount <= 2000 THEN 0 
WHEN sum_amount > 2000 THEN 1
END AS niti
FROM total_amount
WHERE customer_id NOT LIKE 'Z%'
LIMIT 10
