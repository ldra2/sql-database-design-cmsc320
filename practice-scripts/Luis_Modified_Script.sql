-- Modificación del script
ALTER TABLE Properties ADD Occupancy_Status VARCHAR2(20) DEFAULT 'Vacant';

UPDATE Properties SET Occupancy_Status = 'Rented' WHERE Property_ID = 1;
UPDATE Properties SET Occupancy_Status = 'Rented' WHERE Property_ID = 2;
UPDATE Properties SET Occupancy_Status = 'Under Repair' WHERE Property_ID = 3;

SELECT * FROM Properties;
COMMIT;