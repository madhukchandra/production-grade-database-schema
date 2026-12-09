Section 1 — Project title, overview and objectives

# Production-Grade Database Schema

## Project Overview

This project demonstrates the transformation of a flat, denormalized Northwind dataset into a structured, relational PostgreSQL database following **Third Normal Form (3NF)** principles.

The project focuses on database design, data quality assessment, normalization, relational integrity, constraint implementation, and business reporting.

The original dataset contains 1,000 order-detail records across 31 columns, combining customer, employee, supplier, product, category, order, and transaction information in a single flat table.

The dataset was analyzed, decomposed into seven normalized relational tables, and connected through primary and foreign keys. Additional constraints and a reporting view were implemented to support data integrity and business analysis.

## Project Objectives

- Analyze and profile the original flat dataset.
- Identify entities, attributes, keys, and functional dependencies.
- Normalize the dataset into Third Normal Form (3NF).
- Design and implement a relational database schema in PostgreSQL.
- Establish primary keys and foreign-key relationships.
- Apply NOT NULL and CHECK constraints to enforce data integrity.
- Create a reporting view for employee sales performance.
- Validate database structure, relationships, and business metrics.
- Document the implementation through SQL scripts, an ER diagram, and validation screenshots.

Section 2 — Dataset and technology stack

## Dataset

The project uses the Northwind dataset provided as a CSV file (`Northwind.csv`).

### Source Data Characteristics

| Attribute | Details |
|---|---|
| Source format | CSV |
| Original records | 1,000 |
| Original columns | 31 |
| Database | PostgreSQL |
| Schema | `northwind` |
| Raw staging table | `tbl_northwind` |

The source data contains information about:

- Customers and their contact details
- Employees and job titles
- Orders and shipment information
- Products and inventory
- Suppliers and supplier contacts
- Product categories
- Order-detail transactions, including historical prices, quantities, and discounts

The original CSV was encoded in Windows-1252. A UTF-8 copy (`Northwind_UTF8.csv`) was created to ensure reliable import and character encoding in PostgreSQL. The original source file was preserved.

### Technology Stack

| Technology | Purpose |
|---|---|
| PostgreSQL | Relational database management |
| pgAdmin 4 | Database administration and SQL execution |
| Visual Studio Code | SQL development and project documentation |
| dbdiagram.io | Entity Relationship Diagram (ERD) design |
| Git and GitHub | Version control and project portfolio hosting |

Section 3 — Database normalization and schema design

## Database Normalization and Schema Design

The original flat dataset contained multiple entities and repeated descriptive attributes across order-detail records.

The data was analyzed and decomposed into seven relational tables to reduce redundancy and improve data integrity.

### Normalized Database Tables

| Table | Primary Key | Purpose |
|---|---|---|
| `customers_nw` | `customerid` | Stores customer and contact information |
| `employees` | `employeeid` | Stores employee names and job titles |
| `suppliers` | `supplierid` | Stores supplier and contact information |
| `categories` | `categoryid` | Stores product category information |
| `products` | `productid` | Stores product details, pricing, and inventory |
| `orders` | `orderid` | Stores order, customer, employee, and shipment information |
| `order_details` | `orderid`, `productid` | Stores individual products within orders, including historical prices, quantities, and discounts |

### Normalization Approach

**First Normal Form (1NF)**

- Ensured that attributes represent atomic values.
- Organized the source data into identifiable entities.
- Identified the order-detail records and their composite key.

**Second Normal Form (2NF)**

- Identified partial dependencies associated with the composite key `(orderid, productid)`.
- Separated order-level attributes from individual order-detail attributes.
- Moved product, customer, employee, supplier, and category information into their respective tables.

**Third Normal Form (3NF)**

- Identified transitive dependencies between descriptive attributes and their entity identifiers.
- Separated supplier and category information from product records.
- Separated customer and employee information from order records.
- Ensured that non-key attributes depend on the key, the whole key, and nothing but the key.

### Key Design Decisions

- `order_details` uses a composite primary key consisting of `orderid` and `productid`.
- Historical `unitprice` is stored in `order_details`, preserving the price at the time of the transaction.
- Current product price (`unitprice_1`) is stored in `products`.
- Order-level shipment and freight attributes are stored in `orders`.
- `shippeddate` remains nullable to accommodate orders that have not yet shipped.

### Entity Relationship Diagram

The database schema is represented by an ER diagram containing seven normalized entities and six foreign-key relationships.

![3NF Database Schema](documentation/3NF%20Database%20Schema.png)



Section 4 — Database constraints and referential integrity

## Database Constraints and Referential Integrity

Database constraints were implemented to enforce data validity and maintain consistency across the normalized tables.

### Primary Keys

Seven primary keys were implemented:

- `categories.categoryid`
- `customers_nw.customerid`
- `employees.employeeid`
- `suppliers.supplierid`
- `products.productid`
- `orders.orderid`
- `order_details(orderid, productid)` — composite primary key

### Foreign Keys

Six foreign-key relationships were implemented:

| Child Table | Foreign Key | Referenced Table |
|---|---|---|
| `orders` | `customerid` | `customers_nw.customerid` |
| `orders` | `employeeid` | `employees.employeeid` |
| `order_details` | `orderid` | `orders.orderid` |
| `order_details` | `productid` | `products.productid` |
| `products` | `categoryid` | `categories.categoryid` |
| `products` | `supplierid` | `suppliers.supplierid` |

### NOT NULL Constraints

A total of 36 NOT NULL constraints were implemented to ensure mandatory attributes cannot contain NULL values.

The `orders.shippeddate` column intentionally remains nullable because an order may not yet have been shipped.

### CHECK Constraints

Nine CHECK constraints were implemented to enforce business rules:

**Products**
- Product price must be non-negative.
- Stock quantity must be non-negative.
- Units on order must be non-negative.
- Reorder level must be non-negative.
- Discontinued status must be either 0 or 1.

**Order Details**
- Historical unit price must be non-negative.
- Quantity must be greater than zero.
- Discount must be between 0 and 1.

**Orders**
- Freight must be non-negative.

### Referential Integrity Validation

All six foreign-key relationships were checked for orphan records. The validation queries returned zero orphan records.

The database therefore passed the implemented referential integrity checks.

Section 5 — Reporting view and business analysis

## Reporting View and Business Analysis

A reporting view named `employee_record` was created to analyze employee sales performance using the normalized database tables.

### Employee Reporting View

The view joins:

- `employees`
- `orders`
- `order_details`

It calculates the following metrics for each employee:

- Employee name and job title
- Total quantity sold
- Total revenue generated

Revenue is calculated using the historical order-detail price multiplied by quantity:

`SUM(unitprice * quantity)`

The original exercise calculation is retained; discounts are not deducted from reported revenue.

### Employee Sales Performance

| Employee | Quantity Sold | Revenue |
|---|---:|---:|
| Margaret Peacock | 5,301 | 132,910.29 |
| Nancy Davolio | 3,741 | 92,335.38 |
| Janet Leverling | 3,421 | 86,548.05 |
| Andrew Fuller | 2,784 | 66,519.00 |
| Robert King | 1,881 | 59,541.60 |
| Laura Callahan | 2,639 | 56,056.00 |
| Steven Buchanan | 1,549 | 39,327.40 |
| Michael Suyama | 1,745 | 37,812.64 |
| Anne Dodsworth | 1,011 | 18,885.30 |

### Overall Sales Results

| Metric | Result |
|---|---:|
| Employees represented | 9 |
| Total quantity sold | 24,072 |
| Total revenue | 589,935.66 |

Margaret Peacock generated the highest revenue and sold the highest quantity of products among the nine employees.

### Shipment Performance

Shipment performance was analyzed by comparing actual shipment dates with required shipment dates.

| Metric | Result |
|---|---:|
| Total shipped orders | 378 |
| On-time shipments | 360 |
| Late shipments | 18 |
| Late shipment rate | 4.76% |
| Maximum shipment delay | 18 days |

These results provide an overview of employee sales performance and order fulfillment efficiency.

Section 6 — SQL scripts

## SQL Scripts

The `sql/` directory contains ten SQL scripts documenting the database implementation, source-data analysis, and validation process.

| Script | Description |
|---|---|
| `01_create_raw_table.sql` | Creates the raw staging table with the 31 source columns. |
| `02_data_quality_checks.sql` | Performs initial record-count, null, duplicate-key, discount, and date checks. |
| `03_create_normalized_tables.sql` | Defines the seven normalized relational tables and their primary keys. |
| `04_add_constraints.sql` | Defines foreign-key and CHECK constraints. |
| `05_create_reporting_view.sql` | Creates the employee sales performance reporting view. |
| `06_validate_database.sql` | Validates table counts, primary keys, foreign keys, CHECK constraints, NOT NULL constraints, and reporting results. |
| `07_profile_source_data.sql` | Profiles source-data volumes, value ranges, date distributions, and shipment performance. |
| `08_analyze_functional_dependencies.sql` | Tests the functional dependencies used to guide the normalization design. |
| `09_validate_referential_integrity.sql` | Checks for orphan records across all six foreign-key relationships. |
| `10_analyze_business_metrics.sql` | Analyzes employee, overall, monthly, product, and category sales, along with shipment performance. |
| `11_populate_normalized_tables.sql` | Populates the seven normalized tables from the raw staging table using distinct source records and primary-key conflict handling. |

"The scripts separate schema definition, data population, source-data profiling, integrity validation, and business analysis to make the project easier to review and maintain."

Section 7 — Project structure

## Project Structure

The repository is organized into separate directories for source data, database scripts, documentation, and validation evidence.

```text
production-grade-database-schema/
│
├── data/
│   ├── Northwind.csv
│   └── Northwind_UTF8.csv
│
├── documentation/
│   ├── 3NF Database Schema.png
│   └── screenshots/
│       ├── 01_3nf_erd.png
│       ├── 02_normalized_tables.png
│       ├── 03_primary_foreign_keys.png
│       ├── 04_check_constraints.png
│       ├── 05_employee_sales_performance.png
│       ├── 06_employee_sales_totals.png
│       ├── 07_shipment_performance.png
│       └── 08_project_structure.png
│
├── sql/
│   ├── 01_create_raw_table.sql
│   ├── 02_data_quality_checks.sql
│   ├── 03_create_normalized_tables.sql
│   ├── 04_add_constraints.sql
│   ├── 05_create_reporting_view.sql
│   ├── 06_validate_database.sql
│   ├── 07_profile_source_data.sql
│   ├── 08_analyze_functional_dependencies.sql
│   ├── 09_validate_referential_integrity.sql
│   └── 10_analyze_business_metrics.sql
│
└── README.md
```

### Directory Overview

- `data/` — Contains the original Northwind CSV and its UTF-8 converted copy.
- `documentation/` — Contains the database ER diagram and project screenshots.
- `sql/` — Contains the SQL scripts for schema creation, constraints, validation, and analysis.
- `README.md` — Documents the project objectives, design decisions, implementation, and results.


Section 8 — Data validation and quality results

## Data Validation and Quality Results

Multiple validation checks were performed against the raw source data and the normalized database to assess data quality, structural consistency, and referential integrity.

### Source Data Validation

| Validation | Result |
|---|---:|
| Source records | 1,000 |
| Source columns | 31 |
| Columns checked for NULL values | 31 |
| NULL values found | 0 |
| Duplicate `(orderID, productID)` combinations | 0 |
| Invalid order-date chronology records | 0 |

All 31 source columns were checked for NULL values. No missing values were identified in the imported dataset.

### Normalized Table Record Counts

| Table | Records |
|---|---:|
| `categories` | 8 |
| `customers_nw` | 85 |
| `employees` | 9 |
| `suppliers` | 29 |
| `products` | 77 |
| `orders` | 378 |
| `order_details` | 1,000 |
| **Total** | **1,586** |

### Database Integrity Results

| Validation | Expected Result | Outcome |
|---|---|---|
| Primary keys | 7 correctly defined | Passed |
| Foreign keys | 6 correctly defined | Passed |
| Foreign-key orphan checks | 0 orphan records | Passed |
| CHECK constraints | 9 validated constraints | Passed |
| NOT NULL constraints | 36 mandatory columns | Passed |
| CHECK constraint enforcement tests | Invalid values rejected | Passed |

All six foreign-key relationships returned zero orphan records. The nine CHECK constraints were confirmed as validated by PostgreSQL.

### Source Data Observations

Additional profiling established:

- Discount values range from 0.00 to 0.25.
- Current product prices range from 2.50 to 263.50.
- Historical order-detail prices range from 2.00 to 263.50.
- Freight values range from 0.12 to 1,007.64.
- The dataset contains 18 late shipments out of 378 shipped orders.

The validation process confirmed that the normalized database reflects the identified source-data relationships and satisfies the implemented integrity rules.


Section 9 — Project limitations and design considerations

## Design Considerations and Scope

The following decisions were made to keep the database design consistent with the available source data and the project requirements.

### Raw Data Preservation

The original source CSV was preserved. A UTF-8 copy was created for reliable PostgreSQL import.

The imported source data is retained in `northwind.tbl_northwind`, which serves as the project's raw staging table.

A separate pre-existing table, `northwind.tblnorthwind`, was left untouched and excluded from this project's implementation.

### Shipment Information

The source dataset contains a `shipVia` identifier but does not provide descriptive shipper information.

For this reason, `shipVia` remains an attribute of the `orders` table. A separate shippers entity was not introduced without sufficient source data.

### Revenue Calculation

Revenue is calculated using historical order-detail prices multiplied by quantities:

`unitprice * quantity`

Discounts are not deducted from the reported revenue because the original exercise calculation was retained.

### Data Completeness

Although the imported dataset contains no NULL values, `orders.shippeddate` remains nullable in the normalized schema to support orders that have not yet been shipped.

### Project Scope

This project focuses on relational database design and SQL-based analysis. It covers:

- Source-data profiling
- Database normalization
- PostgreSQL schema implementation
- Primary and foreign keys
- Data integrity constraints
- Reporting views
- SQL validation and business analysis
- Technical documentation

Automated ingestion pipelines, Python-based transformations, orchestration, and workflow scheduling are outside the scope of this project and can be addressed in subsequent data engineering projects.

