-- 1. Total Transactions: How many total sales transactions are recorded in the dataset?
SELECT COUNT("Sales") AS total_sales
FROM "SuperMarket_Analysis";

-- 2. Unique Product Lines: What are all the unique product lines ('Product line') sold in the supermarket?
SELECT DISTINCT "Product line"
FROM "SuperMarket_Analysis";

-- 3. High-Rated Purchases: List the Invoice ID, City, and Rating of all transactions with a rating of 9.5 or higher, ordered from highest to lowest rating.
SELECT "Invoice ID", "City", "Rating"
FROM "SuperMarket_Analysis"
WHERE "Rating" >= 9.5
ORDER BY "Rating" DESC;

-- 4. Member Customers in Yangon: How many transactions were made by 'Member' customers ('Customer type') in the city of 'Yangon'?
SELECT COUNT("Customer type") AS member_yangon_transactions
FROM "SuperMarket_Analysis"
WHERE "Customer type" = 'Member' AND "City" = 'Yangon';

-- 5. E-wallet Payments: List the Invoice ID, Product line, and Sales amount for all purchases paid using 'Ewallet' where the quantity ('Quantity') was greater than 8.
SELECT "Invoice ID", "Product line", "Sales"
FROM "SuperMarket_Analysis"
WHERE "Payment" = 'Ewallet' AND "Quantity" > 8;

-- 6. Average Customer Rating: What is the average customer rating ('Rating') across all transactions (rounded to 2 decimal places)?
SELECT ROUND(AVG("Rating"), 2) AS average_rating
FROM "SuperMarket_Analysis";

-- 7. Electronic Accessories Filter: Find the Invoice ID, Unit price, and Quantity for all 'Electronic accessories' sales with a unit price between 50 and 80.
SELECT "Invoice ID", "Unit price", "Quantity"
FROM "SuperMarket_Analysis"
WHERE "Product line" = 'Electronic accessories'
AND "Unit price" BETWEEN 50 AND 80;

-- 8. Top 10 Highest Sales: What are the top 10 highest single sales ('Sales') in the dataset, showing Invoice ID, Product line, and Sales, ordered from highest to lowest?
SELECT "Invoice ID", "Product line", "Sales"
FROM "SuperMarket_Analysis"
ORDER BY "Sales" DESC
LIMIT 10;
