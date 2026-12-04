-- =============================================================================
-- Bronze Layer: Raw Data Ingestion
-- =============================================================================

-- Ingest raw transaction data from landing zone
CREATE OR REFRESH STREAMING TABLE ${catalog}.bronze.transactions
COMMENT "Raw transaction data ingested from landing zone CSV files"
AS SELECT 
    CAST(transactionID AS LONG) AS transactionID,
    CAST(customerID AS LONG) AS customerID,
    CAST(franchiseID AS LONG) AS franchiseID,
    CAST(dateTime AS TIMESTAMP) AS dateTime,
    product,
    CAST(quantity AS LONG) AS quantity,
    CAST(unitPrice AS LONG) AS unitPrice,
    CAST(totalPrice AS LONG) AS totalPrice,
    paymentMethod,
    CAST(cardNumber AS LONG) AS cardNumber,
    _metadata.file_path AS _source_file,
    current_timestamp() AS _ingested_at
FROM STREAM read_files(
    '/Volumes/${catalog}/bakehouse_incoming/landing_zone/sales_transactions/',
    format => 'csv',
    header => 'true',
    inferSchema => 'false'
);

-- Ingest franchise data with CDC operation tracking
CREATE OR REFRESH STREAMING TABLE ${catalog}.bronze.franchises
COMMENT "Raw franchise data with CDC operation tracking"
AS SELECT 
    CAST(franchiseID AS LONG) AS franchiseID,
    name, city, district, zipcode, country, size,
    CAST(longitude AS DOUBLE) AS longitude,
    CAST(latitude AS DOUBLE) AS latitude,
    CAST(supplierID AS LONG) AS supplierID,
    _operation, _change_timestamp,
    _metadata.file_path AS _source_file,
    current_timestamp() AS _ingested_at
FROM STREAM read_files(
    '/Volumes/${catalog}/bakehouse_incoming/landing_zone/sales_franchises/',
    format => 'csv',
    header => 'true',
    inferSchema => 'false'
);

-- =============================================================================
-- Silver Layer: Data Quality and CDC Processing
-- =============================================================================
-- Validated transactions with DQ constraints
CREATE OR REFRESH STREAMING TABLE ${catalog}.silver.transactions (
    CONSTRAINT valid_transaction_id EXPECT (transactionID IS NOT NULL) ON VIOLATION DROP ROW,
    CONSTRAINT valid_customer_id EXPECT (customerID IS NOT NULL) ON VIOLATION DROP ROW,
    CONSTRAINT valid_franchise_id EXPECT (franchiseID IS NOT NULL) ON VIOLATION DROP ROW,
    CONSTRAINT positive_quantity EXPECT (quantity > 0) ON VIOLATION DROP ROW,
    CONSTRAINT positive_price EXPECT (totalPrice > 0) ON VIOLATION DROP ROW,
    CONSTRAINT valid_payment_method EXPECT (paymentMethod IN ('Credit Card', 'Debit Card', 'Cash', 'Mobile Payment'))
)
COMMENT "Validated transaction data with quality constraints applied"
AS SELECT
    transactionID, customerID, franchiseID, dateTime,
    DATE(dateTime) AS transactionDate,
    product, quantity, unitPrice, totalPrice, paymentMethod, cardNumber,
    _ingested_at,
    current_timestamp() AS _processed_at
FROM STREAM ${catalog}.bronze.transactions;
-- SCD Type 2 franchise dimension
CREATE OR REFRESH STREAMING TABLE ${catalog}.silver.franchises
COMMENT "Franchise dimension with SCD Type 2 history tracking"
CLUSTER BY AUTO;
CREATE FLOW franchises_cdc AS AUTO CDC INTO ${catalog}.silver.franchises
FROM STREAM ${catalog}.bronze.franchises
KEYS (franchiseID)
APPLY AS DELETE WHEN _operation = 'DELETE'
SEQUENCE BY _change_timestamp
COLUMNS * EXCEPT (_source_file, _ingested_at, _operation)
STORED AS SCD TYPE 2;

-- =============================================================================
-- Gold Layer: Business Aggregations
-- =============================================================================
-- Daily sales summary
CREATE OR REFRESH MATERIALIZED VIEW ${catalog}.gold.daily_sales_summary
COMMENT "Daily sales metrics aggregated by franchise"
AS SELECT
    t.transactionDate,
    t.franchiseID,
    f.name AS franchise_name,
    f.country,
    COUNT(DISTINCT t.transactionID) AS total_transactions,
    COUNT(DISTINCT t.customerID) AS unique_customers,
    SUM(t.quantity) AS total_items_sold,
    SUM(t.totalPrice) AS total_revenue,
    AVG(t.totalPrice) AS avg_transaction_value
FROM ${catalog}.silver.transactions t
LEFT JOIN ${catalog}.silver.franchises f ON t.franchiseID = f.franchiseID
WHERE f.__END_AT IS NULL
GROUP BY t.transactionDate, t.franchiseID, f.name, f.country;