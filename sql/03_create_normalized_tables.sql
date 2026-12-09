
-- Project: Production-Grade Database Schema
-- Purpose: Create normalized tables (3NF)
-- Database: training
-- Schema: northwind

SET search_path TO northwind;

-- 1. Categories
CREATE TABLE northwind.categories (
    categoryid INT PRIMARY KEY,
    categoryname VARCHAR(255) NOT NULL
);

-- 2. Customers
CREATE TABLE northwind.customers_nw (
    customerid VARCHAR(10) PRIMARY KEY,
    companyname VARCHAR(255) NOT NULL,
    contactname VARCHAR(255) NOT NULL,
    contacttitle VARCHAR(255) NOT NULL
);

-- 3. Employees
CREATE TABLE northwind.employees (
    employeeid INT PRIMARY KEY,
    last_name VARCHAR(255) NOT NULL,
    first_name VARCHAR(255) NOT NULL,
    title VARCHAR(255) NOT NULL
);

-- 4. Suppliers
CREATE TABLE northwind.suppliers (
    supplierid INT PRIMARY KEY,
    suppliercompanyname VARCHAR(255) NOT NULL,
    suppliercontactname VARCHAR(255) NOT NULL,
    suppliercontacttitle VARCHAR(255) NOT NULL
);

-- 5. Products
CREATE TABLE northwind.products (
    productid INT PRIMARY KEY,
    productname VARCHAR(255) NOT NULL,
    supplierid INT NOT NULL,
    categoryid INT NOT NULL,
    quantityperunit VARCHAR(255) NOT NULL,
    unitprice_1 DECIMAL(10,2) NOT NULL,
    unitsinstock INT NOT NULL,
    unitsonorder INT NOT NULL,
    reorderlevel INT NOT NULL,
    discontinued SMALLINT NOT NULL
);

-- 6. Orders
CREATE TABLE northwind.orders (
    orderid INT PRIMARY KEY,
    customerid VARCHAR(10) NOT NULL,
    employeeid INT NOT NULL,
    orderdate DATE NOT NULL,
    requireddate DATE NOT NULL,
    shippeddate DATE,
    shipvia INT NOT NULL,
    freight DECIMAL(10,2) NOT NULL
);

-- 7. Order Details
CREATE TABLE northwind.order_details (
    orderid INT NOT NULL,
    productid INT NOT NULL,
    quantity INT NOT NULL,
    unitprice DECIMAL(10,2) NOT NULL,
    discount DECIMAL(4,2) NOT NULL,
    PRIMARY KEY (orderid, productid)
);
