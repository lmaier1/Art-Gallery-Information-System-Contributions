-- Artist sales and revenue
SELECT Artwork.artist,
       COUNT(Payment.PaymentID) AS TotalSales,
       SUM(Payment.paymentAmount) AS TotalRevenue
FROM Artwork
INNER JOIN Auction ON Artwork.ArtworkID = Auction.ArtworkID
INNER JOIN Bid ON Auction.AuctionID = Bid.AuctionID
INNER JOIN Payment ON Bid.BidID = Payment.BidID
GROUP BY Artwork.artist
ORDER BY TotalRevenue DESC;
-- Customer purchase activity
SELECT Customer.CustomerID,
       Customer.name,
       COUNT(Payment.PaymentID) AS TotalPurchases,
       SUM(Payment.paymentAmount) AS TotalSpending,
       AVG(Payment.paymentAmount) AS AveragePurchase
FROM Customer
INNER JOIN Payment ON Customer.CustomerID = Payment.CustomerID
GROUP BY Customer.CustomerID, Customer.name
ORDER BY TotalSpending DESC;
-- Exhibition activity by location
SELECT Location.LocationID,
       Location.addressCity,
       COUNT(DISTINCT Exhibition.ExhibitionID) AS TotalExhibitions,
       COUNT(ArtworkExhibition.ArtworkExhibitionID) AS TotalArtworkDisplays
FROM Location
INNER JOIN Exhibition ON Location.LocationID = Exhibition.LocationID
LEFT OUTER JOIN ArtworkExhibition
    ON Exhibition.ExhibitionID = ArtworkExhibition.ExhibitionID
GROUP BY Location.LocationID, Location.addressCity
ORDER BY TotalArtworkDisplays DESC;
-- Auction performance by artwork
SELECT Artwork.ArtworkID,
       Artwork.title,
       Artwork.artist,
       Auction.minPrice AS MinimumPrice,
       Bid.bidAmount AS WinningBid,
       (Bid.bidAmount - Auction.minPrice) AS PriceIncrease
FROM Artwork
INNER JOIN Auction ON Artwork.ArtworkID = Auction.ArtworkID
INNER JOIN Bid ON Auction.AuctionID = Bid.AuctionID
INNER JOIN Payment ON Bid.BidID = Payment.BidID
WHERE Auction.auctionStatus = 'Closed'
ORDER BY PriceIncrease DESC;
