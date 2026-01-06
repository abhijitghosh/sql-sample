-- Snowflake Silver Layer: banking_accounts
CREATE OR REPLACE VIEW demo_silver.banking_accounts AS
SELECT
    account_id,
    customer_id,
    branch_id,
    account_type,
    currency,
    TRY_TO_TIMESTAMP(opened_at) AS opened_at_ts,
    status AS account_status
FROM demo_bronze.accounts
QUALIFY ROW_NUMBER() OVER (PARTITION BY account_id ORDER BY opened_at DESC) = 1;
