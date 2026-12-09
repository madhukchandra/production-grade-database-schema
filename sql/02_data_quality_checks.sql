
-- Project: Production-Grade Database Schema
-- Purpose: Validate raw Northwind source data
-- Source table: northwind.tbl_northwind

SET search_path TO northwind;

-- 1. Verify total records
SELECT COUNT(*) AS total_records
FROM northwind.tbl_northwind;

-- 2. Verify total columns
SELECT COUNT(*) AS total_columns
FROM information_schema.columns
WHERE table_schema = 'northwind'
  AND table_name = 'tbl_northwind';

-- 3. Check missing key identifiers
SELECT
    COUNT(*) FILTER (WHERE orderID IS NULL) AS missing_order_ids,
    COUNT(*) FILTER (WHERE customerID IS NULL) AS missing_customer_ids,
    COUNT(*) FILTER (WHERE employeeID IS NULL) AS missing_employee_ids,
    COUNT(*) FILTER (WHERE productID IS NULL) AS missing_product_ids,
    COUNT(*) FILTER (WHERE supplierID IS NULL) AS missing_supplier_ids,
    COUNT(*) FILTER (WHERE categoryID IS NULL) AS missing_category_ids
FROM northwind.tbl_northwind;

-- 4. Check duplicate order details
SELECT
    orderID,
    productID,
    COUNT(*) AS occurrences
FROM northwind.tbl_northwind
GROUP BY orderID, productID
HAVING COUNT(*) > 1;

-- 5. Check discount range
SELECT
    MIN(discount) AS minimum_discount,
    MAX(discount) AS maximum_discount
FROM northwind.tbl_northwind;

-- 6. Check date consistency
SELECT orderID, orderDate, requiredDate, shippedDate
FROM northwind.tbl_northwind
WHERE requiredDate < orderDate
   OR shippedDate < orderDate;
