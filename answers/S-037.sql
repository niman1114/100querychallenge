-- S-037: productとcategoryを内部結合し、productの全項目とcategoryのカテゴリ小区分名を10件表示
-- 1回目: INNNERJOIN（つづり・スペース）、category_small_code（正しくは _cd）
SELECT product.*, category.category_small_name
FROM product
INNER JOIN category ON product.category_small_cd = category.category_small_cd
LIMIT 10
