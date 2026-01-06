-- BigQuery Setup: Create datasets for Medallion architecture
-- Note: Replace project_id with your actual project
CREATE SCHEMA IF NOT EXISTS `MOCK_DEMO`;
-- Best practice is to have distinct datasets for each layer
-- CREATE SCHEMA IF NOT EXISTS `banking_bronze`;
-- CREATE SCHEMA IF NOT EXISTS `banking_silver`;
-- CREATE SCHEMA IF NOT EXISTS `banking_gold`;
