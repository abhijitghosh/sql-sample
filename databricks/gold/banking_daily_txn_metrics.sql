-- Gold Layer: banking_gold.daily_txn_metrics
-- Aggregating daily transaction metrics by currency and type
CREATE OR REPLACE VIEW banking_gold.daily_txn_metrics AS
SELECT
  DATE(txn_ts) AS txn_date,
  currency,
  txn_type,
  COUNT(*) AS txn_count,
  SUM(amount) AS total_amount
FROM banking_silver.stg_transactions
GROUP BY 1, 2, 3;
