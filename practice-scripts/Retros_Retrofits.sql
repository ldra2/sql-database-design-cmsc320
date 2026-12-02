CREATE TABLE LightingJobs (
    JobID NUMBER PRIMARY KEY,
    CustomerName VARCHAR2(100) NOT NULL,
    VehicleModel VARCHAR2(100) NOT NULL,
    ServiceType VARCHAR2(100) NOT NULL,
    Price NUMBER(8,2) NOT NULL,
    AppointmentDate DATE NOT NULL
);

INSERT INTO LightingJobs (JobID, CustomerName, VehicleModel, ServiceType, Price, AppointmentDate)
VALUES (101, 'Jordan Smith', '2018 Infiniti Q50', 'Custom Headlight Retrofit', 850.00, DATE '2026-03-10');

INSERT INTO LightingJobs (JobID, CustomerName, VehicleModel, ServiceType, Price, AppointmentDate)
VALUES (102, 'Alex Johnson', '2017 Honda Civic Hatchback', 'Ambient Interior Lighting', 300.00, DATE '2026-03-11');

INSERT INTO LightingJobs (JobID, CustomerName, VehicleModel, ServiceType, Price, AppointmentDate)
VALUES (103, 'Chris Brown', '2016 Dodge Charger RT', 'RGB Halo Installation', 475.00, DATE '2026-03-12');

INSERT INTO LightingJobs (JobID, CustomerName, VehicleModel, ServiceType, Price, AppointmentDate)
VALUES (104, 'Taylor Davis', '2002 Acura RSX', 'Tail Light LED Retrofit', 550.00, DATE '2026-03-13');

COMMIT;

SELECT * FROM LightingJobs;
