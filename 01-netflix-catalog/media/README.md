# Exploratory Data Analysis & Data Quality Audit: Netflix Catalog



<p align="justify">
Data analysis and data governance project performed using <strong>SQL (SQLite)</strong> in <strong>DBeaver</strong> and <strong>Tableau</strong>, utilizing the public <em>Netflix Movies and TV Shows</em> dataset from Kaggle.
</p>



## Interactive Dashboard Overview (2-Page Report)



 https://github.com/user-attachments/assets/193274c2-f56c-422d-88df-33898c8340ee 
 
<p align="justify">
<strong>Dashboard Scope:</strong> The interactive two-page report above translates all SQL queries into visual analytics. <strong>Page 1</strong> covers the macro catalog composition (<em>Movies vs. TV Shows</em>), <em>Age Rating Distribution</em>, and <em>Release Growth Trend (2000–2021)</em>. <strong>Page 2</strong> covers <em>Data Quality Auditing</em> (missing vs. populated director records), <em>Regional & Niche KPIs</em> (Brazil titles, 2018–2021 documentaries, and historical average release year), and the <em>Top 10 Genres</em> across the catalog.
</p>



---
## 1. Business Context & Objectives



<p align="justify">
The goal of this project is to evaluate Netflix's catalog composition, release trajectory, target audience maturity, regional footprint (Brazil), top genre concentrations, and underlying database integrity using SQL queries and multi-page visual analytics to derive actionable business insights.
</p>



---
## 2. SQL Queries & Business Questions Answered



<p align="justify">
View all documented queries in <a href="netflix_analysis.sql"><code>netflix_analysis.sql</code></a>:
</p>

<p align="justify">
• <strong>Catalog Overview & Split:</strong> Total volume of titles and ratio between Movies and TV Shows.<br>
 
• <strong>Recency & Catalog Age:</strong> Identification of the latest releases (2020+) and historical average release year.<br>

• <strong>Regional Strategy (Brazil):</strong> Chronological mapping of Brazilian productions.<br>

• <strong>Audience Segmentation:</strong> Mapping of all unique age ratings (<code>rating</code>) across the catalog.<br>

• <strong>Niche & Genre Expansion:</strong> Volume of documentaries released between 2018 and 2021, alongside Top 10 genre categories.<br>

• <strong>Data Quality Audit:</strong> Verification of missing director records (<code>NULL</code> vs. empty strings <code>''</code>).
</p>



---
## 3. Key Findings



### A. Catalog Macro Trends (Dashboard Page 1)


<p align="justify">
• <strong>Movie-Heavy Catalog:</strong> Out of <strong>8,807 total titles</strong>, <strong>6,131 (69.6%)</strong> are Movies, while <strong>2,676 (30.4%)</strong> are TV Shows.<br>
 
• <strong>Mature & Young-Adult Focus:</strong> Among the unique age ratings, the catalog is heavily concentrated at the top in mature and teen segments (<code>TV-MA</code> with 3,207 titles and <code>TV-14</code> with 2,160 titles), with minimal share in purely kids-oriented ratings (<code>TV-Y</code>, <code>G</code>).<br>

• <strong>Growth Surge & Contraction (2000–2021):</strong> Title releases grew rapidly starting in <strong>2014</strong>, reached a peak in <strong>2018 (1,147 titles)</strong>, and declined steadily through <strong>2021 (592 titles)</strong>. Interactive filtering confirms that <strong>this exact trajectory (post-2014 surge followed by a drop through 2021) also holds true within the highest-volume age ratings (<code>TV-MA</code> and <code>TV-14</code>)</strong>, showing they are the main drivers of the catalog's overall curve.
</p>



### B. Data Quality, Regional & Genre Deep-Dive (Dashboard Page 2 & SQL)


<p align="justify">
• <strong>Director Data Quality Audit:</strong> Out of 8,807 records, <strong>2,634 titles (29.9%)</strong> have missing director information while <strong>6,173 (70.1%)</strong> are populated. SQL auditing revealed that <code>0</code> records were stored strictly as SQL <code>NULL</code>—missing values were imported as empty strings (<code>''</code>), requiring standardization before running <code>IS NULL</code> or <code>COUNT()</code> aggregations.<br>
 
• <strong>Regional & Niche KPIs:</strong> Found <strong>97 titles produced in Brazil</strong> (starting chronologically from 2002, representing ~1.1% of the global catalog), <strong>354 documentaries</strong> released between 2018 and 2021, and an overall <strong>average release year of 2014</strong>.<br>

• <strong>Top Genre Concentration:</strong> International dramas and documentaries lead the catalog volume, topped by <em>Dramas, International Movies</em> (362 titles), <em>Documentaries</em> (359 titles), and <em>Stand-Up Comedy</em> (334 titles).<br>

• <strong>Latest Releases (2020+):</strong> Top recent movies in the dataset peaked in <strong>2021</strong>, including titles such as <em>My Little Pony: A New Generation</em>, <em>The Starling</em>, and <em>Je Suis Karl</em>.
</p>



---
## 4. Strategic Business & Governance Takeaways



<p align="justify">
• <strong>Data Governance Standard:</strong> Nearly 30% of catalog records lack director metadata stored as empty strings (<code>''</code>). Enforcing ETL validation rules to convert empty strings into true <code>NULL</code> values during CSV ingestion prevents silent inaccuracies in executive reporting.<br>
 
• <strong>Acquisition vs. Retention Balance:</strong> With nearly 70% of the catalog made up of Movies (one-time consumption), expanding TV Show investments represents a key lever to strengthen long-term subscriber retention.<br>

• <strong>Core Demographic Alignment:</strong> The heavy concentration in <code>TV-MA</code> and <code>TV-14</code>—and the fact that their release curves mirror the entire catalog's growth and 2021 contraction—confirms that strategic expansion and supply shifts directly center on young-adult and adult audiences.<br>

• <strong>Supply Contraction & Localization:</strong> The post-2018 decline through 2021 highlights supply constraints, while Brazil's small catalog footprint (97 titles) points to room for localized content expansion to drive regional engagement.
</p>



---
## 5. Tools & Dataset



<p align="justify">
• <strong>Database & Querying:</strong> SQL (SQLite), DBeaver<br>
 
• <strong>Data Visualization:</strong> Tableau (Interactive 2-Page Dashboard)<br>

• <strong>Dataset:</strong> Netflix Movies and TV Shows (Kaggle)
</p>
