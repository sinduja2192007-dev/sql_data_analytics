# Week 2: SQL for Data Analysis

Mini project that queries a sample sales database to find **top customers** and **average order values**.

## Topics covered
- Basic queries: `SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`
- Aggregations: `SUM`, `AVG`, `COUNT`
- `JOIN`s, subqueries, `CASE` statements

## Database
Two tables: `customers` (customer_id, name, city) and `orders` (order_id, customer_id, order_date, amount).

## How to run
1. Open [DB Browser for SQLite](https://sqlitebrowser.org/) or any online SQL editor (e.g. SQLiteOnline).
2. Paste the contents of `week2_sql_analysis.sql` and run it.

## Key results
| Analysis | Result |
|---|---|
| Total orders / revenue / average | 7 / 9200 / 1314.29 |
| Top customers | Priya (4300), Arun (4000), Karthik (600) |
| Avg order value per customer | Priya 2150.00, Arun 1333.33, Karthik 600.00, Divya 300.00 |
| Orders above overall average | 103, 105, 106 |
| Tiers | Priya Gold, Arun Gold, Karthik Bronze, Divya Bronze |
| Customers with no orders | Meena |

## Output screenshots
Screenshots of the query results from DB Browser for SQLite:

![Top customers and average order value](output.png)

> Add your screenshot(s) to the repository root with the file name `output.png`. For several screenshots, name them `output1.png`, `output2.png`, and so on, then add a line like `![Description](output2.png)` for each one.

## Author
Sinduja C
