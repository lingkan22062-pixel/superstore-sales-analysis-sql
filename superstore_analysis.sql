-- ============================================================
-- SUPERSTORE SALES ANALYSIS
-- Dataset : Sample Superstore (2014–2017)
-- Database: SQLite
-- Author  : Lingkan Rahmawati
-- ============================================================

-- ============================================================
-- SECTION 1. DATA OVERVIEW
-- Purpose:
-- Understand the overall structure and summary of the dataset.
-- ============================================================

-- Total number of records
SELECT COUNT(*) AS total_data
FROM superstore_clean sc;

-- Total number of unique orders
SELECT COUNT(DISTINCT "Order ID") AS total_orders
FROM superstore_clean sc;

-- Total number of unique customers
SELECT COUNT(DISTINCT "Customer ID") AS total_customers
FROM superstore_clean sc;

-- Total number of unique products
SELECT COUNT(DISTINCT "Product ID") AS total_products
FROM superstore_clean sc;

-- Date range of transactions
SELECT
    MIN("Order Date") AS start_date,
    MAX("Order Date") AS end_date
FROM superstore_clean sc;

---------------------------------------------------------------

-- ============================================================
-- SECTION 2. KEY PERFORMANCE INDICATORS (KPI)
-- Purpose:
-- Calculate overall business performance metrics.
-- ============================================================

-- Total Sales
SELECT
    ROUND(SUM(Sales),2) AS total_sales
FROM superstore_clean sc;

-- Total Profit
SELECT
    ROUND(SUM(Profit),2) AS total_profit
FROM superstore_clean sc;

-- Average Discount (%)
SELECT
    ROUND(AVG(Discount) * 100,2) AS average_discount_percent
FROM superstore_clean sc;

-- Average Profit per Transaction
SELECT
    ROUND(AVG(Profit),2) AS average_profit
FROM superstore_clean sc;

-- Average Order Value (AOV)
SELECT
    ROUND(
        SUM(Sales) /
        COUNT(DISTINCT "Order ID")
    ,2) AS average_order_value
FROM superstore_clean sc;

---------------------------------------------------------------

-- ============================================================
-- SECTION 3. CATEGORY ANALYSIS
-- Purpose:
-- Identify the best-performing product categories.
-- ============================================================

SELECT
    Category,
    COUNT(*) AS total_transactions,
    ROUND(SUM(Sales),2) AS total_sales
FROM superstore_clean sc
GROUP BY Category
ORDER BY total_sales DESC;

---------------------------------------------------------------

-- ============================================================
-- SECTION 4. PRODUCT ANALYSIS
-- Purpose:
-- Identify products generating the highest profit.
-- ============================================================

SELECT
    "Product Name",
    ROUND(SUM(Profit),2) AS total_profit
FROM superstore_clean sc
GROUP BY "Product Name"
ORDER BY total_profit DESC
LIMIT 10;

---------------------------------------------------------------

-- ============================================================
-- SECTION 5. SUB-CATEGORY ANALYSIS
-- Purpose:
-- Compare profitability across product sub-categories.
-- ============================================================

SELECT
    "Sub-Category",
    ROUND(SUM(Profit),2) AS total_profit
FROM superstore_clean sc
GROUP BY "Sub-Category"
ORDER BY total_profit DESC;

---------------------------------------------------------------

-- ============================================================
-- SECTION 6. REGIONAL ANALYSIS
-- Purpose:
-- Compare sales and profit across regions.
-- ============================================================

SELECT
    Region,
    ROUND(SUM(Sales),2) AS total_sales,
    ROUND(SUM(Profit),2) AS total_profit
FROM superstore_clean sc
GROUP BY Region
ORDER BY total_sales DESC;

---------------------------------------------------------------

-- ============================================================
-- SECTION 7. CUSTOMER ANALYSIS
-- Purpose:
-- Identify top customers based on sales and profit.
-- ============================================================

SELECT
    "Customer Name",
    ROUND(SUM(Sales),2) AS total_sales,
    ROUND(SUM(Profit),2) AS total_profit
FROM superstore_clean sc
GROUP BY "Customer Name"
ORDER BY total_sales DESC
LIMIT 10;

---------------------------------------------------------------

-- ============================================================
-- SECTION 8. DISCOUNT ANALYSIS
-- Purpose:
-- Evaluate the relationship between discount and profitability.
-- ============================================================

SELECT
    Category,
    ROUND(AVG(Discount) * 100,2) AS average_discount,
    ROUND(SUM(Profit),2) AS total_profit
FROM superstore_clean sc
GROUP BY Category
ORDER BY average_discount DESC;
