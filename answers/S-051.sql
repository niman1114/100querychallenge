-- S-051: receiptの売上エポック秒を日付型に変換し、「日」を0埋め2桁で取り出してレシート番号・サブ番号とともに10件表示
-- TO_CHAR(日時, 'DD') で0埋め2桁の文字列
-- 1回目: AS day の後のカンマ抜け（S-050と同じ）、FROM receipt が抜けていた
SELECT TO_CHAR(TO_TIMESTAMP(sales_epoch), 'DD') AS day,
receipt_no,
receipt_sub_no
FROM receipt
LIMIT 10
