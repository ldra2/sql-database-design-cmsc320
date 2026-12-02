-- 1. POBLAR TABLAS (INSERT DML)
INSERT INTO Distributor VALUES (1, 'Warner Bros', 'contact@warner.com');
INSERT INTO Distributor VALUES (2, 'Universal Pictures', 'sales@universal.com');
INSERT INTO Distributor VALUES (3, 'Paramount', 'info@paramount.com');
INSERT INTO Distributor VALUES (4, 'Disney', 'support@disney.com');
INSERT INTO Distributor VALUES (5, 'Sony Pictures', 'dist@sony.com');

INSERT INTO Movie VALUES (10, 'Inception', 2010, 'PG-13', 148, 'Christopher Nolan');
INSERT INTO Movie VALUES (11, 'The Matrix', 1999, 'R', 136, 'Lana Wachowski');
INSERT INTO Movie VALUES (12, 'Interstellar', 2014, 'PG-13', 169, 'Christopher Nolan');
INSERT INTO Movie VALUES (13, 'Gladiator', 2000, 'R', 155, 'Ridley Scott');
INSERT INTO Movie VALUES (14, 'Toy Story', 1995, 'G', 81, 'John Lasseter');

INSERT INTO Customer VALUES (101, 'Luis', 'Reyes', '100 Sample Blvd, Beaufort, SC 29906', '843-555-0101');
INSERT INTO Customer VALUES (102, 'John', 'Doe', '123 Marine Blvd, Parris Island, SC', '843-555-0102');
INSERT INTO Customer VALUES (103, 'Jane', 'Smith', '456 Oak St, Burton, SC', '843-555-0103');
INSERT INTO Customer VALUES (104, 'Monica', 'Tercero', '789 Pine Ave, Beaufort, SC', '843-555-0104');
INSERT INTO Customer VALUES (105, 'Carlos', 'Gomez', '101 Maple Rd, Port Royal, SC', '843-555-0105');

INSERT INTO MediaItem VALUES (501, 10, 'DVD', 'WB-12345');
INSERT INTO MediaItem VALUES (502, 11, 'VCR', 'MAT-9988');
INSERT INTO MediaItem VALUES (503, 12, 'DVD', 'INT-4455');
INSERT INTO MediaItem VALUES (504, 13, 'DVD', 'GLAD-1122');
INSERT INTO MediaItem VALUES (505, 14, 'VCR', 'TS-0099');

INSERT INTO Rental VALUES (1, 101, 501, SYSDATE - 5, NULL, 0);
INSERT INTO Rental VALUES (2, 102, 502, SYSDATE - 15, SYSDATE - 10, 0);
INSERT INTO Rental VALUES (3, 103, 503, SYSDATE - 2, NULL, 0);
INSERT INTO Rental VALUES (4, 104, 504, SYSDATE - 10, NULL, 5.00);
INSERT INTO Rental VALUES (5, 105, 505, SYSDATE - 1, NULL, 0);

COMMIT;

-- 2. QUERIES (REQUERIMIENTOS DEL PASO TRES)
-- Query 1: Clientes ordenados por ID
SELECT FirstName, LastName, CustomerID, Address FROM Customer ORDER BY CustomerID;

-- Query 2: Rentas de los últimos 30 días
SELECT * FROM Rental WHERE DateRented >= SYSDATE - 30 ORDER BY DateRented ASC;

-- Query 3: Lista de distribuidores
SELECT * FROM Distributor ORDER BY CompanyName;

-- Query 4: Actualizar nombre (Maiden to Married)
UPDATE Customer SET LastName = 'Reyes-Martinez' WHERE CustomerID = 101;
SELECT * FROM Customer WHERE CustomerID = 101;

-- Query 5: Borrar cliente (Primero borramos su renta para evitar error de integridad)
DELETE FROM Rental WHERE CustomerID = 105;
DELETE FROM Customer WHERE CustomerID = 105;
