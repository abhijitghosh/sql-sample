-- Snowflake Gold Layer: banking_daily_txn_metrics
CREATE OR REPLACE VIEW demo_gold.banking_daily_txn_metrics AS
SELECT
    CAST(txn_ts AS DATE) AS txn_date,
    currency,
    txn_type,
    COUNT(*) AS txn_count,
    SUM(amount) AS total_amount
FROM demo_silver.banking_transactions
GROUP BY 1, 2, 3;
