-- S-023: receiptを店舗コードごとに、売上金額と売上数量を合計
SELECT store_cd, SUM(amount),SUM(quantity) FROM receipt
GROUP BY store_cd
