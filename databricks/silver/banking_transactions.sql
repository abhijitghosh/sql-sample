-- Silver Layer: banking_silver.stg_transactions
-- Cleaning and casting bronze transaction data
CREATE OR REPLACE VIEW banking_silver.stg_transactions AS
SELECT
  transaction_id,
  account_id,
  customer_id,
  TIMESTAMP(txn_ts) AS txn_ts,
  txn_type,
  merchant,
  CAST(amount AS DOUBLE) AS amount,
  currency,
  status AS txn_status,
  reference
FROM banking_bronze.transactions;
