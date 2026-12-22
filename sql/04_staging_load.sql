-- Load 20 new timesheet records into the staging table.
-- The data includes new employees and changes to
-- existing employee information.
-- These records will be processed using SCD Types 0, 1, and 2.

USE SCDAssignment;
GO

INSERT INTO dbo.StagingEmployeeTimesheet (
    EmployeeID,
    FirstName,
    LastName,
    DateOfHire,
    EmailAddress,
    PhoneNumber,
    Department,
    JobTitle,
    WorkDate,
    ProjectCode,
    HoursWorked
)
VALUES
-- Employee 101 (Alice) no changes (Fact only, SCD0 stable) attempt to change DateOfHire
(101, 'Alice', 'Johnson', '2018-02-15', 'alice.j@example.com', '555-1111', 'Finance', 'Analyst', '2023-11-01', 'PRJ002', 8),
-- Employee 102 (Bob) Email + Phone update (SCD1 overwrite)
(102, 'Bob', 'Smith', '2016-03-20', 'bob.cnew@corp.com', '555-2229', 'IT', 'Developer', '2023-11-01', 'PRJ003', 7),
-- Employee 103 (Carol) Department change (SCD2)
(103, 'Carol', 'White', '2017-07-01', 'carol.w@example.com', '555-3333', 'Operations', 'Coordinator', '2023-11-02', 'PRJ004', 6.5),
-- Employee 104 (David) Job title change (SCD2)
(104, 'David', 'Brown', '2018-01-10', 'david.b@example.com', '555-4444', 'Marketing', 'Manager', '2023-11-02', 'PRJ001', 8),
-- Employee 105 (Ella) No change
(105, 'Ella', 'Green', '2019-05-05', 'ella.g@example.com', '555-5555', 'Finance', 'Manager', '2023-11-03', 'PRJ005', 7.5),
-- Employee 106 (Frank) Phone update (SCD1)
(106, 'Frank', 'Harris', '2020-09-17', 'frank.h@example.com', '555-6699', 'IT', 'Support', '2023-11-04', 'PRJ002', 6),
-- Employee 107 (Grace) Department change (SCD2)
(107, 'Grace', 'Lee', '2021-11-30', 'grace.l@example.com', '555-7777', 'Operations', 'Associate', '2023-11-05', 'PRJ006', 7),
-- Employee 108 (Henry) No change
(108, 'Henry', 'Adams', '2015-04-25', 'henry.a@example.com', '555-8888', 'Operations', 'Supervisor', '2023-11-06', 'PRJ004', 8),
-- Employee 109 (Isabel) Job title change (SCD2) attempt to change DateOfHire
(109, 'Isabel', 'Clark', '1999-08-22', 'isabel.c@example.com', '555-9999', 'Legal', 'Senior Advisor', '2023-11-07', 'PRJ001', 7),
-- Employee 110 (Jack) No change
(110, 'Jack', 'Turner', '2017-12-12', 'jack.t@example.com',  '555-0000', 'R&D', 'Engineer', '2023-11-08', 'PRJ003', 5.5),
-- New employee 111 (Laura) full dimension insert needed
(111, 'Laura', 'Perez', '2022-05-10', 'laura.perez@corp.com', '555-1212', 'Marketing', 'Content Strategist', '2023-11-07', 'PRJ002', 6),
-- Employee 101 again (no change, repeat fact row)
(101, 'Alice', 'Johnson', '2018-02-15', 'alice.j@example.com', '555-1111', 'Finance', 'Analyst', '2023-11-10', 'PRJ005', 8),
-- Employee 102 again (after SCD1 update should apply once, facts tie to same key)
(102, 'Bob', 'Smith', '2016-03-20', 'bob.cnew@corp.com', '555-2229', 'IT', 'Developer', '2023-11-09', 'PRJ006', 7.5),
-- Employee 103 again (after SCD2 department change new EmployeeKey should apply)
(103, 'Carol', 'White', '2017-07-01', 'carol.w@example.com', '555-3333', 'Operations', 'Coordinator', '2023-11-12', 'PRJ001', 6),
-- Employee 104 again (after SCD2 job title change new EmployeeKey)
(104, 'David', 'Brown', '2018-01-10', 'david.b@example.com', '555-4444', 'Marketing', 'Manager', '2023-11-12', 'PRJ002', 7),
-- Employee 107 again (after SCD2 department change new EmployeeKey)
(107, 'Grace', 'Lee', '2021-11-30', 'grace.l@example.com', '555-7777', 'Operations', 'Associate', '2023-11-13', 'PRJ004', 8),
-- New employee 112 (completely new row)
(112, 'Mark', 'Nguyen', '2022-06-20', 'mark.nguyen@corp.com', '555-2323', 'Finance', 'Analyst', '2023-11-14', 'PRJ005', 6.5),
-- Employee 106 again (with phone already updated no new SCD, fact only)
(106, 'Frank', 'Harris', '2020-09-17', 'frank.h@example.com', '555-6699', 'IT', 'Support', '2023-11-15', 'PRJ006', 7),
-- Employee 109 again (after SCD2 job change new EmployeeKey) attempt to change DateOfHire
(109, 'Isabel', 'Clark', '1999-08-22', 'isabel.c@example.com', '555-9999', 'Legal', 'Senior Advisor', '2023-11-16', 'PRJ003', 8),
-- Employee 111 again (no change, repeat fact row)
(111, 'Laura', 'Perez', '2022-05-10', 'laura.perez@corp.com', '555-1212', 'Marketing', 'Content Strategist', '2023-11-09', 'PRJ005', 8);