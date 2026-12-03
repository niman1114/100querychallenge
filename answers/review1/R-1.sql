-- 復習 R-1: customerから性別ごとの人数を数え、人数が多い順に表示
-- 1回目: DESC なし（少ない順になった）→ 自分で気づいて修正
-- ポイント: ORDER BY では AS の名前（cnt）が使える
SELECT gender, COUNT(*) AS cnt FROM customer
GROUP BY gender
ORDER BY cnt DESC
