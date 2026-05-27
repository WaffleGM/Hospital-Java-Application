CREATE SCHEMA its340project;
USE its340project;

CREATE TABLE `generalmedicalhistorytable` (
    `GeneralMedicalHistoryID` int(11) NOT NULL AUTO_INCREMENT,
    `PatientID` int(11) DEFAULT NULL,
    `Tobacco` varchar(50) DEFAULT NULL,
    `TobaccoQuantity` varchar(75) DEFAULT NULL,
    `Tobaccoduraton` varchar(75) DEFAULT NULL,
    `Alcohol` varchar(50) DEFAULT NULL,
    `AlcoholQuantity` varchar(75) DEFAULT NULL,
    `Alcoholduration` varchar(75) DEFAULT NULL,
    `Drug` varchar(25) DEFAULT NULL,
    `DrugType` varchar(254) DEFAULT NULL,
    `Drugduration` varchar(75) DEFAULT NULL,
    `BloodType` varchar(10) DEFAULT NULL,
    `Rh` varchar(10) DEFAULT NULL,
    `deleted` tinyint(1) DEFAULT '0',
    PRIMARY KEY (`GeneralMedicalHistoryID`),
    KEY `GeneralMedHxPatientIDIndex` (`PatientID`)
);

INSERT INTO `generalmedicalhistorytable` (`PatientID`, `Tobacco`, `TobaccoQuantity`, `Tobaccoduraton`, `Alcohol`, `AlcoholQuantity`, `Alcoholduration`, `Drug`, `DrugType`, `Drugduration`, `BloodType`, `Rh`, `deleted`) VALUES
(1, 'Yes', '10 cigarettes/day', '5 years', 'Yes', '2 drinks/week', '3 years', 'No', NULL, NULL, 'O', '+', 0),
(2, 'No', NULL, NULL, 'Yes', '5 drinks/week', '10 years', 'Yes', 'Marijuana', '2 years', 'A', '-', 0),
(3, 'Yes', '1 pack/day', '8 years', 'No', NULL, NULL, 'No', NULL, NULL, 'B', '+', 0),
(4, 'No', NULL, NULL, 'No', NULL, NULL, 'Yes', 'Cocaine', '1 year', 'AB', '-', 0),
(5, 'Yes', '5 cigars/week', '2 years', 'Yes', 'Socially', '5 years', 'No', NULL, NULL, 'O', '-', 0);

CREATE TABLE `patienttable` (
    `PatientID` int(11) NOT NULL AUTO_INCREMENT,
    `PtLastName` varchar(128) DEFAULT NULL,
    `PtPreviousLastName` varchar(128) DEFAULT NULL,
    `PtFirstName` varchar(128) DEFAULT NULL,
    `HomeAddress1` varchar(128) DEFAULT NULL,
    `HomeCity` varchar(128) DEFAULT NULL,
    `HomeState/Province/Region` varchar(50) DEFAULT NULL,
    `HomeZip` varchar(15) DEFAULT NULL,
    `Country` varchar(75) DEFAULT NULL,
    `Citizenship` varchar(75) DEFAULT NULL,
    `PtHomePhone` varchar(14) DEFAULT NULL,
    `PtMobilePhone` varchar(14) DEFAULT NULL,
    `EmergencyPhoneNumber` varchar(14) DEFAULT NULL,
    `EmailAddress` varchar(128) DEFAULT NULL,
    `PtSS#` varchar(12) DEFAULT NULL,
    `DOB` datetime DEFAULT NULL,
    `Gender` varchar(50) DEFAULT NULL,
    `EthnicAssociation` varchar(75) DEFAULT NULL,
    `MaritalStatus` varchar(25) DEFAULT NULL,
    `CurrentPrimaryHCP` varchar(128) DEFAULT NULL,
    `Comments` varchar(254) DEFAULT NULL,
    `NextOfKin` varchar(128) DEFAULT NULL,
    `NextOfKinRelationshipToPatient` varchar(50) DEFAULT NULL,
	`deleted` tinyint(1) DEFAULT '0',
    PRIMARY KEY (`PatientID`)
);

INSERT INTO `patienttable` VALUES
(1, 'Smith', 'Johnson', 'John', '123 Main St', 'New York', 'NY', '10001', 'USA', 'American', '555-1234', '555-5678', '555-8765', 'john.smith@example.com', '123-45-6789', '1985-06-15', 'Male', 'Caucasian', 'Single', 'Dr. Brown', 'No known allergies', 'Jane Smith', 'Mother', 0),
(2, 'Doe', 'Williams', 'Jane', '456 Oak Ave', 'Los Angeles', 'CA', '90002', 'USA', 'American', '555-2345', '555-6789', '555-9876', 'jane.doe@example.com', '987-65-4321', '1990-09-23', 'Female', 'Hispanic', 'Married', 'Dr. Green', 'None', 'Michael Doe', 'Husband', 0),
(3, 'Brown', 'Davis', 'Mike', '789 Pine Rd', 'Chicago', 'IL', '60603', 'USA', 'American', '555-3456', '555-7890', '555-6543', 'mike.brown@example.com', '111-22-3333', '1978-12-05', 'Male', 'African American', 'Divorced', 'Dr. White', 'Hypertension', 'Sarah Brown', 'Sister', 0),
(4, 'Johnson', 'Miller', 'Emily', '321 Birch Ln', 'Houston', 'TX', '77004', 'USA', 'American', '555-4567', '555-8901', '555-3210', 'emily.johnson@example.com', '444-55-6666', '2000-03-18', 'Female', 'Asian', 'Single', 'Dr. Black', 'Asthma', 'David Johnson', 'Father', 0),
(5, 'Davis', 'Martinez', 'Chris', '654 Cedar St', 'Phoenix', 'AZ', '85005', 'USA', 'American', '555-5678', '555-9012', '555-4321', 'chris.davis@example.com', '777-88-9999', '1995-07-22', 'Male', 'Native American', 'Married', 'Dr. Grey', 'Diabetes', 'Laura Davis', 'Wife', 0);

CREATE TABLE `immunizationshistorytable` (
    `ImmunizationsID` int(11) NOT NULL AUTO_INCREMENT,
    `PatientID` int(11) DEFAULT NULL,
    `Vaccine` varchar(128) DEFAULT NULL,
    `ImmunizationDate` date DEFAULT NULL,
    `ExperationDate` date DEFAULT NULL,
    `Delivery` varchar(128) DEFAULT NULL,
    `Comments` varchar(254) DEFAULT NULL,
    `HCPId` varchar(75) DEFAULT NULL,
    `deleted` tinyint(1) DEFAULT '0',
    PRIMARY KEY (`ImmunizationsID`),
    KEY `I_PatientID` (`PatientID`)
);

INSERT INTO `immunizationshistorytable` VALUES
(1, 1, 'Hepatitis B', '2022-01-10', '2032-01-10', 'Injection', 'Routine vaccination', 'Dr. Adams', 0),
(2, 1, 'Influenza', '2023-10-01', '2024-10-01', 'Nasal spray', 'Annual flu shot', 'Dr. Adams', 0),
(3, 1, 'COVID-19', '2021-06-20', '2026-06-20', 'Injection', 'Booster dose', 'Dr. Adams', 0),

(4, 2, 'Influenza', '2023-10-15', '2024-10-15', 'Nasal spray', 'Annual flu shot', 'Dr. Baker', 0),
(5, 2, 'Tetanus', '2020-09-05', '2030-09-05', 'Injection', 'Routine adult booster', 'Dr. Baker', 0),
(6, 2, 'Hepatitis A', '2022-12-10', '2032-12-10', 'Injection', 'Travel vaccine', 'Dr. Baker', 0),

(7, 3, 'MMR', '2020-05-22', '2030-05-22', 'Injection', 'Booster dose', 'Dr. Carter', 0),
(8, 3, 'Varicella', '2019-08-14', '2029-08-14', 'Injection', 'Chickenpox prevention', 'Dr. Carter', 0),
(9, 3, 'COVID-19', '2021-04-30', '2026-04-30', 'Injection', 'Primary series', 'Dr. Carter', 0),

(10, 4, 'Tetanus', '2021-07-19', '2031-07-19', 'Injection', 'Post-injury prevention', 'Dr. Davis', 0),
(11, 4, 'Hepatitis B', '2020-03-10', '2030-03-10', 'Injection', 'Occupational requirement', 'Dr. Davis', 0),
(12, 4, 'Influenza', '2023-11-01', '2024-11-01', 'Nasal spray', 'Seasonal vaccine', 'Dr. Davis', 0),

(13, 5, 'COVID-19', '2021-03-05', '2026-03-05', 'Injection', 'Second dose', 'Dr. Evans', 0),
(14, 5, 'MMR', '2018-02-20', '2028-02-20', 'Injection', 'Routine childhood vaccine', 'Dr. Evans', 0),
(15, 5, 'Hepatitis A', '2023-06-30', '2033-06-30', 'Injection', 'Travel vaccine', 'Dr. Evans', 0);


CREATE TABLE `familyhistorytable` (
    `FamilyID` int(11) NOT NULL AUTO_INCREMENT,
    `PatientID` int(11) DEFAULT NULL,
    `Name` varchar(50) DEFAULT NULL,
    `Relation` varchar(50) DEFAULT NULL,
    `Alive` tinyint(1) DEFAULT '0',
    `Lives with patient` tinyint(1) DEFAULT '0',
    `MajorDisorder` varchar(254) DEFAULT NULL,
    `SpecificTypeDisorder` varchar(254) DEFAULT NULL,
    `DisorderHRF` tinyint(1) DEFAULT '0',
    `deleted` tinyint(1) DEFAULT '0',
    PRIMARY KEY (`FamilyID`),
    KEY `I_PatientID` (`PatientID`)
);

INSERT INTO `familyhistorytable` (`PatientID`, `Name`, `Relation`, `Alive`, `Lives with patient`, `MajorDisorder`, `SpecificTypeDisorder`, `DisorderHRF`, `deleted`) VALUES
(1, 'Robert Smith', 'Father', 1, 0, 'Heart Disease', 'Coronary Artery Disease', 1, 0),
(2, 'Susan Doe', 'Mother', 1, 1, 'Diabetes', 'Type 2 Diabetes', 1, 0),
(3, 'Michael Brown', 'Brother', 1, 0, 'Asthma', 'Chronic Asthma', 0, 0),
(4, 'Emily Johnson', 'Grandmother', 0, 0, 'Alzheimer’s', 'Early Onset Alzheimer’s', 1, 0),
(5, 'Chris Davis', 'Sister', 1, 1, 'Depression', 'Clinical Depression', 1, 0);

CREATE TABLE `shortnessofbreath` (
    `SOBID` int(11) NOT NULL AUTO_INCREMENT,
    `PatientID` int(11) DEFAULT NULL,
    `SOBDate` date DEFAULT NULL,
    `SOBTime` time DEFAULT NULL,
    `ShortnessOfBreath` tinyint(1) DEFAULT '0',
    `SeverityLevel` varchar(50) DEFAULT NULL,
    `MoreShortThanYesterday` tinyint(1) DEFAULT '0',
    `Deleted` tinyint(1) DEFAULT '0',
    PRIMARY KEY (`SOBID`),
    KEY `SOBPatientIDIndex` (`PatientID`)
);

INSERT INTO `shortnessofbreath` (`PatientID`, `SOBDate`, `SOBTime`, `ShortnessOfBreath`, `SeverityLevel`, `MoreShortThanYesterday`, `Deleted`) VALUES
(1, '2025-05-01', '08:30:00', 1, 'Moderate', 0, 0),
(2, '2025-05-02', '09:00:00', 1, 'Severe', 1, 0),
(3, '2025-05-03', '07:45:00', 0, NULL, 0, 0),
(4, '2025-05-04', '10:15:00', 1, 'Mild', 0, 0),
(5, '2025-05-05', '06:50:00', 1, 'Moderate', 1, 0);

CREATE TABLE `activitytolerance` (
    `ActivityToleranceID` int(11) NOT NULL AUTO_INCREMENT,
    `PatientID` int(11) DEFAULT NULL,
    `ATDate` date DEFAULT NULL,
    `ATTime` time DEFAULT NULL,
    `Activity` nvarchar(128) DEFAULT NULL,
    `DecreasedTolerance` tinyint(1) DEFAULT '0',
    `ActivityQty` int(11) DEFAULT NULL,
    `Deleted` tinyint(1) DEFAULT '0',
    PRIMARY KEY (`ActivityToleranceID`),
    KEY `ATPatientIDIndex` (`PatientID`)
);

INSERT INTO `activitytolerance` (`PatientID`, `ATDate`, `ATTime`, `Activity`, `DecreasedTolerance`, `ActivityQty`, `Deleted`) VALUES
(1, '2025-05-01', '08:45:00', 'Walking', 1, 1000, 0),
(2, '2025-05-02', '09:10:00', 'Climbing stairs', 1, 2, 0),
(3, '2025-05-03', '07:30:00', 'Jogging', 0, 3000, 0),
(4, '2025-05-04', '10:00:00', 'House chores', 1, 4, 0),
(5, '2025-05-05', '06:30:00', 'Cycling', 0, 5000, 0);


ALTER TABLE `its340project`.`generalmedicalhistorytable` 
ADD UNIQUE INDEX `GeneralMedicalHistoryID_UNIQUE` (`GeneralMedicalHistoryID` ASC) VISIBLE;

ALTER TABLE `its340project`.`generalmedicalhistorytable` 
ADD UNIQUE INDEX `PatientID_UNIQUE` (`GeneralMedicalHistoryID` ASC) VISIBLE;