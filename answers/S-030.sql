-- S-030: receiptの店舗コードごとに売上金額の分散を計算し、降順で5件表示
-- 1回目: VAL_SAMP（つづり誤り）、GROUP BY なし、降順なし
-- 2回目: ORDER BY amount → 集計後は集計結果の列で並べる。LIMIT 5 なし
-- VAR_SAMP は標本分散（n-1で割る）。模範解答は VAR_POP（母分散、nで割る）。並び順は同じ
SELECT store_cd, VAR_SAMP(amount) AS var_amount
 FROM receipt
GROUP BY store_cd
ORDER BY var_amount DESC
LIMIT 5
