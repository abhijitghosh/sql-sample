-- Snowflake Silver Layer: banking_branches
CREATE OR REPLACE VIEW demo_silver.banking_branches AS
SELECT
    branch_id,
    branch_name,
    city,
    country
FROM demo_bronze.branches
QUALIFY ROW_NUMBER() OVER (PARTITION BY branch_id ORDER BY branch_id) = 1;
