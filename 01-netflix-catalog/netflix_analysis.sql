-- 1. Catalog Overview: How many total titles are available in the catalog?

SELECT COUNT(*) AS total_titles
FROM "netflix_titles";

-- 2. Catalog Split: How many titles are classified as Movies ('Movie')?

SELECT COUNT(*) AS total_movies
FROM "netflix_titles"
WHERE "type" = 'Movie';

-- 3. Recent Releases: What are the top 10 most recent movies released from 2020 onwards, ordered from newest to oldest?

SELECT "title", "listed_in", "release_year"
FROM "netflix_titles"
WHERE "type" = 'Movie' AND "release_year" >= 2020
ORDER BY "release_year" DESC
LIMIT 10;

-- 4. Brazilian Content Search: List all titles produced in Brazil ('Brazil'), ordered by release year.

SELECT "title", "type", "release_year"
FROM "netflix_titles"
WHERE "country" LIKE '%Brazil%'
ORDER BY "release_year" ASC;

-- 5. Content Ratings: What are all the unique age ratings ('rating') present in the catalog?

SELECT DISTINCT "rating"
FROM "netflix_titles"
ORDER BY "rating" ASC;

-- 6. Genre Filtering: Find all documentaries ('Documentaries' in the 'listed_in' column) released between 2018 and 2021.

SELECT "title", "release_year", "listed_in"
FROM "netflix_titles"
WHERE "listed_in" LIKE '%Documentaries%'
AND "release_year" BETWEEN 2018 AND 2021;

-- 7. Data Quality Audit: How many titles are missing the director's name (NULL)?

SELECT COUNT(*) AS missing_director
FROM "netflix_titles"
WHERE "director" IS NULL;

-- 8. Historical Average: What is the average release year of all titles in the catalog (rounded to a whole number)?
SELECT ROUND(AVG("release_year"), 0) AS average_release_year
FROM "netflix_titles";
