-- S-036: receiptとstoreを内部結合し、receiptの全項目とstoreの店舗名を10件表示
-- 形: FROM 表A INNER JOIN 表B ON 表A.列 = 表B.列
-- 1回目: INNER JOIN の後に表名がなく、ON もなかった。表名のつづり（recept）
-- 2回目: INNER JOIN の後に列名を書いていた、ON の後の条件が片側だけ
-- 3回目: recept のつづりが1か所残っていた
SELECT receipt.*, store_name 
FROM receipt
INNER JOIN store ON receipt.store_cd = store.store_cd
LIMIT 10
