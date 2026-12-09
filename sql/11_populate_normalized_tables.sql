
-- Project: Production-Grade Database Schema
-- Purpose: Populate normalized tables from the raw Northwind staging table
-- Source: northwind.tbl_northwind
-- Schema: northwind

BEGIN;

SET search_path TO northwind;

-- 1. Populate Categories
INSERT INTO northwind.categories (
    categoryid,
    categoryname
)
SELECT DISTINCT
    categoryID,
    categoryName
FROM northwind.tbl_northwind
ON CONFLICT (categoryid) DO NOTHING;


-- 2. Populate Customers
INSERT INTO northwind.customers_nw (
    customerid,
    companyname,
    contactname,
    contacttitle
)
SELECT DISTINCT
    customerID,
    companyName,
    contactName,
    contactTitle
FROM northwind.tbl_northwind
ON CONFLICT (customerid) DO NOTHING;


-- 3. Populate Employees
INSERT INTO northwind.employees (
    employeeid,
    last_name,
    first_name,
    title
)
SELECT DISTINCT
    employeeID,
    lastName,
    firstName,
    title
FROM northwind.tbl_northwind
ON CONFLICT (employeeid) DO NOTHING;


-- 4. Populate Suppliers
INSERT INTO northwind.suppliers (
    supplierid,
    suppliercompanyname,
    suppliercontactname,
    suppliercontacttitle
)
SELECT DISTINCT
    supplierID,
    supplierCompanyName,
    supplierContactName,
    supplierContactTitle
FROM northwind.tbl_northwind
ON CONFLICT (supplierid) DO NOTHING;


-- 5. Populate Products
INSERT INTO northwind.products (
    productid,
    productname,
    supplierid,
    categoryid,
    quantityperunit,
    unitprice_1,
    unitsinstock,
    unitsonorder,
    reorderlevel,
    discontinued
)
SELECT DISTINCT
    productID,
    productName,
    supplierID,
    categoryID,
    quantityPerUnit,
    unitPrice_1,
    unitsInStock,
    unitsOnOrder,
    reorderLevel,
    discontinued
FROM northwind.tbl_northwind
ON CONFLICT (productid) DO NOTHING;


-- 6. Populate Orders
INSERT INTO northwind.orders (
    orderid,
    customerid,
    employeeid,
    orderdate,
    requireddate,
    shippeddate,
    shipvia,
    freight
)
SELECT DISTINCT
    orderID,
    customerID,
    employeeID,
    orderDate,
    requiredDate,
    shippedDate,
    shipVia,
    freight
FROM northwind.tbl_northwind
ON CONFLICT (orderid) DO NOTHING;


-- 7. Populate Order Details
INSERT INTO northwind.order_details (
    orderid,
    productid,
    quantity,
    unitprice,
    discount
)
SELECT DISTINCT
    orderID,
    productID,
    quantity,
    unitPrice,
    discount
FROM northwind.tbl_northwind
ON CONFLICT (orderid, productid) DO NOTHING;

COMMIT;
