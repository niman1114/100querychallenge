-- S-031: receiptの店舗コードごとに売上金額の標準偏差を計算し、降順で5件表示
-- STDDEV_SAMP は標本標準偏差。模範解答は STDDEV_POP（母標準偏差）。並び順は同じ
SELECT store_cd, STDDEV_SAMP(amount) AS am
FROM receipt
GROUP BY store_cd
ORDER BY am DESC
LIMIT 5
