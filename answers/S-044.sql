-- S-044: S-043の売上サマリ（性別を横持ち）を、年代・性別コード・売上金額の縦持ちに変換
-- 前提: sales_summary は S-043 の結果を CREATE TABLE sales_summary AS ... で保存したもの
-- 列ごとに SELECT を作り、固定値で性別コードを付けて UNION ALL で縦に積み重ねる
-- 1回目: unkown（つづり）、金額に gender_cd という名前・性別コードの列なし
-- 2回目: unkown（つづり）が残っていた
-- 補足: 問題の項目順は「年代、性別コード、売上金額」。ORDER BY は全体の最後に1回だけ効く
SELECT era, female AS amount, '01' AS gender_cd FROM sales_summary
UNION ALL
SELECT era, male AS amount, '00' AS gender_cd FROM sales_summary
UNION ALL
SELECT era, unknown AS amount, '99' AS gender_cd FROM sales_summary
ORDER BY era
