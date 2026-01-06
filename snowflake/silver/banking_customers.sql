-- Snowflake Silver Layer: banking_customers
CREATE OR REPLACE VIEW demo_silver.banking_customers AS
SELECT
    customer_id,
    full_name,
    email,
    phone,
    country,
    TRY_TO_TIMESTAMP(created_at) AS created_at_ts
FROM demo_bronze.customers
QUALIFY ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY created_at DESC) = 1;
