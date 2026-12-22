# Exploratory Data Analysis: Netflix Catalog

Data analysis project performed using **SQL (SQLite)** in **DBeaver** on the public *Netflix Movies and TV Shows* dataset from Kaggle.

## SQL Queries
* View all queries in [`netflix_analysis.sql`](./netflix_analysis.sql)

## Business Questions Answered

1. **Catalog Overview:** Total number of titles available in the catalog.
2. **Catalog Split:** Total number of titles classified specifically as Movies (`Movie`).
3. **Recent Releases:** Top 10 most recent movies released from 2020 onwards, ordered from newest to oldest.
4. **Brazilian Content Search:** Complete list of titles produced in Brazil ordered chronologically.
5. **Content Ratings:** Mapping of all unique age ratings (`rating`) present in the catalog.
6. **Genre & Period Filtering:** Documentaries released between 2018 and 2021.
7. **Data Quality Audit:** Identification of records missing director information (`NULL`).
8. **Historical Average:** Average release year across the entire catalog (rounded to a whole number).

## Tools & Dataset
* **SQL (SQLite)**
* **DBeaver**
* **Dataset:** [Netflix Movies and TV Shows (Kaggle)](https://kaggle.com "Dataset oficial Netflix Movies and TV Shows no Kaggle")
