-- 02_load_data.sql
-- Purpose: Load CSVs into BigQuery.
-- Note: On the free tier, files were uploaded via the BigQuery Console UI.

-- Step 1: Convert the main orders file from Latin-1 to UTF-8 on your Mac:
--   iconv -f ISO-8859-1 -t UTF-8 DataCoSupplyChainDataset.csv > orders_utf8.csv

-- Step 2: Upload orders_utf8.csv into `supply_chain_raw.orders_raw`
--   - File format: CSV
--   - Header rows to skip: 1
--   - Schema: Edit as text (use the schema from 01_create_tables.sql)
--   - Character map: V2 (to handle column names with spaces)

-- Step 3: Upload Tokenized_Access_Logs.csv into `supply_chain_raw.clickstream_raw`
--   - File format: CSV
--   - Header rows to skip: 1
--   - Schema: Auto-detect