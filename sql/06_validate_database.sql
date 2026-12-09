
-- Project: Production-Grade Database Schema
-- Purpose: Validate normalized database tables
-- Schema: northwind


-- 1. Verify normalized table record counts

SELECT 'categories' AS table_name, COUNT(*) AS record_count
FROM northwind.categories

UNION ALL

SELECT 'customers_nw', COUNT(*)
FROM northwind.customers_nw

UNION ALL

SELECT 'employees', COUNT(*)
FROM northwind.employees

UNION ALL

SELECT 'suppliers', COUNT(*)
FROM northwind.suppliers

UNION ALL

SELECT 'products', COUNT(*)
FROM northwind.products

UNION ALL

SELECT 'orders', COUNT(*)
FROM northwind.orders

UNION ALL

SELECT 'order_details', COUNT(*)
FROM northwind.order_details

ORDER BY table_name;


-- 2. Verify primary-key definitions (This verifies all seven primary keys, including the composite key on order_details.)

SELECT
    tc.table_name,
    string_agg(
        kcu.column_name,
        ', ' ORDER BY kcu.ordinal_position
    ) AS primary_key_columns
FROM information_schema.table_constraints tc
JOIN information_schema.key_column_usage kcu
    ON tc.constraint_name = kcu.constraint_name
    AND tc.constraint_schema = kcu.constraint_schema
WHERE tc.constraint_type = 'PRIMARY KEY'
  AND tc.constraint_schema = 'northwind'
GROUP BY tc.table_name
ORDER BY tc.table_name;

-- 3. Verify foreign-key relationships (This returns the 6 verified foreign-key relationships.)

SELECT
    tc.table_name AS child_table,
    kcu.column_name AS child_column,
    ccu.table_name AS parent_table,
    ccu.column_name AS parent_column
FROM information_schema.table_constraints tc
JOIN information_schema.key_column_usage kcu
    ON tc.constraint_name = kcu.constraint_name
    AND tc.constraint_schema = kcu.constraint_schema
JOIN information_schema.constraint_column_usage ccu
    ON tc.constraint_name = ccu.constraint_name
    AND tc.constraint_schema = ccu.constraint_schema
WHERE tc.constraint_type = 'FOREIGN KEY'
  AND tc.constraint_schema = 'northwind'
ORDER BY tc.table_name, kcu.column_name;


-- 4. Verify CHECK and NOT NULL constraints (This returns the 9 business-rule CHECK constraints)

SELECT
    tc.table_name,
    tc.constraint_name,
    cc.check_clause
FROM information_schema.table_constraints tc
JOIN information_schema.check_constraints cc
    ON tc.constraint_name = cc.constraint_name
    AND tc.constraint_schema = cc.constraint_schema
WHERE tc.table_schema = 'northwind'
  AND tc.constraint_type = 'CHECK'
  AND tc.constraint_name NOT LIKE '%not_null'
ORDER BY tc.table_name, tc.constraint_name;


-- 5. Verify NOT NULL constraints (36 expected)

SELECT
    table_name,
    column_name,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'northwind'
  AND is_nullable = 'NO'
ORDER BY table_name, ordinal_position;



-- 6. Verify employee reporting view and aggregate totals

SELECT
    COUNT(*) AS employee_records,
    SUM(quantity_sold) AS total_quantity_sold,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM northwind.employee_record;



-- 7. Display employee sales performance

SELECT *
FROM northwind.employee_record
ORDER BY revenue DESC;

