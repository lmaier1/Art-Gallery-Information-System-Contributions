-- Original RBAC proposal (not executed in the course environment).
-- Requires administrative privileges. Review before running.
-- Oracle does not support column-level SELECT grants; use restricted views instead.
CREATE ROLE Role_Owner;
CREATE ROLE Role_Curator;
CREATE ROLE Role_Administrator;
CREATE ROLE Role_Customer;
GRANT SELECT, INSERT ON Artwork TO Role_Owner;
GRANT SELECT, INSERT ON Submission TO Role_Owner;
GRANT SELECT ON ArtworkHistory TO Role_Owner;
Grant Privileges for Role_Curator (Evaluation & Approval)

 GRANT SELECT ON Artwork TO Role_Curator;
GRANT SELECT ON Owner TO Role_Curator;
GRANT SELECT, UPDATE (approvalStatus) ON Submission TO Role_Curator;
Grant Privileges for Role_Customer (Public Browsing & Bidding)

 GRANT SELECT ON Location TO Role_Customer;
GRANT SELECT ON Exhibition TO Role_Customer;
GRANT SELECT ON ArtworkExhibition TO Role_Customer;
-- GRANT SELECT (ArtworkID, title, artist, description, status) ON Artwork TO Role_Customer;
-- GRANT SELECT (AuctionID, ArtworkID, minPrice, startDate, endDate, auctionStatus) ON Auction TO Role_Customer;
GRANT INSERT, SELECT ON Bid TO Role_Customer;
Grant Administrative Privileges (Full Operational Control)
GRANT SELECT, INSERT, UPDATE, DELETE ON Location TO Role_Administrator;
GRANT SELECT, INSERT, UPDATE, DELETE ON Exhibition TO Role_Administrator;
GRANT SELECT, INSERT, UPDATE, DELETE ON ArtworkExhibition TO Role_Administrator;
GRANT SELECT, INSERT, UPDATE, DELETE ON Auction TO Role_Administrator;
GRANT SELECT, INSERT, UPDATE ON Payment TO Role_Administrator;
GRANT SELECT, INSERT, UPDATE ON Artwork TO Role_Administrator;
GRANT SELECT, INSERT ON ArtworkHistory TO Role_Administrator;
