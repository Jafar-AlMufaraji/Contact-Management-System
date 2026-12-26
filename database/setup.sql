USE master;
IF DB_ID(N'ContactsDB') IS NULL
    EXEC(N'CREATE DATABASE ContactsDB');
GO
USE ContactsDB;
GO
IF DB_NAME() <> N'ContactsDB' THROW 50000, 'Select ContactsDB first.', 1;
IF OBJECT_ID(N'dbo.Contacts') IS NOT NULL OR OBJECT_ID(N'dbo.Countries') IS NOT NULL
    THROW 50001, 'Existing tables found. Use a fresh instance for setup.', 1;

SET XACT_ABORT ON;
BEGIN TRANSACTION;
CREATE TABLE dbo.Countries (
    CountryID int IDENTITY PRIMARY KEY,
    CountryName nvarchar(50) NOT NULL UNIQUE,
    Code nvarchar(3) NULL,
    PhoneCode nvarchar(10) NULL
);
CREATE TABLE dbo.Contacts (
    ContactID int IDENTITY PRIMARY KEY,
    FirstName nvarchar(50) NOT NULL,
    LastName nvarchar(50) NOT NULL,
    Email nvarchar(50) NOT NULL,
    Phone nvarchar(20) NOT NULL,
    Address nvarchar(200) NOT NULL,
    DateOfBirth datetime NOT NULL,
    CountryID int NOT NULL REFERENCES dbo.Countries(CountryID),
    ImagePath nvarchar(500) NULL
);
INSERT dbo.Countries (CountryName, Code, PhoneCode) VALUES
('Iraq','IQ','+964'), ('Jordan','JO','+962'), ('Canada','CA','+1'),
('United Kingdom','GB','+44'), ('United States','US','+1');
COMMIT;
