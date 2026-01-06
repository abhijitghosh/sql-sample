-- Snowflake Silver Layer: banking_transactions
CREATE OR REPLACE VIEW demo_silver.banking_transactions AS
SELECT
    transaction_id,
    account_id,
    customer_id,
    TRY_TO_TIMESTAMP(txn_ts) AS txn_ts,
    txn_type,
    merchant,
    TRY_TO_DOUBLE(amount) AS amount,
    currency,
    status AS txn_status,
    reference
FROM demo_bronze.transactions;
