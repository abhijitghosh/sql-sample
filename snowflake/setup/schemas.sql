-- Snowflake Setup: Create schemas for Medallion architecture
CREATE SCHEMA IF NOT EXISTS demo_bronze;
CREATE SCHEMA IF NOT EXISTS demo_silver;
CREATE SCHEMA IF NOT EXISTS demo_gold;
