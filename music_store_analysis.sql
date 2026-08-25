SELECT COUNT(*) AS total FROM Invoice;
SELECT ROUND(SUM(Total), 2)        AS TotalRevenue,
       COUNT(*)                    AS TotalOrders,
       COUNT(DISTINCT CustomerId)  AS PayingCustomers,
       ROUND(AVG(Total), 2)        AS AvgOrderValue
FROM Invoice;
SELECT BillingCountry            AS Country,
       COUNT(*)                  AS Orders,
       ROUND(SUM(Total), 2)      AS Revenue,
       ROUND(AVG(Total), 2)      AS AvgOrderValue
FROM Invoice
GROUP BY BillingCountry
ORDER BY Revenue DESC
LIMIT 10;
SELECT c.FirstName || ' ' || c.LastName  AS Customer,
       c.Country,
       COUNT(i.InvoiceId)                AS Orders,
       ROUND(SUM(i.Total), 2)            AS LifetimeValue
FROM Customer c
JOIN Invoice i ON i.CustomerId = c.CustomerId
GROUP BY c.CustomerId
ORDER BY LifetimeValue DESC
LIMIT 10;
SELECT strftime('%Y', InvoiceDate)  AS Year,
       COUNT(*)                      AS Orders,
       ROUND(SUM(Total), 2)          AS Revenue
FROM Invoice
GROUP BY Year
ORDER BY Year;
SELECT g.Name                                   AS Genre,
       SUM(il.Quantity)                         AS UnitsSold,
       ROUND(SUM(il.UnitPrice * il.Quantity),2) AS Revenue
FROM InvoiceLine il
JOIN Track  t ON t.TrackId  = il.TrackId
JOIN Genre  g ON g.GenreId  = t.GenreId
GROUP BY g.Name
ORDER BY Revenue DESC
LIMIT 10;
SELECT ar.Name                                  AS Artist,
       ROUND(SUM(il.UnitPrice * il.Quantity),2) AS Revenue
FROM InvoiceLine il
JOIN Track  t  ON t.TrackId  = il.TrackId
JOIN Album  al ON al.AlbumId = t.AlbumId
JOIN Artist ar ON ar.ArtistId = al.ArtistId
GROUP BY ar.Name
ORDER BY Revenue DESC
LIMIT 10;
	   WITH yearly AS (
    SELECT strftime('%Y', InvoiceDate) AS Year,
           SUM(Total)                  AS Revenue
    FROM Invoice
    GROUP BY Year
)
SELECT Year,
       ROUND(Revenue, 2)                                   AS Revenue,
       ROUND(LAG(Revenue) OVER (ORDER BY Year), 2)         AS PrevYear,
       ROUND(100.0 * (Revenue - LAG(Revenue) OVER (ORDER BY Year))
             / LAG(Revenue) OVER (ORDER BY Year), 1)       AS GrowthPct
FROM yearly;
WITH cust AS (
    SELECT c.Country,
           c.FirstName || ' ' || c.LastName AS Customer,
           SUM(i.Total)                     AS Spend
    FROM Customer c
    JOIN Invoice i ON i.CustomerId = c.CustomerId
    GROUP BY c.CustomerId
)
SELECT Country,
       Customer,
       ROUND(Spend, 2)                                        AS Spend,
       RANK() OVER (PARTITION BY Country ORDER BY Spend DESC) AS RankInCountry
FROM cust
WHERE Country IN ('USA', 'Brazil', 'Canada')
ORDER BY Country, RankInCountry;
	   