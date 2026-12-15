-- S-043: receiptとcustomerを結合し、年代（10歳刻み）×性別の売上合計をクロス集計（縦:年代、横:女性/男性/不明）
-- ステップ1: INNER JOIN で年齢・性別を付ける（非会員は customer にいないので INNER で除外）
-- ステップ2: 年代 = FLOOR(age / 10) * 10
-- ステップ3: 年代だけで GROUP BY し、SUM(CASE WHEN 性別 = '1' THEN 金額 ELSE 0 END) で横に並べる
-- つまずいた点:
--   GROUP BY なし → エラー
--   LEFT JOIN だと非会員が NULL の年代・性別で残る → INNER JOIN
--   AS gender が customer の gender 列と同名 → GROUP BY で表の列が優先されエラー。名前を変えた
--   gender_cd は文字列なので '1' のように引用符が必要（S-038と同じ）
WITH era_gender AS(
SELECT FLOOR(customer.age / 10) * 10 AS era, customer.gender_cd AS grp_gender, SUM(amount) AS sum_amount
FROM receipt
INNER JOIN customer ON receipt.customer_id = customer.customer_id
GROUP BY era, grp_gender
)

SELECT
era,
SUM(
CASE WHEN grp_gender = '1' 
THEN sum_amount
ELSE 0
END) AS female,
SUM(
CASE WHEN grp_gender = '0'
THEN sum_amount
ELSE 0
END) AS male,
SUM(
CASE WHEN grp_gender = '9'
THEN sum_amount
ELSE 0
END) AS unknown

FROM era_gender
GROUP BY era
ORDER BY era ASC
