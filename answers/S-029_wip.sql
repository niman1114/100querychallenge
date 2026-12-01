-- S-029（途中）: receiptの店舗コードごとに商品コードの最頻値を求め、10件表示
-- 1回目: MAX(COUNT(...)) → 集計関数は入れ子にできない
-- 2回目: HAVING MAX(product_cd) → HAVING には条件を書く
-- 3回目: SELECT に product_cd がなかった
-- ここまで: 1段階目（店×商品ごとの件数）が完成
-- 次回: 2段階目 = WITH で1段階目に名前を付け、RANK() OVER (PARTITION BY store_cd ORDER BY cnt DESC) で店ごとの順位を付け、1位だけ残す
SELECT store_cd, product_cd, COUNT(product_cd) AS cnt
FROM receipt
GROUP BY store_cd, product_cd
LIMIT 10
