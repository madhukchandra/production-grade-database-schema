
-- Project: Production-Grade Database Schema
-- Purpose: Create employee sales reporting view
-- Schema: northwind

CREATE OR REPLACE VIEW northwind.employee_record AS
SELECT
    e.employeeid,
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    e.title,
    SUM(od.quantity) AS quantity_sold,
    ROUND(SUM(od.unitprice * od.quantity), 2) AS revenue
FROM northwind.employees e
JOIN northwind.orders o
    ON e.employeeid = o.employeeid
JOIN northwind.order_details od
    ON o.orderid = od.orderid
GROUP BY
    e.employeeid,
    e.first_name,
    e.last_name,
    e.title
ORDER BY revenue DESC;
