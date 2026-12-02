-- S-029: receiptの店舗コードごとに商品コードの最頻値を求め、10件表示
-- 2日がかり。考え方は2段階:
--   1段階目: 店×商品ごとに件数を数える（GROUP BY store_cd, product_cd）
--   2段階目: 店ごとに件数の多い順で順位を付け（RANK() OVER (PARTITION BY store_cd ...)）、1位だけ残す
-- つまずいた点:
--   MAX(COUNT(...)) → 集計関数は入れ子にできない
--   HAVING MAX(product_cd) → HAVING には条件を書く
--   同じ SELECT 内で付けた名前（cnt, rnk）は OVER や WHERE で使えない → WITH で段階を分ける
--   WHERE は FROM の後に書く。rnk を持つのは順位を付けた方の表
-- 別解: MODE() WITHIN GROUP (ORDER BY product_cd)（短いが、同数1位が複数あっても1つしか返さない）
WITH product_cnt AS (
    SELECT store_cd, product_cd, COUNT(product_cd) AS cnt
    FROM receipt
    GROUP BY store_cd, product_cd
),
product_rank AS (
    SELECT store_cd, product_cd, cnt,
           RANK() OVER (PARTITION BY store_cd ORDER BY cnt DESC) AS rnk
    FROM product_cnt
)
SELECT store_cd, product_cd, cnt
FROM product_rank
WHERE rnk = 1
LIMIT 10
