
-- Project: Production-Grade Database Schema
-- Purpose: Profile the raw Northwind source data
-- Source: northwind.tbl_northwind

SET search_path TO northwind;

-- 1. Overall source data profile

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT orderID) AS unique_orders,
    COUNT(DISTINCT customerID) AS unique_customers,
    COUNT(DISTINCT employeeID) AS unique_employees,
    COUNT(DISTINCT productID) AS unique_products,
    COUNT(DISTINCT supplierID) AS unique_suppliers,
    COUNT(DISTINCT categoryID) AS unique_categories
FROM northwind.tbl_northwind;


-- 2. Numerical value ranges and distributions

-- 2.1 Historical and current product prices

SELECT
    MIN(unitPrice) AS min_historical_price,
    MAX(unitPrice) AS max_historical_price,
    MIN(unitPrice_1) AS min_current_price,
    MAX(unitPrice_1) AS max_current_price
FROM northwind.tbl_northwind;


-- 2.2 Discount distribution

SELECT
    MIN(discount) AS minimum_discount,
    MAX(discount) AS maximum_discount,
    COUNT(DISTINCT discount) AS distinct_discount_values
FROM northwind.tbl_northwind;


-- 2.3 Freight range

SELECT
    MIN(freight) AS minimum_freight,
    MAX(freight) AS maximum_freight,
    COUNT(DISTINCT freight) AS distinct_freight_values
FROM northwind.tbl_northwind;


-- 2.4 Stock and inventory minimums

SELECT
    MIN(unitsInStock) AS minimum_stock,
    MIN(unitsOnOrder) AS minimum_units_on_order,
    MIN(reorderLevel) AS minimum_reorder_level
FROM northwind.tbl_northwind;


-- 2.5 Discontinued product distribution

SELECT
    discontinued,
    COUNT(DISTINCT productID) AS product_count
FROM northwind.tbl_northwind
GROUP BY discontinued
ORDER BY discontinued;


-- 2.6 Shipping method distribution

SELECT
    shipVia,
    COUNT(DISTINCT orderID) AS order_count
FROM northwind.tbl_northwind
GROUP BY shipVia
ORDER BY shipVia;


-- 3. Date ranges and shipment performance

-- 3.1 Order, required and shipped date ranges

SELECT
    MIN(orderDate) AS earliest_order_date,
    MAX(orderDate) AS latest_order_date,
    MIN(requiredDate) AS earliest_required_date,
    MAX(requiredDate) AS latest_required_date,
    MIN(shippedDate) AS earliest_shipped_date,
    MAX(shippedDate) AS latest_shipped_date
FROM northwind.tbl_northwind;


-- 3.2 Validate date chronology

SELECT
    orderID,
    orderDate,
    requiredDate,
    shippedDate
FROM northwind.tbl_northwind
WHERE requiredDate < orderDate
   OR shippedDate < orderDate;


-- 3.3 Identify late shipments

SELECT
    COUNT(DISTINCT orderID) AS total_orders,
    COUNT(DISTINCT orderID) FILTER (
        WHERE shippedDate > requiredDate
    ) AS orders_shipped_late
FROM northwind.tbl_northwind;


-- 3.4 Calculate late shipment percentage

SELECT
    ROUND(
        100.0 * COUNT(DISTINCT orderID) FILTER (
            WHERE shippedDate > requiredDate
        ) / COUNT(DISTINCT orderID),
        2
    ) AS late_shipment_percentage
FROM northwind.tbl_northwind;


-- 4. Entity-level record counts

SELECT 'Customers' AS entity, COUNT(DISTINCT customerID) AS record_count
FROM northwind.tbl_northwind

UNION ALL

SELECT 'Employees', COUNT(DISTINCT employeeID)
FROM northwind.tbl_northwind

UNION ALL

SELECT 'Suppliers', COUNT(DISTINCT supplierID)
FROM northwind.tbl_northwind

UNION ALL

SELECT 'Categories', COUNT(DISTINCT categoryID)
FROM northwind.tbl_northwind

UNION ALL

SELECT 'Products', COUNT(DISTINCT productID)
FROM northwind.tbl_northwind

UNION ALL

SELECT 'Orders', COUNT(DISTINCT orderID)
FROM northwind.tbl_northwind

UNION ALL

SELECT 'Order Details', COUNT(*)
FROM northwind.tbl_northwind

ORDER BY entity;
