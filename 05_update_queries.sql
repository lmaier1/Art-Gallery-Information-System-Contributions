-- Demonstration only: temporarily changes historical records.
-- Run reporting queries before this script for the original historical results.
-- we need to change historical data back to pending so we can demonstrate the what it would look like for a curator to approve an artwork
UPDATE Submission
SET approvalStatus = 'Pending'
WHERE SubmissionID = 10
AND approvalStatus = 'Approved';


UPDATE Submission
SET approvalStatus = 'Approved'
WHERE SubmissionID = 10
AND approvalStatus = 'Pending';

-- same thing with auction, tables inserted represent historically completed auctions therefore they are all closed so we need to change an auction to scheduled to demonstrate an auction activation
UPDATE Auction
SET auctionStatus = 'Scheduled'
WHERE AuctionID = 10
AND auctionStatus = 'Closed';

-- we also need to change the date of the auction to enable the update
UPDATE Auction
SET startDate = SYSDATE - 1,
    endDate = SYSDATE + 7,
    auctionStatus = 'Scheduled'
WHERE AuctionID = 10;

-- now we can activate the auction
UPDATE Auction
SET auctionStatus = 'Active'
WHERE AuctionID = 10
AND auctionStatus = 'Scheduled'
AND SYSDATE >= startDate
AND SYSDATE < endDate;

COMMIT;
