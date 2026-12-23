
# Exploratory Data Analysis: Supermarket Sales

Data analysis project performed using **SQL (SQLite)** in **DBeaver** on the public *Supermarket Sales* dataset from Kaggle.

## SQL Queries
* View all queries in [`supermarket_analysis.sql`](./supermarket_analysis.sql)

## Business Questions Answered

1. **Total Transactions:** Total number of sales transactions recorded in the dataset.
2. **Unique Product Lines:** Mapping of all unique product categories (`Product line`) sold in the supermarket.
3. **High-Rated Purchases:** Transactions with a customer rating of 9.5 or higher, ordered from highest to lowest.
4. **Member Customers in Yangon:** Total number of purchases made by `Member` customers in the city of Yangon.
5. **E-wallet Payments:** High-quantity purchases (more than 8 items) paid via `Ewallet`.
6. **Average Customer Rating:** Overall average customer rating across all transactions (rounded to 2 decimal places).
7. **Electronic Accessories Filter:** Sales within the `Electronic accessories` category with a unit price between 50 and 80.
8. **Top 10 Highest Sales:** The 10 highest single sales transactions (`Sales`), ordered from highest to lowest.

## Key Findings

1. **Total Transactions:** There are **1000** sales transactions recorded in total.
2. **Unique Product Lines:** Identified **6** distinct product lines (`Health and beauty`, `Electronic accessories`, `Home and lifestyle`, `Sports and travel`, `Food and beverages`, and `Fashion accessories`).
3. **High-Rated Purchases:** Found **3** transactions with a customer rating of 9.5 or higher.
4. **Member Customers in Yangon:** **190** transactions were completed by `Member` customers in Yangon.
5. **E-wallet Payments:** Found **68** transactions paid with `Ewallet` involving more than 8 items.
6. **Average Customer Rating:** The overall average customer rating is **6.97**.
7. **Electronic Accessories Filter:** Found **54** sales of `Electronic accessories` priced between 50 and 80 per unit.
8. **Top 10 Highest Sales:** The highest single transaction reached **$1042.65** (Invoice ID: `860-79-0874`).

## Tools & Dataset
* **SQL (SQLite)**
* **DBeaver**
* **Dataset:** [Supermarket Sales (Kaggle)](https://kaggle.com "Supermarket Sales Dataset no Kaggle")
