-- Select the database for the SCD assignment.
USE SCDAssignment;
GO

-- SCD Type 1: Update employee contact information.
-- Use the latest staging record for each employee.
-- Update email addresses and phone numbers without creating history.
;WITH LatestEmployee AS (
    SELECT
        EmployeeID,
        EmailAddress,
        PhoneNumber,
        ROW_NUMBER() OVER (
            PARTITION BY EmployeeID
            ORDER BY WorkDate DESC
        ) AS RowNum
    FROM dbo.StagingEmployeeTimesheet
)
UPDATE d
SET
    d.EmailAddress = s.EmailAddress,
    d.PhoneNumber = s.PhoneNumber
FROM dbo.DimEmployee AS d
INNER JOIN LatestEmployee AS s
    ON d.EmployeeAlternateKey = s.EmployeeID
WHERE s.RowNum = 1
  AND (
      d.EmailAddress <> s.EmailAddress
      OR d.PhoneNumber <> s.PhoneNumber
  );


-- SCD Type 2: Close existing employee records.
-- Find employees whose department or job title has changed.
-- Set EndDate to the day before the change and IsCurrent to 0.
;WITH EmployeeChanges AS (
    SELECT
        s.EmployeeID,
        MIN(s.WorkDate) AS ChangeDate
    FROM dbo.StagingEmployeeTimesheet AS s
    INNER JOIN dbo.DimEmployee AS d
        ON s.EmployeeID = d.EmployeeAlternateKey
    WHERE d.IsCurrent = 1
      AND (
          d.Department <> s.Department
          OR d.JobTitle <> s.JobTitle
      )
    GROUP BY s.EmployeeID
)
UPDATE d
SET
    d.EndDate = DATEADD(DAY, -1, c.ChangeDate),
    d.IsCurrent = 0
FROM dbo.DimEmployee AS d
INNER JOIN EmployeeChanges AS c
    ON d.EmployeeAlternateKey = c.EmployeeID
WHERE d.IsCurrent = 1;


-- SCD Type 2: Insert new versions of changed employees.
-- Preserve the original DateOfHire (SCD Type 0).
-- Start the new record after the previous record ends.
-- Mark the new employee record as current.
;WITH LatestEmployee AS (
    SELECT
        s.*,
        ROW_NUMBER() OVER (
            PARTITION BY s.EmployeeID
            ORDER BY s.WorkDate DESC
        ) AS RowNum
    FROM dbo.StagingEmployeeTimesheet AS s
)
INSERT INTO dbo.DimEmployee (
    EmployeeAlternateKey,
    FirstName,
    LastName,
    DateOfHire,
    EmailAddress,
    PhoneNumber,
    Department,
    JobTitle,
    StartDate,
    EndDate,
    IsCurrent
)
SELECT
    s.EmployeeID,
    s.FirstName,
    s.LastName,
    d.DateOfHire,
    s.EmailAddress,
    s.PhoneNumber,
    s.Department,
    s.JobTitle,
    DATEADD(DAY, 1, d.EndDate),
    '9999-12-31',
    1
FROM LatestEmployee AS s
INNER JOIN dbo.DimEmployee AS d
    ON s.EmployeeID = d.EmployeeAlternateKey
WHERE s.RowNum = 1
  AND d.IsCurrent = 0
  AND NOT EXISTS (
      SELECT 1
      FROM dbo.DimEmployee AS currentRecord
      WHERE currentRecord.EmployeeAlternateKey = s.EmployeeID
        AND currentRecord.IsCurrent = 1
  );

-- Insert new employees from the staging table.
-- Select the latest record for each new employee.
-- Avoid inserting employees who already exist in DimEmployee.
;WITH NewEmployees AS (
    SELECT
        s.*,
        ROW_NUMBER() OVER (
            PARTITION BY s.EmployeeID
            ORDER BY s.WorkDate DESC
        ) AS RowNum
    FROM dbo.StagingEmployeeTimesheet AS s
)
INSERT INTO dbo.DimEmployee (
    EmployeeAlternateKey,
    FirstName,
    LastName,
    DateOfHire,
    EmailAddress,
    PhoneNumber,
    Department,
    JobTitle,
    StartDate,
    EndDate,
    IsCurrent
)
SELECT
    s.EmployeeID,
    s.FirstName,
    s.LastName,
    s.DateOfHire,
    s.EmailAddress,
    s.PhoneNumber,
    s.Department,
    s.JobTitle,
    s.DateOfHire,
    '9999-12-31',
    1
FROM NewEmployees AS s
WHERE s.RowNum = 1
  AND NOT EXISTS (
      SELECT 1
      FROM dbo.DimEmployee AS d
      WHERE d.EmployeeAlternateKey = s.EmployeeID
  );

-- Insert new timesheet records from the staging table.
-- Match each timesheet to the employee record valid on its work date.
-- Prevent duplicate timesheets for the same employee, date, and project.
INSERT INTO dbo.FactTimesheet (
    EmployeeKey,
    WorkDate,
    ProjectCode,
    HoursWorked
)
SELECT
    d.EmployeeKey,
    s.WorkDate,
    s.ProjectCode,
    s.HoursWorked
FROM dbo.StagingEmployeeTimesheet AS s
INNER JOIN dbo.DimEmployee AS d
    ON s.EmployeeID = d.EmployeeAlternateKey
    AND s.WorkDate >= d.StartDate
    AND s.WorkDate <= d.EndDate
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.FactTimesheet AS f
    WHERE f.EmployeeKey = d.EmployeeKey
      AND f.WorkDate = s.WorkDate
      AND f.ProjectCode = s.ProjectCode
);