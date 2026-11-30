-- S-022: receiptの顧客IDのユニーク件数をカウント
-- （直前の補足で答えをほぼ見せてしまった問題）
SELECT COUNT(DISTINCT customer_id) FROM receipt
