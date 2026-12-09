
-- Project: Production-Grade Database Schema
-- Purpose: Validate foreign-key relationships and referential integrity
-- Schema: northwind

SET search_path TO northwind;

-- 1. Orders to Customers
-- Identify orders referencing non-existent customers.

SELECT
    o.orderid,
    o.customerid
FROM northwind.orders o
LEFT JOIN northwind.customers_nw c
    ON o.customerid = c.customerid
WHERE c.customerid IS NULL;



-- 2. Orders to Employees
-- Identify orders referencing non-existent employees.

SELECT
    o.orderid,
    o.employeeid
FROM northwind.orders o
LEFT JOIN northwind.employees e
    ON o.employeeid = e.employeeid
WHERE e.employeeid IS NULL;



-- 3. Order Details to Orders
-- Identify order details referencing non-existent orders.

SELECT
    od.orderid,
    od.productid
FROM northwind.order_details od
LEFT JOIN northwind.orders o
    ON od.orderid = o.orderid
WHERE o.orderid IS NULL;



-- 4. Order Details to Products
-- Identify order details referencing non-existent products.

SELECT
    od.orderid,
    od.productid
FROM northwind.order_details od
LEFT JOIN northwind.products p
    ON od.productid = p.productid
WHERE p.productid IS NULL;



-- 5. Products to Categories
-- Identify products referencing non-existent categories.

SELECT
    p.productid,
    p.categoryid
FROM northwind.products p
LEFT JOIN northwind.categories c
    ON p.categoryid = c.categoryid
WHERE c.categoryid IS NULL;



-- 6. Products to Suppliers
-- Identify products referencing non-existent suppliers.

SELECT
    p.productid,
    p.supplierid
FROM northwind.products p
LEFT JOIN northwind.suppliers s
    ON p.supplierid = s.supplierid
WHERE s.supplierid IS NULL;


