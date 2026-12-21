-- S-049: receiptの売上エポック秒を日付型に変換し、「年」だけ取り出してレシート番号・サブ番号とともに10件表示
-- 年の取り出しは EXTRACT(YEAR FROM 日付)。別解: TO_CHAR(日付, 'YYYY')（こちらは文字列になる）
-- 1回目: DATE_TRUNC('MONTH', ...)（閉じカッコ不足、MONTH でなく YEAR、DATE_TRUNC は切り捨てで年の数字にならない）
-- 2回目: CAST(... AS YEAR) → YEAR という型はない
-- 3回目: EXTRACT の閉じカッコ不足
SELECT EXTRACT(YEAR FROM CAST(TO_TIMESTAMP(sales_epoch) AS DATE)) AS sales_year, receipt_no, receipt_sub_no
FROM receipt
LIMIT 10
