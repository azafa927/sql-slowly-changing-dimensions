-- Insert the original 10 employees into DimEmployee.
-- These records represent the initial employee information.
-- All employees are initially marked as current (IsCurrent = 1).
-- EndDate is set to 9999-12-31 for active records.

USE SCDAssignment;
GO

INSERT INTO DimEmployee (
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
VALUES
(101, 'Alice', 'Johnson', '2015-02-15', 'alice.j@example.com', '555-1111', 'Finance', 'Analyst', '2015-02-15', '9999-12-31', 1),
(102, 'Bob', 'Smith', '2016-03-20', 'bob.s@example.com', '555-2222', 'IT', 'Developer', '2016-03-20', '9999-12-31', 1),
(103, 'Carol', 'White', '2017-07-01', 'carol.w@example.com', '555-3333', 'HR', 'Coordinator', '2017-07-01', '9999-12-31', 1),
(104, 'David', 'Brown', '2018-01-10', 'david.b@example.com', '555-4444', 'Marketing', 'Specialist', '2018-01-10', '9999-12-31', 1),
(105, 'Ella', 'Green', '2019-05-05', 'ella.g@example.com', '555-5555', 'Finance', 'Manager', '2019-05-05', '9999-12-31', 1),
(106, 'Frank', 'Harris', '2020-09-17', 'frank.h@example.com', '555-6666', 'IT', 'Support', '2020-09-17', '9999-12-31', 1),
(107, 'Grace', 'Lee', '2021-11-30', 'grace.l@example.com', '555-7777', 'Sales', 'Associate', '2021-11-30', '9999-12-31', 1),
(108, 'Henry', 'Adams', '2015-04-25', 'henry.a@example.com', '555-8888', 'Operations', 'Supervisor', '2015-04-25', '9999-12-31', 1),
(109, 'Isabel', 'Clark', '2018-08-22', 'isabel.c@example.com', '555-9999', 'Legal', 'Advisor', '2018-08-22', '9999-12-31', 1),
(110, 'Jack', 'Turner', '2017-12-12', 'jack.t@example.com',  '555-0000', 'R&D', 'Engineer', '2017-12-12', '9999-12-31', 1);