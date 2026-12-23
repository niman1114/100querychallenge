-- S-054: 住所の都道府県ごとにコード値（埼玉県11、千葉県12、東京都13、神奈川県14）を作成し、顧客ID・住所とともに10件表示
-- CASE WHEN address LIKE '○○%' THEN コード
-- 1回目: WHEN '埼玉県%' → 「何が」「どう比べるか」がなく、boolean として読めないエラー
-- 2回目: address IN '埼玉県%' → IN は一覧との完全一致用（カッコも必要）。% が効くのは LIKE だけ
-- 別解: LEFT(address, 3) = '埼玉県' など（神奈川県は 4 文字なので注意）
SELECT
CASE
WHEN address LIKE '埼玉県%' THEN 11
WHEN address LIKE '千葉県%' THEN 12
WHEN address LIKE '東京都%' THEN 13
WHEN address LIKE '神奈川県%' THEN 14
END AS prec_cd,
customer_id,
address
FROM customer
LIMIT 10
