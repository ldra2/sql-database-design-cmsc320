CREATE TABLE Properties (
    Property_ID INT PRIMARY KEY,
    Street_Address VARCHAR2(100),
    Year_Built INT,
    Purchase_Price NUMBER(12, 2),
    Property_Type VARCHAR2(20)
);

INSERT INTO Properties VALUES (1, '123 Maple Ave, Springfield', 1995, 250000.00, 'Single Family');
INSERT INTO Properties VALUES (2, '456 Oak St, Riverside', 2010, 415000.00, 'Townhouse');
INSERT INTO Properties VALUES (3, '789 Pine Rd, Lakeside', 1982, 185000.00, 'Condo');
INSERT INTO Properties VALUES (4, '321 Birch Blvd, Downtown', 2021, 550000.00, 'Multi-Family');

SELECT * FROM Properties;
COMMIT;