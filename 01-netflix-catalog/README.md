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
   
## Key Findings

1. **Catalog Overview:** There are **8,807** titles available in total across the catalog.
2. **Catalog Split:** **6,131** titles are classified specifically as Movies (`Movie`).
3. **Recent Releases (2020+):** All top 10 most recent movies in the dataset were released in **2021** (the latest year covered by the dataset), including titles such as *My Little Pony: A New Generation*, *The Starling*, and *Je Suis Karl*.
4. **Brazilian Content Search:** Found **97** titles produced in Brazil, starting chronologically from **2002**.
5. **Content Ratings:** Identified **17** unique age ratings (`rating`) across the catalog (such as `TV-MA`, `TV-14`, `PG-13`, and `R`, among others).
6. **Genre & Period Filtering (2018–2021):** Found **354** documentaries released between 2018 and 2021.
7. **Data Quality Audit:** **0** titles are stored strictly as SQL `NULL` (missing values in this CSV import are represented as empty strings `''` rather than `NULL`).
8. **Historical Average:** The average release year of all titles in the catalog is **2014**.

## Tools & Dataset
* **SQL (SQLite)**
* **DBeaver**
* **Dataset:** [Netflix Movies and TV Shows (Kaggle)](https://kaggle.com "Dataset oficial Netflix Movies and TV Shows no Kaggle")
* * **Data Source:** [Kaggle - Netflix Movies and TV Shows](https://kaggle.com)


