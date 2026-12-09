
-- Project: Production-Grade Database Schema
-- Purpose: Add foreign keys and business-rule constraints
-- Schema: northwind

SET search_path TO northwind;

-- 1. Foreign-key constraints

ALTER TABLE northwind.orders
    ADD CONSTRAINT fk_orders_customerid
        FOREIGN KEY (customerid)
        REFERENCES northwind.customers_nw(customerid),
    ADD CONSTRAINT fk_orders_employeeid
        FOREIGN KEY (employeeid)
        REFERENCES northwind.employees(employeeid);

ALTER TABLE northwind.products
    ADD CONSTRAINT fk_products_categoryid
        FOREIGN KEY (categoryid)
        REFERENCES northwind.categories(categoryid),
    ADD CONSTRAINT fk_products_supplierid
        FOREIGN KEY (supplierid)
        REFERENCES northwind.suppliers(supplierid);

ALTER TABLE northwind.order_details
    ADD CONSTRAINT fk_order_details_orderid
        FOREIGN KEY (orderid)
        REFERENCES northwind.orders(orderid),
    ADD CONSTRAINT fk_order_details_productid
        FOREIGN KEY (productid)
        REFERENCES northwind.products(productid);

-- 2. CHECK constraints

ALTER TABLE northwind.products
    ADD CONSTRAINT chk_products_unitprice_nonnegative
        CHECK (unitprice_1 >= 0),
    ADD CONSTRAINT chk_products_stock_nonnegative
        CHECK (unitsinstock >= 0),
    ADD CONSTRAINT chk_products_units_on_order_nonnegative
        CHECK (unitsonorder >= 0),
    ADD CONSTRAINT chk_products_reorder_level_nonnegative
        CHECK (reorderlevel >= 0),
    ADD CONSTRAINT chk_products_discontinued_boolean
        CHECK (discontinued IN (0, 1));

ALTER TABLE northwind.order_details
    ADD CONSTRAINT chk_order_details_unitprice_nonnegative
        CHECK (unitprice >= 0),
    ADD CONSTRAINT chk_order_details_quantity_positive
        CHECK (quantity > 0),
    ADD CONSTRAINT chk_order_details_discount_range
        CHECK (discount BETWEEN 0 AND 1);

ALTER TABLE northwind.orders
    ADD CONSTRAINT chk_orders_freight_nonnegative
        CHECK (freight >= 0);
