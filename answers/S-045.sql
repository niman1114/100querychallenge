-- S-045: customerの生年月日（日付型）をYYYYMMDD形式の文字列に変換し、顧客IDとともに10件表示
-- 日付 → 文字列は TO_CHAR(日付, '書式')
SELECT customer_id, TO_CHAR(birth_day, 'YYYYMMDD') FROM customer
LIMIT 10
