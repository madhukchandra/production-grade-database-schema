
-- Project: Production-Grade Database Schema
-- Purpose: Validate functional dependencies in the raw Northwind data
-- Source: northwind.tbl_northwind

SET search_path TO northwind;

-- 1. Order-level functional dependencies
-- Each orderID should identify one value for each order-level attribute.

SELECT
    orderID,
    COUNT(DISTINCT customerID) AS customer_count,
    COUNT(DISTINCT employeeID) AS employee_count,
    COUNT(DISTINCT orderDate) AS order_date_count,
    COUNT(DISTINCT requiredDate) AS required_date_count,
    COUNT(DISTINCT shippedDate) AS shipped_date_count,
    COUNT(DISTINCT shipVia) AS ship_via_count,
    COUNT(DISTINCT freight) AS freight_count
FROM northwind.tbl_northwind
GROUP BY orderID
HAVING
    COUNT(DISTINCT customerID) > 1
    OR COUNT(DISTINCT employeeID) > 1
    OR COUNT(DISTINCT orderDate) > 1
    OR COUNT(DISTINCT requiredDate) > 1
    OR COUNT(DISTINCT shippedDate) > 1
    OR COUNT(DISTINCT shipVia) > 1
    OR COUNT(DISTINCT freight) > 1;



-- 2. Product-level functional dependencies
-- Each productID should identify one value for each product attribute.

SELECT
    productID,
    COUNT(DISTINCT productName) AS product_name_count,
    COUNT(DISTINCT supplierID) AS supplier_count,
    COUNT(DISTINCT categoryID) AS category_count,
    COUNT(DISTINCT quantityPerUnit) AS quantity_per_unit_count,
    COUNT(DISTINCT unitPrice_1) AS current_price_count,
    COUNT(DISTINCT unitsInStock) AS stock_count,
    COUNT(DISTINCT unitsOnOrder) AS units_on_order_count,
    COUNT(DISTINCT reorderLevel) AS reorder_level_count,
    COUNT(DISTINCT discontinued) AS discontinued_count
FROM northwind.tbl_northwind
GROUP BY productID
HAVING
    COUNT(DISTINCT productName) > 1
    OR COUNT(DISTINCT supplierID) > 1
    OR COUNT(DISTINCT categoryID) > 1
    OR COUNT(DISTINCT quantityPerUnit) > 1
    OR COUNT(DISTINCT unitPrice_1) > 1
    OR COUNT(DISTINCT unitsInStock) > 1
    OR COUNT(DISTINCT unitsOnOrder) > 1
    OR COUNT(DISTINCT reorderLevel) > 1
    OR COUNT(DISTINCT discontinued) > 1;



-- 3. Customer-level functional dependencies
-- Each customerID should identify one company and contact.

SELECT
    customerID,
    COUNT(DISTINCT companyName) AS company_name_count,
    COUNT(DISTINCT contactName) AS contact_name_count,
    COUNT(DISTINCT contactTitle) AS contact_title_count
FROM northwind.tbl_northwind
GROUP BY customerID
HAVING
    COUNT(DISTINCT companyName) > 1
    OR COUNT(DISTINCT contactName) > 1
    OR COUNT(DISTINCT contactTitle) > 1;



-- 4. Employee-level functional dependencies
-- Each employeeID should identify one employee name and title.

SELECT
    employeeID,
    COUNT(DISTINCT firstName) AS first_name_count,
    COUNT(DISTINCT lastName) AS last_name_count,
    COUNT(DISTINCT title) AS title_count
FROM northwind.tbl_northwind
GROUP BY employeeID
HAVING
    COUNT(DISTINCT firstName) > 1
    OR COUNT(DISTINCT lastName) > 1
    OR COUNT(DISTINCT title) > 1;



-- 5. Supplier-level functional dependencies
-- Each supplierID should identify one supplier company and contact.

SELECT
    supplierID,
    COUNT(DISTINCT supplierCompanyName) AS company_name_count,
    COUNT(DISTINCT supplierContactName) AS contact_name_count,
    COUNT(DISTINCT supplierContactTitle) AS contact_title_count
FROM northwind.tbl_northwind
GROUP BY supplierID
HAVING
    COUNT(DISTINCT supplierCompanyName) > 1
    OR COUNT(DISTINCT supplierContactName) > 1
    OR COUNT(DISTINCT supplierContactTitle) > 1;



-- 6. Category-level functional dependencies
-- Each categoryID should identify one category name.

SELECT
    categoryID,
    COUNT(DISTINCT categoryName) AS category_name_count
FROM northwind.tbl_northwind
GROUP BY categoryID
HAVING COUNT(DISTINCT categoryName) > 1;



-- 7. Order-detail functional dependencies
-- Each (orderID, productID) pair should identify one price,
-- quantity and discount.

SELECT
    orderID,
    productID,
    COUNT(DISTINCT unitPrice) AS historical_price_count,
    COUNT(DISTINCT quantity) AS quantity_count,
    COUNT(DISTINCT discount) AS discount_count
FROM northwind.tbl_northwind
GROUP BY orderID, productID
HAVING
    COUNT(DISTINCT unitPrice) > 1
    OR COUNT(DISTINCT quantity) > 1
    OR COUNT(DISTINCT discount) > 1;



-- 8. Reverse entity mapping checks
-- Check whether descriptive names map to multiple entity IDs.

-- 8.1 Category name to category ID

SELECT
    categoryName,
    COUNT(DISTINCT categoryID) AS category_id_count
FROM northwind.tbl_northwind
GROUP BY categoryName
HAVING COUNT(DISTINCT categoryID) > 1;


-- 8.2 Product name to product ID

SELECT
    productName,
    COUNT(DISTINCT productID) AS product_id_count
FROM northwind.tbl_northwind
GROUP BY productName
HAVING COUNT(DISTINCT productID) > 1;


