-- S-048: receiptの売上エポック秒（UNIX秒）を日付型に変換し、レシート番号・サブ番号とともに10件表示
-- UNIX秒 → 日時は TO_TIMESTAMP（計算が必要なので :: だけでは不可）。日時 → 日付は CAST(... AS DATE) / ::date
-- 1回目: TO_TIMESTAMP だけで時刻付きの日時型のままだった
SELECT CAST(TO_TIMESTAMP(sales_epoch) AS DATE) AS date_sales, receipt_no, receipt_sub_no
FROM receipt
LIMIT 10
