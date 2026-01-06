-- Bronze Layer: banking_bronze.customers
-- Reads raw CSV data into a Delta table
CREATE OR REPLACE TABLE banking_bronze.customers
USING csv
OPTIONS (header "true", inferSchema "true")
LOCATION '/mnt/mock_raw/banking/customers.csv';
