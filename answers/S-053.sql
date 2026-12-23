-- S-053: 郵便番号の先頭3桁が100〜209（東京）を1、それ以外を0に二値化し、売上実績のある顧客数を二値ごとにカウント
-- LEFT(postal_cd, 3) で先頭3文字 → CAST で整数 → BETWEEN。receipt と INNER JOIN し、COUNT(DISTINCT customer_id)
-- 1回目: CASE の WHEN 抜け、COUNT(num_post.customer_id) と GROUP BY n_post で表名と列名が逆、
--        COUNT に DISTINCT がなく明細の行数になる、LEFT JOIN だと customer にいない顧客の NULL グループができる
-- WHERE receipt.amount > 0 はなくても同じ結果
WITH n_post AS(
SELECT 
CASE 
WHEN CAST(LEFT(postal_cd, 3)  AS INTEGER) BETWEEN 100 AND 209
THEN 1
ELSE 0
END AS num_post,
customer_id
FROM customer
)

SELECT n_post.num_post, COUNT(DISTINCT(n_post.customer_id))
FROM receipt
INNER JOIN n_post ON receipt.customer_id = n_post.customer_id
WHERE receipt.amount > 0
GROUP BY num_post
