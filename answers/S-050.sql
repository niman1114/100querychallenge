-- S-050: receiptの売上エポック秒を日付型に変換し、「月」を0埋め2桁で取り出してレシート番号・サブ番号とともに10件表示
-- 0埋め2桁にするには TO_CHAR(日時, 'MM')（文字列 '03'）。EXTRACT(MONTH FROM ...) だと数値 3 になり0埋めされない
-- 1回目: TO_DATE(TO_TIMESTAMP(...), 'YYYYMMDD') → TO_DATE は文字列用。列の間のカンマも抜けていた
-- 2回目: TO_CHAR の後のカンマ抜け → receipt_no が月の列の名前（AS の省略）と解釈され、列が2つに
-- 3回目: AS month の後のカンマ抜け → 構文エラー
SELECT TO_CHAR(TO_TIMESTAMP(sales_epoch),  'MM') AS month,
receipt_no,
receipt_sub_no
FROM receipt
LIMIT 10
