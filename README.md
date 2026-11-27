# SQL Practice & Relational Database Projects

A collection of relational database schemas, synthetic multi-table datasets, and solved SQL query assignments built and tested in **MySQL 8.0+**. This repository covers database modeling, DDL/DML setup scripts, filtering, aggregations, set operations, subqueries, and analytical querying across HR, E-Commerce, and Supply Chain domains.

---

## Repository Structure

```text
sql_projects/
├── README.md
├── hr_analytics/
│   ├── hr_database_1500_records.sql         # 6-table HR Management schema & 1,500 records
│   └── hr_assignment.sql                    # 63 solved SQL queries (Operators, GROUP BY, Subqueries, UNION)
├── northwind_sales/
│   ├── northwind_setup.sql                  # Core 6-table Northwind schema & sample records
│   ├── northwind.sql                        # Scaled Northwind database (1,000 records per table)
│   └── northwind_extra_data.sql             # Additive dataset expanding customers, employees & products
└── business_management/
    └── business_management_1500_records.sql # 6-table Retail & Payments schema & 1,500 records
```

---

## Databases & Scripts Included

### 1. HR Management & Analytics (`hr_analytics/`)
* **`hr_database_1500_records.sql`**: Creates the `hr_management` database with 1,500 relational records distributed across 6 normalized tables:
  * `departments` (10) & `jobs` (20)
  * `employees` (300) — includes self-referencing `manager_id` hierarchies, employment types, and salary bands
  * `attendance` (600) — check-in/check-out timestamps and hours worked
  * `payroll` (300) — basic salary, allowances, deductions, and net pay
  * `performance_reviews` (270) — ratings (`1.0`–`5.0`) and reviewer mappings
* **`hr_assignment.sql`**: Contains **63 solved SQL queries** covering:
  * Logical & pattern-matching operators (`BETWEEN`, `IN`, `LIKE`, `IS NULL`)
  * Departmental & role-based aggregations (`GROUP BY`, `HAVING`, `COUNT`, `AVG`, `MIN`, `MAX`, `SUM`)
  * Scalar, multi-row (`ANY`, `ALL`), and correlated subqueries (`EXISTS`)
  * Set operations (`UNION` vs. `UNION ALL`)

### 2. Northwind Trading & Supply Chain (`northwind_sales/`)
* **`northwind_setup.sql`**: Initializes the standard `northwind` database (`Categories`, `Suppliers`, `Products`, `Customers`, `Employees`, `Orders`) formatted for beginner-to-intermediate query exercises.
* **`northwind.sql`**: Creates a high-volume `northwind_1000` training database with 1,000 records per table (including `OrderDetails`, self-referencing `ReportsTo` employee hierarchies, and join-performance indexes).
* **`northwind_extra_data.sql`**: Additive script for `northwind_1000` that inserts additional customers, managers, products, and multi-line orders to test edge cases such as inactive customers and discount calculations.

### 3. Business & Retail Management (`business_management/`)
* **`business_management_1500_records.sql`**: Creates the `business_management` database with 1,500 records across 6 tables (`categories`, `customers`, `products`, `orders`, `order_details`, and `payments`), complete with `CHECK` constraints, line-item discount modeling (`quantity * unit_price - discount`), and starter analytical queries.

---

## How to Run Locally

1. **Clone the repository:**
   ```bash
   git clone https://github.com/zulmurdock/sql_projects.git
   cd sql_projects
   ```

2. **Load any database into MySQL 8.0+:**
   ```bash
   mysql -u root -p < hr_analytics/hr_database_1500_records.sql
   mysql -u root -p < business_management/business_management_1500_records.sql
   mysql -u root -p < northwind_sales/northwind_setup.sql
   ```
   *(Alternatively, open any `.sql` file directly in **MySQL Workbench** and execute the script.)*

3. **Run the solved queries:**
   * Open `hr_analytics/hr_assignment.sql` in your SQL client to execute the 63 solved HR queries.

---

## Key SQL Concepts Demonstrated
* **Schema Design & Integrity:** Primary/Foreign Keys, self-referencing joins, `UNIQUE` constraints, indexing, and `CHECK` validations.
* **Data Filtering & Sorting:** `WHERE`, `IN`, `BETWEEN`, wildcard `LIKE`, `NULL` handling, and multi-column `ORDER BY`.
* **Aggregations:** `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, and post-aggregation filtering with `HAVING`.
* **Advanced Querying:** Correlated subqueries, `ANY`/`ALL` comparisons, `EXISTS`/`NOT EXISTS`, and `UNION`/`UNION ALL`.
