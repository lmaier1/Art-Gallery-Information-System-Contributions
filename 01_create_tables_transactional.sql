-- Create tables in dependency order.
CREATE TABLE Owner(
    OwnerID       NUMBER(11,0)    NOT NULL,
    name          VARCHAR(255)    NOT NULL,
    OwnerEmail    VARCHAR(255)    NOT NULL,
    OwnerPhone    VARCHAR(30),
    CONSTRAINT Owner_PK PRIMARY KEY (OwnerID));

CREATE TABLE Customer (
    CustomerID       NUMBER(11,0)    NOT NULL,
    name             VARCHAR(255)    NOT NULL,
    CustomerEmail    VARCHAR(255)    NOT NULL,
    CustomerPhone    VARCHAR(30),
    CONSTRAINT Customer_PK PRIMARY KEY (CustomerID));

CREATE TABLE Curator (
    CuratorID       NUMBER(11,0)    NOT NULL,
    name            VARCHAR(255)    NOT NULL,
    CuratorEmail    VARCHAR(255)    NOT NULL,
    CuratorPhone    VARCHAR(30),
    CONSTRAINT Curator_PK PRIMARY KEY (CuratorID));

CREATE TABLE Administrator(
    AdministratorID    NUMBER(11,0)    NOT NULL,
    name               VARCHAR(255)    NOT NULL,
    AdminEmail         VARCHAR(255)    NOT NULL,
    AdminPhone         VARCHAR(30),
    CONSTRAINT Administrator_PK PRIMARY KEY (AdministratorID));

CREATE TABLE Location(
    LocationID        NUMBER(11,0)    NOT NULL,
    addressStreet     VARCHAR(255)    NOT NULL,
    addressCity       VARCHAR(100)    NOT NULL,
    addressState      VARCHAR(100),
    addressCountry    VARCHAR(100)    NOT NULL,
    addressZip        VARCHAR(20),
    CONSTRAINT Location_PK PRIMARY KEY (LocationID));

CREATE TABLE Artwork(
    ArtworkID          NUMBER(11,0)    NOT NULL,
    OwnerID            NUMBER(11,0)    NOT NULL,
    AdministratorID    NUMBER(11,0),
    LocationID         NUMBER(11,0)    NOT NULL,
    title              VARCHAR(255)    NOT NULL,
    artist             VARCHAR(255)    NOT NULL,
    description        CLOB,
    status             VARCHAR(50)     DEFAULT 'Pending' NOT NULL
    CHECK (status IN ('Pending', 'Approved', 'Rejected',
    'Stored', 'Exhibited', 'Auctioned', 'Sold', 'Withdrawn')),
    CONSTRAINT Artwork_PK PRIMARY KEY (ArtworkID),
    CONSTRAINT Artwork_FK1 FOREIGN KEY (OwnerID) REFERENCES Owner(OwnerID),
    CONSTRAINT Artwork_FK2 FOREIGN KEY (AdministratorID) REFERENCES Administrator(AdministratorID) ON DELETE SET NULL,
    CONSTRAINT Artwork_FK3 FOREIGN KEY (LocationID) REFERENCES Location(LocationID));

CREATE TABLE Submission(
    SubmissionID      NUMBER(11,0)    NOT NULL,
    ArtworkID         NUMBER(11,0)    NOT NULL,
    CuratorID         NUMBER(11,0),
    submissionDate    DATE            DEFAULT SYSDATE NOT NULL,
    approvalStatus    VARCHAR(50)     DEFAULT 'Pending' NOT NULL
    CHECK (approvalStatus IN ('Pending', 'Approved', 'Rejected')),
    CONSTRAINT Submission_PK PRIMARY KEY (SubmissionID),
    CONSTRAINT Submission_FK1 FOREIGN KEY (ArtworkID) REFERENCES Artwork(ArtworkID),
    CONSTRAINT Submission_FK2 FOREIGN KEY (CuratorID) REFERENCES Curator(CuratorID) ON DELETE SET NULL);

CREATE TABLE Exhibition(
    ExhibitionID    NUMBER(11,0)    NOT NULL,
    LocationID      NUMBER(11,0)    NOT NULL,
    CONSTRAINT Exhibition_PK PRIMARY KEY (ExhibitionID),
    CONSTRAINT Exhibition_FK FOREIGN KEY (LocationID) REFERENCES Location(LocationID));

CREATE TABLE ArtworkExhibition(
    ArtworkExhibitionID    NUMBER(11,0)    NOT NULL,
    ExhibitionID           NUMBER(11,0)    NOT NULL,
    ArtworkID              NUMBER(11,0)    NOT NULL,
    CONSTRAINT ArtworkExhibition_PK PRIMARY KEY (ArtworkExhibitionID),
    CONSTRAINT ArtworkExhibition_FK1 FOREIGN KEY (ExhibitionID) REFERENCES Exhibition(ExhibitionID) ON DELETE CASCADE,
    CONSTRAINT ArtworkExhibition_FK2 FOREIGN KEY (ArtworkID) REFERENCES Artwork(ArtworkID),
    CONSTRAINT ArtworkExhibition_UQ UNIQUE (ExhibitionID, ArtworkID));

CREATE TABLE Auction(
    AuctionID          NUMBER(11,0)    NOT NULL,
    ArtworkID          NUMBER(11,0)    NOT NULL,
    AdministratorID    NUMBER(11,0)    NOT NULL,
    minPrice           DECIMAL(12,2)   NOT NULL
    CHECK (minPrice >= 0),
    startDate          DATE            NOT NULL,
    endDate            DATE            NOT NULL,
    auctionStatus      VARCHAR(50)     DEFAULT 'Scheduled' NOT NULL
    CHECK (auctionStatus IN ('Scheduled', 'Active',
    'Closed', 'Cancelled')),
    CONSTRAINT Auction_PK PRIMARY KEY (AuctionID),
    CONSTRAINT Auction_FK1 FOREIGN KEY (ArtworkID) REFERENCES Artwork(ArtworkID),
    CONSTRAINT Auction_FK2 FOREIGN KEY (AdministratorID) REFERENCES Administrator(AdministratorID),
    CONSTRAINT Auction_UQ UNIQUE (ArtworkID),
    CONSTRAINT Auction_CK CHECK (endDate > startDate));

CREATE TABLE Bid(
    BidID         NUMBER(11,0)    NOT NULL,
    AuctionID     NUMBER(11,0)    NOT NULL,
    CustomerID    NUMBER(11,0)    NOT NULL,
    bidAmount     DECIMAL(12,2)   NOT NULL
    CHECK (bidAmount > 0),
    bidDate       DATE            DEFAULT SYSDATE NOT NULL,
    CONSTRAINT Bid_PK PRIMARY KEY (BidID),
    CONSTRAINT Bid_FK1 FOREIGN KEY (AuctionID) REFERENCES Auction(AuctionID),
    CONSTRAINT Bid_FK2 FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID));

CREATE TABLE Payment(
    PaymentID          NUMBER(11,0)    NOT NULL,
    CustomerID         NUMBER(11,0)    NOT NULL,
    BidID              NUMBER(11,0)    NOT NULL,
    AdministratorID    NUMBER(11,0)    NOT NULL,
    paymentAmount      DECIMAL(12,2)   NOT NULL
    CHECK (paymentAmount > 0),
    paymentMethod      VARCHAR(50)     NOT NULL,
    CONSTRAINT Payment_PK PRIMARY KEY (PaymentID),
    CONSTRAINT Payment_FK1 FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    CONSTRAINT Payment_FK2 FOREIGN KEY (BidID) REFERENCES Bid(BidID),
    CONSTRAINT Payment_FK3 FOREIGN KEY (AdministratorID) REFERENCES Administrator(AdministratorID),
    CONSTRAINT Payment_UQ UNIQUE (BidID));

CREATE TABLE ArtworkHistory(
    HistoryID    NUMBER(11,0)    NOT NULL,
    ArtworkID    NUMBER(11,0)    NOT NULL,
    OwnerID      NUMBER(11,0)    NOT NULL,
    BidID        NUMBER(11,0)    NOT NULL,
    CONSTRAINT ArtworkHistory_PK PRIMARY KEY (HistoryID),
    CONSTRAINT ArtworkHistory_FK1 FOREIGN KEY (ArtworkID) REFERENCES Artwork(ArtworkID),
    CONSTRAINT ArtworkHistory_FK2 FOREIGN KEY (OwnerID) REFERENCES Owner(OwnerID),
    CONSTRAINT ArtworkHistory_FK3 FOREIGN KEY (BidID) REFERENCES Bid(BidID));
