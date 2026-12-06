-- 1. Sales revenue by artist
SELECT a.artist, COUNT(*) AS TotalSales, SUM(s.paymentAmount) AS TotalRevenue
FROM FactSales s JOIN DimArtwork a ON s.ArtworkKey=a.ArtworkID
GROUP BY a.artist ORDER BY TotalRevenue DESC;

-- 2. Customer purchase activity
SELECT c.CustomerID,c.CustomerName,COUNT(*) AS TotalPurchases,
       SUM(s.paymentAmount) AS TotalSpending, ROUND(AVG(s.paymentAmount),2) AS AveragePurchase
FROM FactSales s JOIN DimCustomer c ON s.CustomerKey=c.CustomerKey
GROUP BY c.CustomerID,c.CustomerName ORDER BY TotalSpending DESC;

-- 3. Auction performance by artwork
SELECT a.ArtworkID,a.title,a.artist,s.minPrice,s.winningBid,
       s.priceIncrease AS PriceIncrease
FROM FactSales s JOIN DimArtwork a ON s.ArtworkKey=a.ArtworkID
ORDER BY PriceIncrease DESC;

-- 4. Gallery location activity (exhibitions with recorded displays)
SELECT l.LocationID,l.City,COUNT(DISTINCT f.ExhibitionKey) AS TotalExhibitions,
       COALESCE(SUM(f.displayCount),0) AS TotalArtworkDisplays
FROM DimLocation l LEFT JOIN FactExhibition f ON l.LocationKey=f.LocationKey
GROUP BY l.LocationID,l.City ORDER BY TotalArtworkDisplays DESC;

-- 5. Monthly sales revenue (bid date proxy)
SELECT d.Year,d.Month,SUM(s.paymentAmount) AS TotalRevenue
FROM FactSales s JOIN DimDate d ON s.DateKey=d.DateKey
GROUP BY d.Year,d.Month ORDER BY d.Year,d.Month;

-- 6. Artists by unique exhibited artworks
SELECT a.artist,COUNT(DISTINCT f.ArtworkKey) AS TotalExhibitedArtworks
FROM DimArtwork a LEFT JOIN FactExhibition f ON a.ArtworkKey=f.ArtworkKey
GROUP BY a.artist ORDER BY TotalExhibitedArtworks DESC;

-- 7. Artists by unique sold artworks
SELECT a.artist,COUNT(DISTINCT s.ArtworkKey) AS TotalSoldArtworks
FROM DimArtwork a LEFT JOIN FactSales s ON a.ArtworkKey=s.ArtworkKey
GROUP BY a.artist ORDER BY TotalSoldArtworks DESC;
