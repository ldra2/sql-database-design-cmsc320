-- CREACIÓN DE TABLA CUSTOMER
CREATE TABLE Customer (
    CustomerID  NUMBER(10) PRIMARY KEY,
    FirstName   VARCHAR2(50) NOT NULL,
    LastName    VARCHAR2(50) NOT NULL,
    Address     VARCHAR2(255),
    PhoneNumber VARCHAR2(20)
);

-- CREACIÓN DE TABLA MOVIE
CREATE TABLE Movie (
    MovieID       NUMBER(10) PRIMARY KEY,
    Title         VARCHAR2(255) NOT NULL,
    ReleaseYear   NUMBER(4),
    Rating        VARCHAR2(10),
    RunningLength NUMBER(5),
    Director      VARCHAR2(100)
);

-- CREACIÓN DE TABLA DISTRIBUTOR
CREATE TABLE Distributor (
    DistributorID NUMBER(10) PRIMARY KEY,
    CompanyName   VARCHAR2(100) NOT NULL,
    ContactInfo   VARCHAR2(255)
);

-- CREACIÓN DE TABLA MEDIAITEM (Relacionada con Movie)
CREATE TABLE MediaItem (
    ItemID                  NUMBER(10) PRIMARY KEY,
    MovieID                 NUMBER(10) NOT NULL,
    Format                  VARCHAR2(20), -- DVD o VCR
    DistributorSerialNumber VARCHAR2(50),
    CONSTRAINT fk_movie FOREIGN KEY (MovieID) REFERENCES Movie(MovieID)
);

-- CREACIÓN DE TABLA RENTAL (Relacionada con Customer y MediaItem)
CREATE TABLE Rental (
    RentalID     NUMBER(10) PRIMARY KEY,
    CustomerID   NUMBER(10) NOT NULL,
    ItemID       NUMBER(10) NOT NULL,
    DateRented   DATE DEFAULT SYSDATE,
    DateReturned DATE,
    LateFees     NUMBER(8,2) DEFAULT 0,
    CONSTRAINT fk_customer FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    CONSTRAINT fk_item FOREIGN KEY (ItemID) REFERENCES MediaItem(ItemID)
);

-- CREACIÓN DE TABLA ACTOR
CREATE TABLE Actor (
    ActorID  NUMBER(10) PRIMARY KEY,
    FullName VARCHAR2(100) NOT NULL
);

-- CREACIÓN DE TABLA MOVIE_ACTOR (Tabla de intersección M:N)
CREATE TABLE Movie_Actor (
    MovieID NUMBER(10),
    ActorID NUMBER(10),
    PRIMARY KEY (MovieID, ActorID),
    CONSTRAINT fk_ma_movie FOREIGN KEY (MovieID) REFERENCES Movie(MovieID),
    CONSTRAINT fk_ma_actor FOREIGN KEY (ActorID) REFERENCES Actor(ActorID)
);