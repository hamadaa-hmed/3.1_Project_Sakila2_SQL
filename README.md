# Sakila Database Analysis – SQL Project

## Project Overview
This project explores the **Sakila sample database** using SQL. It focuses on extracting business-oriented information from a DVD rental business, including customer activity, rental transactions, payments, films, categories, actors, inventory, and staff performance.

The project contains **32 SQL exercises/queries** organized into six parts, progressing from relational joins to subqueries, window functions, ranking, and CTE-based analysis.

## Database
- **Database:** Sakila
- **Domain:** DVD rental business
- **Main tables used:** `customer`, `rental`, `payment`, `film`, `language`, `film_category`, `category`, `actor`, `film_actor`, `inventory`, `staff`, and `address`.

## SQL Skills Demonstrated

- **Joins:** `INNER JOIN`, `LEFT JOIN`, and `RIGHT JOIN`
- **Subqueries:** scalar and nested subqueries, including `IN`
- **Aggregations:** `SUM`, `COUNT`, and `AVG`
- **Grouping and filtering:** `GROUP BY`, `HAVING`, and `WHERE`
- **Window functions:** `ROW_NUMBER()`, `RANK()`, and `DENSE_RANK()`
- **Common Table Expressions (CTEs):** `WITH`
- **Partitioning and ordering:** `PARTITION BY` and `ORDER BY`

## Analysis Areas

### 1. Customer Activity
- Connect customers with their rental records.
- Retrieve customer payment histories.
- Rank customers by the amount they have paid.
- Rank customers by rental transaction count.
- Identify customers whose total payments exceed the average customer total.

### 2. Film Catalog
- Connect films with their language and category.
- Explore the relationship between films and actors.
- Identify films with rental rates or runtimes above the overall average.
- Rank films by runtime and rental rate.
- Find the top three longest films within each rating group.

### 3. Revenue and Payments
- Retrieve payment transactions with customer details.
- Identify payments above the average payment amount.
- Calculate total payments by customer.
- Rank customers based on total payment value.

### 4. Staff and Rental Operations
- Connect staff members with payment records.
- Count rental transactions handled by each staff member.
- Rank staff members by rental transaction volume.

### 5. Inventory
- Connect films to inventory records.
- Examine films that have matching inventory entries and retain films with no matching inventory record in the left-join result.

### 6. Advanced SQL Analysis
- Use window functions to rank records globally and within groups.
- Apply `PARTITION BY` to compare films or customer activity within relevant groups.
- Use a CTE to make a ranked-film result reusable and filter it to the top three rows per rating.

## Key Analytical Insights Supported by the Queries

The SQL script is designed to answer questions such as:

1. Which customers generate the highest total payment value?
2. Which customers have the highest number of rental transactions?
3. Which staff members process the most rentals?
4. Which films have rental rates above the catalog average?
5. Which films are longer than the average film runtime?
6. What are the three longest films in each rating group?
7. Which film categories contain the films returned by the category joins?
8. Which payments are higher than the average payment amount?
9. Which customers spend more than the average total spend per customer?
10. Which films have no matching inventory record in the left-join output?

**Important:** The uploaded SQL file contains query statements, not exported query results. Therefore, this README describes the questions and analytical capabilities of the queries; it does not claim specific top customers, revenue totals, rankings, or other numerical findings.

## Project Structure

```text
Sakila-SQL-Analysis/
│
├── Project SQL 2.sql
└── README.md
```

## How to Run
1. Install or open a MySQL environment.
2. Load the Sakila sample database.
3. Open `Project SQL 2.sql` in MySQL Workbench or another compatible SQL editor.
4. Execute the queries section by section.
5. Review the result sets to answer the analytical questions.

## Conclusion
This project demonstrates practical SQL skills for exploring a relational business database and turning transactional data into useful analytical questions. It provides practice with joins, subqueries, aggregations, CTEs, and window functions—core techniques used in data analysis.

---

**Author:** Hamada Ahmed  
**Project Type:** SQL Data Analysis  
**Database:** Sakila
