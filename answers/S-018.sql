-- S-018: customerを生年月日で若い順（＝生年月日が新しい順＝降順）に並べ、全項目を10件表示
SELECT * FROM customer
ORDER BY birth_day DESC
LIMIT 10
