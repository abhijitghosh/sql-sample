-- BigQuery Gold Layer: daily_txn_metrics
-- Aggregating daily transaction metrics
CREATE OR REPLACE VIEW `project.BANKING_GOLD.daily_txn_metrics` AS
SELECT
  DATE(TIMESTAMP(txn_ts)) AS txn_date,
  currency,
  txn_type,
  COUNT(*) AS txn_count,
  SUM(CAST(amount AS FLOAT64)) AS total_amount
FROM `project.BANKING_BRONZE.transactions`
GROUP BY 1, 2, 3;
