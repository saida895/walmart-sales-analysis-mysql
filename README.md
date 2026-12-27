# Walmart Sales Analysis using MySQL

## Project Overview

This project focuses on analysing Walmart weekly sales data using MySQL. The objective is to explore sales performance across stores, departments, time periods, and holiday periods to identify useful business insights.

## Dataset

- **Source:** [Walmart Sales Forecast Dataset – Kaggle](https://www.kaggle.com/datasets/aslanahmedov/walmart-sales-forecast)
- **Sales records imported:** 195,411
- **Stores reference records:** 45
- **Features records:** 8,190

*Note: The analysis is based on the sales records imported for this project.*

## Database Structure

The project uses three main tables:

1. **stores** – Contains store information, including store type and size.
2. **train** – Contains weekly sales information by store and department.
3. **features** – Contains additional factors such as temperature, fuel price, markdowns, CPI, and unemployment.

The tables are connected using primary keys and foreign keys.

### Entity Relationship Diagram

![Walmart Sales Analysis ER Diagram](ERdiagram(Walmart).mwb)

## Tools Used

- MySQL
- MySQL Workbench
- Kaggle Dataset

## SQL Concepts Used

- Database and table creation
- Primary keys and foreign keys
- Data cleaning and handling NULL values
- Aggregate functions (SUM, AVG, COUNT, MAX, MIN)
- GROUP BY and ORDER BY
- INNER JOIN and LEFT JOIN
- CASE statements
- Subqueries
- Common Table Expressions (CTEs)
- Window functions (RANK)

## Key Findings

- Total weekly sales in the imported data were approximately **3.48 billion**.
- Store 2 recorded the highest total sales among the stores in the imported sales data.
- Department 38 recorded the highest total sales.
- The year 2010 had the highest total sales in the imported data.
- Average weekly sales were higher during non-holiday weeks than holiday weeks.

## Recommendations

- Investigate the factors contributing to the strong sales performance of Store 2 and Department 38.
- Study sales patterns to support better inventory and staff planning.
- Analyse holiday and non-holiday sales patterns to improve promotional strategies.

## Project Files

- `schema.sql` – Database and table creation scripts.
- `queries.sql` – SQL queries used for data analysis.
- `er_diagram.png` – Entity Relationship Diagram.

## Conclusion

This project helped me practise SQL for data preparation, querying, and analysis. It also helped me understand how relational databases can be used to explore sales data and identify business insights.
## Author

**Saida**

GitHub: [@saida895](https://github.com/saida895)
