-- S-038: 女性の会員ごとに売上金額合計を求める（売上なしの顧客は0）、10件表示
-- 買い物をしていない顧客も残すため LEFT OUTER JOIN（FROM 側＝左の表を全部残す）
-- 相手がいないと SUM は NULL になるので COALESCE で0に置き換える
-- 1回目: OUTER JOIN（LEFT が必要）、COLESCE（つづり）、SUM なし、gender_cd = 1（文字列なので '1'）、custmer_id（つづり）
SELECT customer.customer_id, COALESCE(SUM(receipt.amount), 0)
FROM customer
LEFT OUTER JOIN receipt ON customer.customer_id = receipt.customer_id
WHERE customer.gender_cd = '1'
AND customer.customer_id NOT LIKE 'Z%'
GROUP BY customer.customer_id
LIMIT 10
