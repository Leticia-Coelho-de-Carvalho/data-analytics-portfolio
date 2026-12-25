
https://github.com/user-attachments/assets/6067343a-8cf8-4131-acb3-839010e6edf2
# Exploratory Data Analysis & Segment Audit: Supermarket Sales

<p align="justify">
Data analysis and commercial segment audit project performed using <strong>SQL (SQLite)</strong> in <strong>DBeaver</strong> and <strong>Tableau Public</strong>, utilizing the public <em>Supermarket Sales</em> dataset from Kaggle.
</p>


## Interactive Dashboard Overview (2-Page Report)


https://github.com/user-attachments/assets/b1681ad5-75ea-48a5-b871-9182116ae4f7


<p align="justify">
<strong>Live Interactive Dashboard:</strong> <a href="[[(https://public.tableau.com/shared/5Y8CNRHYN?:display_count=n&:origin=viz_share_link)]">Explore the 2-Page Report on Tableau Public</a><br><br>
<strong>Dashboard Scope:</strong> The interactive two-page report above translates all SQL queries into visual analytics. <strong>Page 1</strong> covers the macro operational overview (<em>Total Transactions</em>, <em>Average Customer Rating</em>, and <em>Member Sales in Yangon</em>), <em>Sales Performance by Product Line</em>, and <em>Customer Segmentation by City (Member vs. Normal)</em>. <strong>Page 2</strong> covers <em>High-Value & Segment Auditing</em> (<em>High-Rated Purchases >= 9.5</em>, <em>Bulk E-wallet Orders > 8 Items</em>, and <em>Mid-Range Electronics $50–$80</em>), alongside the <em>Top 10 Highest Single Sales (Invoice ID)</em> and <em>Payment Method Share in Bulk Orders</em>.
</p>


---
## 1. Business Context & Objectives

<p align="justify">
The goal of this project is to evaluate supermarket retail performance, product line demand distribution, customer loyalty program adoption across branches (Yangon, Mandalay, and Naypyitaw), high-value single-invoice transactions, and digital payment behavior in bulk purchases using SQL queries and multi-page visual analytics to derive actionable commercial insights.
</p>

---
## 2. SQL Queries & Business Questions Answered

<p align="justify">
View all documented queries in <a href="sql/supermarket_sales_analysis.sql"><code>supermarket_sales_analysis.sql</code></a>:
</p>

<p align="justify">
• <strong>Operational Volume & Satisfaction:</strong> Total transaction volume and overall average customer rating across all branches.<br>

• <strong>Catalog & Category Distribution:</strong> Identification of all distinct product lines and transaction volume per category.<br>

• <strong>Regional Loyalty Performance:</strong> Segmentation of registered <em>Member</em> vs. walk-in <em>Normal</em> customers by city, with targeted filtering for Yangon.<br>

• <strong>Customer Satisfaction Benchmarking:</strong> Volume of high-rated transactions achieving a score of 9.5 or higher.<br>

• <strong>Payment Behavior in Bulk Baskets:</strong> Filtering of large orders (> 8 items) paid via digital wallet (<em>Ewallet</em>) compared against <em>Cash</em> and <em>Credit card</em>.<br>

• <strong>Mid-Range Electronics Niche:</strong> Identification of <em>Electronic accessories</em> transactions priced between $50 and $80 per unit.<br>

• <strong>Top Single-Invoice Ranking:</strong> Extraction of the Top 10 highest single-receipt sales ordered by total invoice amount.
</p>



---
## 3. Key Findings



### A. Executive Overview & Customer Segmentation (Dashboard Page 1)

<p align="justify">
• <strong>Consistent Volume & Service Quality:</strong> Out of <strong>1,000 total transactions</strong>, the chain achieved an overall <strong>average customer rating of 6.97</strong> (on a 4.0 to 10.0 scale), reflecting uniform service quality across all three cities.<br>

• <strong>Balanced 6-Category Portfolio:</strong> Demand is evenly distributed across <strong>6 distinct product lines</strong>, led by <em>Fashion accessories</em> (178 transactions), <em>Food and beverages</em> (174 transactions), and <em>Electronic accessories</em> (170 transactions), followed by <em>Sports and travel</em> (166), <em>Home and lifestyle</em> (160), and <em>Health and beauty</em> (152).<br>

• <strong>Loyalty Program Dominance Across Cities:</strong> Registered <em>Member</em> shoppers outperform <em>Normal</em> walk-in customers in every branch, recording <strong>190 transactions in Yangon</strong>, <strong>194 in Naypyitaw</strong>, and <strong>181 in Mandalay</strong>. Interactive cross-filtering confirms that loyalty members drive the majority of transaction volume across the top-performing product lines.
</p>



### B. High-Value Audit & Purchasing Behavior (Dashboard Page 2 & SQL)



<p align="justify">
• <strong>Peak Satisfaction Transactions:</strong> A total of <strong>93 transactions</strong> achieved top customer satisfaction scores of <strong>9.5 or higher</strong>, establishing an operational benchmark for high-performing checkout experiences.<br>

• <strong>High Digital Wallet Adoption in Bulk Orders:</strong> Among high-volume purchases (> 8 items per basket), <strong>Ewallet</strong> accounted for <strong>68 transactions</strong>, standing alongside <em>Cash</em> (73) and <em>Credit card</em> (70) as a primary payment method for large baskets.<br>

• <strong>Mid-Ticket Electronics Demand:</strong> The <em>Electronic accessories</em> category priced between <strong>$50 and $80</strong> per unit generated <strong>54 transactions</strong>, confirming steady consumer appetite for mid-range tech items.<br>

• <strong>Top Single-Invoice Revenue Concentration:</strong> The highest single receipt reached <strong>$1,042.65</strong> (<code>Invoice ID: 860-79-0874</code>), followed closely by <strong>$1,039.29</strong> (<code>687-47-8271</code>) and <strong>$1,022.39</strong> (<code>744-16-7898</code>)—all driven by maximum basket sizes of 10 units per invoice.
</p>

---


## 4. Strategic Business & Governance Takeaways

<p align="justify">
• <strong>Data Type & Locale Standardization:</strong> During ingestion into BI tools, decimal separators in fields such as <code>Rating</code> and <code>Sales</code> require explicit locale standardization (dot vs. comma) to prevent silent aggregation discrepancies between SQL engines and visualization layers.<br>

• <strong>Targeted E-wallet Incentives for Large Baskets:</strong> With 68 bulk orders (> 8 items) already utilizing E-wallet payments, launching progressive digital wallet cashback tiers on 9+ item baskets can accelerate checkout speed and increase average order value.<br>

• <strong>Loyalty Program Expansion in Mandalay:</strong> While Naypyitaw (194) and Yangon (190) lead in member transactions, Mandalay (181) trails slightly—creating an opportunity to deploy targeted point-of-sale membership sign-up incentives to convert walk-in shoppers.<br>

• <strong>Bundling Strategy for Mid-Range Electronics:</strong> Capitalizing on the 54 mid-ticket transactions ($50–$80) in <em>Electronic accessories</em> through accessory cross-sell bundles can replicate the 10-unit basket dynamics seen in the Top 10 highest-value invoices.
</p>

---


## 5. Tools & Dataset

<p align="justify">
• <strong>Database & Querying:</strong> SQL (SQLite), DBeaver<br>

• <strong>Data Visualization:</strong> Tableau Public (Interactive 2-Page Dashboard)<br>

• <strong>Dataset:</strong> Supermarket Sales (Kaggle)
</p>
