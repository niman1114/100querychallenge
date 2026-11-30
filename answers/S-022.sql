-- S-022: receiptの顧客IDのユニーク件数をカウント
-- （入力欄の予測候補に答えが出てしまった問題）
SELECT COUNT(DISTINCT customer_id) FROM receipt
