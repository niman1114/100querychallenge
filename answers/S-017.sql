-- S-017: customerを生年月日で高齢順（＝生年月日が古い順＝昇順）に並べ、全項目を10件表示
SELECT * FROM customer
ORDER BY birth_day ASC
LIMIT 10
