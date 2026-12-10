-- S-040: storeとproductを直積（全組み合わせ）し、件数を計算
-- 1回目: receipt を使っていた、CROSS JOIN の相手が未記入、不要な列（store_id 等）
-- CROSS JOIN は ON 不要。FROM store, product と書いても同じ
SELECT COUNT(*) AS cnt 
FROM store
CROSS JOIN product
