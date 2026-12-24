-- 1. Albums and Artists: List the title of all albums alongside the name of their respective artist.

SELECT "albums"."Title", "artists"."Name"
FROM "albums"
JOIN "artists" ON "artists"."ArtistId" = "albums"."ArtistId";

-- 2. Tracks and Genres: List the name of all tracks alongside their music genre.

SELECT "tracks"."Name", "genres"."Name"
FROM "tracks"
JOIN "genres" ON "tracks"."GenreId" = "genres"."GenreId";

-- 3. Customers and Support Reps: List the first and last name of each customer alongside the first and last name of their assigned support representative.

SELECT "customers"."FirstName", "customers"."LastName", "employees"."FirstName", "employees"."LastName"
FROM "customers"
JOIN "employees" ON "employees"."EmployeeId" = "customers"."SupportRepId";

-- 4. Full Music Catalog: List the track name, album title, and artist name together by joining 'tracks', 'albums', and 'artists'.

SELECT "tracks"."Name", "albums"."Title", "artists"."Name"
FROM "albums"
JOIN "artists" ON "artists"."ArtistId" = "albums"."ArtistId"
JOIN "tracks" ON "tracks"."AlbumId" = "albums"."AlbumId";


-- 5. Rock Tracks: Show the track name and composer for all tracks in the 'Rock' genre.

SELECT "tracks"."Name", "tracks"."Composer"
FROM "tracks"
JOIN "genres" ON "genres"."GenreId" = "tracks"."GenreId"
WHERE "genres"."Name" = 'Rock';

-- 6. Purchases in Brazil: List the Invoice ID , invoice date , total amount , and customer full name for all purchases made by customers from 'Brazil'.

SELECT "invoices"."InvoiceId", "invoices"."InvoiceDate", "invoices"."Total", "customers"."FirstName", "customers"."LastName"
FROM "invoices"
JOIN "customers" ON "invoices"."CustomerId" = "customers"."CustomerId"
WHERE "customers"."Country" = 'Brazil';

-- 7. Above-Average Priced Tracks: List the name and unit price of all tracks that cost more than the average unit price across the entire store.

SELECT "Name", "UnitPrice"
FROM "tracks"
WHERE "UnitPrice" > (
    SELECT AVG("UnitPrice")
    FROM "tracks"
);

-- 8. Artists Without Albums: Find all artists in the 'artists' table who do not have any albums listed in the 'albums' table. 

SELECT "artists"."Name"
FROM "artists"
LEFT JOIN "albums" ON "artists"."ArtistId" = "albums"."ArtistId"
WHERE "albums"."AlbumId" IS NULL;

