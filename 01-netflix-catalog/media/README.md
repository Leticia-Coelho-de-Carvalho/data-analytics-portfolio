Exploratory Data Analysis & Data Quality Audit: Netflix Catalog

Data analysis and data governance project performed using SQL (SQLite) in DBeaver and Tableau, utilizing the public Netflix Movies and TV Shows dataset from Kaggle.

Interactive Dashboard Demo


https://github.com/user-attachments/assets/193274c2-f56c-422d-88df-33898c8340ee 


1. Business Context & Objectives

The goal of this analysis is to evaluate Netflix's catalog composition, regional content strategy (focusing on Brazil), target audience maturity, and underlying database integrity to support content acquisition and data governance decisions.

2. SQL Queries & Business Questions Answered

View all documented queries in netflix_analysis.sql
• Catalog Overview & Split: Total volume of titles and ratio between Movies and TV Shows.
• Recency & Catalog Age: Identification of the latest releases (2020+) and historical average release year.
• Regional Strategy (Brazil): Chronological mapping of Brazilian productions to assess local market penetration.
• Audience Segmentation: Mapping of all unique age ratings (rating) across the platform.
• Niche Expansion: Volume of documentaries released between 2018 and 2021.
• Data Quality Audit: Verification of missing director records (NULL vs. empty strings).

3. Key Findings

• Movie-Heavy Catalog: Out of 8,807 total titles, 6,131 (69.6%) are Movies, while 2,676 (30.4%) are TV Shows.
• Mature Audience Focus: Identified 17 unique age ratings, with heavy concentration in mature/teen segments (TV-MA, TV-14, R).
• Modern Catalog Profile: The average release year across the entire catalog is 2014, with top recent releases peaking in 2021 (e.g., My Little Pony: A New Generation, The Starling, Je Suis Karl).
• Emerging Local Market: Found 97 titles produced in Brazil (starting from 2002), representing roughly 1.1% of the global catalog.
• Strong Documentary Pipeline: 354 documentaries were added between 2018 and 2021, confirming strong investment in non-fiction content.
• Data Governance Insight: 0 records were stored as strict SQL NULL; missing director values were imported as empty strings (''), which can distort standard COUNT() and IS NULL aggregations if untreated.

4. Strategic & Data Governance Recommendations (Business View)

• Data Engineering / Governance: Implement an ETL validation rule to standardize empty strings ('') into true NULL values during CSV ingestion to prevent silent errors in executive reporting.
• Content Strategy (LATAM): With Brazilian titles representing only ~1.1% of the catalog despite Brazil being a top global streaming market, there is a high-ROI opportunity to expand local productions to improve subscriber retention.
• Retention vs. Acquisition: Since ~70% of the catalog consists of Movies (one-off consumption), increasing TV Show and multi-episode Documentary investments can boost long-term user engagement.

5. Tools & Dataset

• Database & Querying: SQL (SQLite), DBeaver
• Data Visualization: Tableau
• Dataset: Netflix Movies and TV Shows (Kaggle)
