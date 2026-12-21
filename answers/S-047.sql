-- S-047: receiptの売上日（YYYYMMDD形式の数値）を日付型に変換し、レシート番号・サブ番号とともに10件表示
-- 数値は TO_DATE に直接渡せないので、先に ::text で文字列にしてから TO_DATE
-- 1回目: TO_VARCHAR（Snowflakeの関数。PostgreSQLにはない）→ ::text（CAST(... AS text) でも可）
SELECT TO_DATE(sales_ymd::text, 'YYYYMMDD') AS sales_date, receipt_no, receipt_sub_no
FROM receipt
LIMIT 10
