-- Create the Database 
CREATE DATABASE SCDAssignment;
GO
-- Select the database to create and manage the tables.
USE SCDAssignment;
GO

-- Create the employee dimension table.
-- Stores employee information and tracks historical changes
-- using StartDate, EndDate, and IsCurrent.
CREATE TABLE DimEmployee (
    EmployeeKey INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeAlternateKey INT NOT NULL,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    DateOfHire DATE NOT NULL,
    EmailAddress NVARCHAR(100),
    PhoneNumber NVARCHAR(20),
    Department NVARCHAR(50),
    JobTitle NVARCHAR(50),
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    IsCurrent BIT NOT NULL
);

-- Create the FactTimesheet table to store employee work hours.
-- EmployeeKey is a foreign key that links each timesheet
-- record to the corresponding employee in DimEmployee.
CREATE TABLE FactTimesheet (
    TimesheetKey INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeKey INT NOT NULL,
    WorkDate DATE NOT NULL,
    ProjectCode NVARCHAR(20) NULL,
    HoursWorked DECIMAL(5,2) NOT NULL,

    CONSTRAINT FK_FactTimesheet_DimEmployee
    FOREIGN KEY (EmployeeKey)
    REFERENCES DimEmployee(EmployeeKey)
);

-- Create the staging table for incoming employee timesheet data.
-- Holds new employee records and changes to existing employees
-- before they are processed using SCD logic.
CREATE TABLE StagingEmployeeTimesheet (
    EmployeeID INT,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    DateOfHire DATE,
    EmailAddress NVARCHAR(100),
    PhoneNumber NVARCHAR(20),
    Department NVARCHAR(50),
    JobTitle NVARCHAR(50),
    WorkDate DATE NOT NULL,
    ProjectCode NVARCHAR(20),
    HoursWorked DECIMAL(5,2) NOT NULL
);
