-- Snowflake Gold Layer: banking_customer_value
CREATE OR REPLACE VIEW demo_gold.banking_customer_value AS
SELECT
    customer_id,
    COUNT(*) AS txn_count,
    SUM(amount) AS net_amount
FROM demo_silver.banking_transactions
GROUP BY 1
ORDER BY net_amount DESC;
