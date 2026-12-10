# SQL Server Practice – Sales & Library Databases

T-SQL practice sets I solved on two small relational databases. Each file creates its own database, tables and sample data, then lists the questions with my solution under each one.

## Files

| File | Database | Queries | Topics |
|---|---|---|---|
| `01-sales-database.sql` | Sales: departments, employees, customers, products, orders, order items | 17 | JOINs, self join, GROUP BY / HAVING, subqueries, CTEs, ROW_NUMBER, RANK, LAG, running totals, view, scalar function |
| `02-library-database.sql` | Library: genres, books, members, loans | 8 | LEFT JOIN, NOT EXISTS, COUNT DISTINCT, date calculations (DATEDIFF), comparison to an average, RANK with ties, LAG on grouped data, view with CASE logic |

## Topics Covered

- **Joins:** INNER JOIN, LEFT JOIN (including rows with no matches), self join
- **Aggregation:** GROUP BY, HAVING, COUNT DISTINCT, conditional filtering by status and date
- **Subqueries:** NOT EXISTS, comparison against an aggregated average
- **CTEs:** multi-step queries, including chained CTEs
- **Window functions:** ROW_NUMBER, RANK (handling ties), LAG, SUM() OVER for running totals
- **NULL handling:** ISNULL, CASE, LEFT JOIN results, open (unreturned) loans
- **Database objects:** views and a scalar user-defined function

## Example Questions

- For each customer, show their largest completed order (CTE + ROW_NUMBER).
- Show the top 2 highest-paid employees in each department, including ties (RANK).
- For each genre, show the most borrowed book, including ties.
- Show monthly loans and the change from the previous month (LAG).
- Create a view of open loans with days overdue, and find members with more than one open loan.

## How to Run

1. Open a file in SQL Server Management Studio (SSMS).
2. Run the setup section at the top. It creates the database, the tables and the sample data.
3. Run any solution by selecting it and pressing **F5**.

Requirements: SQL Server (any recent edition, including Express) and SSMS or Azure Data Studio.
