-- S-046: customerの申し込み日（YYYYMMDD形式の文字列）を日付型に変換し、顧客IDとともに10件表示
-- 文字列 → 日付は TO_DATE(文字列, '元の文字列の書式')
-- 1回目: dateFROM（スペース抜け）、書式 'YYYY-MM-DD'（元はハイフンなし → 'YYYYMMDD'）
-- TO_CHAR の書式は「変換後の形」、TO_DATE の書式は「変換前の形」
SELECT customer_id, TO_DATE(application_date, 'YYYYMMDD')  AS date FROM customer
LIMIT 10
