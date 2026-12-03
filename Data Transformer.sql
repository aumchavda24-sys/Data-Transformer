-- CREATE DATABASE IF NOT EXISTS DataTransformer;
-- USE DataTransformer;

-- 1. Customers Table
-- CREATE TABLE Customers (
--     CustomerID INT PRIMARY KEY,
--     FirstName VARCHAR(50),
--     LastName VARCHAR(50),
--     Email VARCHAR(100),
--     RegistrationDate DATE
-- );

-- INSERT INTO Customers (CustomerID, FirstName, LastName, Email, RegistrationDate) VALUES
-- (1, 'John', 'Doe', '  john.doe@email.com  ', '2022-03-15'),
-- (2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02'),
-- (3, 'Alice', 'Brown', ' alice.brown@email.com', '2023-01-10'),
-- (4, 'Bob', 'Wilson', 'bob.wilson@email.com ', '2023-05-22');

-- 2. Orders Table
-- CREATE TABLE Orders (
--     OrderID INT PRIMARY KEY,
--     CustomerID INT,
--     OrderDate DATE,
--     TotalAmount DECIMAL(10, 2),
--     FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
-- );

-- INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
-- (101, 1, '2023-07-01', 150.50),
-- (102, 2, '2023-07-03', 200.75),
-- (103, 1, '2023-07-10', 650.00),
-- (104, 3, '2023-07-15', 1200.00);

-- 3. Employees Table
-- CREATE TABLE Employees (
--     EmployeeID INT PRIMARY KEY,
--     FirstName VARCHAR(50),
--     LastName VARCHAR(50),
--     Department VARCHAR(50),
--     HireDate DATE,
--     Salary DECIMAL(10, 2)
-- );

-- INSERT INTO Employees (EmployeeID, FirstName, LastName, Department, HireDate, Salary) VALUES
-- (1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
-- (2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00),
-- (3, 'David', 'Clark', 'IT', '2019-08-10', 85000.00),
-- (4, 'Emily', 'Davis', 'Marketing', '2022-06-01', 42000.00);

-- 1. INNER JOIN: Retrieve all orders and customer details where orders exist.
SELECT o.OrderID, o.OrderDate, o.TotalAmount, c.CustomerID, c.FirstName, c.LastName, c.Email
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID;

-- 2. LEFT JOIN: Retrieve all customers and their corresponding orders (if any).
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- 3. RIGHT JOIN: Retrieve all orders and their corresponding customers (if any).
SELECT o.OrderID, o.OrderDate, o.TotalAmount, c.CustomerID, c.FirstName, c.LastName
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- 4. FULL OUTER JOIN: Retrieve all customers and all orders, regardless of matching.
-- (MySQL does not support FULL OUTER JOIN directly; use UNION of LEFT and RIGHT JOIN)
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
UNION
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- 5. Subquery to find customers who have placed orders worth more than the average amount.
SELECT DISTINCT c.CustomerID, c.FirstName, c.LastName, c.Email
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.TotalAmount > (SELECT AVG(TotalAmount) FROM Orders);

-- 6. Subquery to find employees with salaries above the average salary.
SELECT EmployeeID, FirstName, LastName, Department, Salary
FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);

-- 7. Extract the year and month from the OrderDate.
SELECT 
    OrderID,
    OrderDate,
    YEAR(OrderDate) AS OrderYear,
    MONTH(OrderDate) AS OrderMonth
FROM Orders;

-- 8. Calculate the difference in days between two dates (order date and current date).
SELECT 
    OrderID,
    OrderDate,
    CURRENT_DATE AS Today,
    DATEDIFF(CURRENT_DATE, OrderDate) AS DaysSinceOrder
FROM Orders;

-- 9. Format the OrderDate to a more readable format (e.g., 'DD-MMM-YYYY').
SELECT 
    OrderID,
    OrderDate,
    DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedOrderDate
FROM Orders;

-- 10. Concatenate FirstName and LastName to form a full name.
SELECT 
    CustomerID,
    CONCAT(FirstName, ' ', LastName) AS FullName
FROM Customers;

-- 11. Replace part of a string (e.g., replace 'John' with 'Jonathan').
SELECT 
    CustomerID,
    FirstName,
    REPLACE(FirstName, 'John', 'Jonathan') AS UpdatedFirstName
FROM Customers;

-- 12. Convert FirstName to uppercase and LastName to lowercase.
SELECT 
    CustomerID,
    UPPER(FirstName) AS UpperFirstName,
    LOWER(LastName) AS LowerLastName
FROM Customers;

-- 13. Trim extra spaces from the Email field.
SELECT 
    CustomerID,
    Email AS OriginalEmail,
    TRIM(Email) AS CleanedEmail
FROM Customers;

-- 14. Calculate the running total of TotalAmount for each order.
SELECT 
    OrderID,
    OrderDate,
    TotalAmount,
    SUM(TotalAmount) OVER (ORDER BY OrderDate, OrderID) AS RunningTotal
FROM Orders;

-- 15. Rank orders based on TotalAmount using the RANK() function.
SELECT 
    OrderID,
    CustomerID,
    TotalAmount,
    RANK() OVER (ORDER BY TotalAmount DESC) AS AmountRank
FROM Orders;

-- 16. Assign a discount based on TotalAmount in orders (e.g., > 1000: 10% off, > 500: 5% off).
SELECT 
    OrderID,
    TotalAmount,
    CASE 
        WHEN TotalAmount > 1000 THEN '10% Off'
        WHEN TotalAmount > 500 THEN '5% Off'
        ELSE 'No Discount'
    END AS DiscountTier,
    CASE 
        WHEN TotalAmount > 1000 THEN TotalAmount * 0.90
        WHEN TotalAmount > 500 THEN TotalAmount * 0.95
        ELSE TotalAmount
    END AS FinalAmount
FROM Orders;

-- 17. Categorize employees' salaries as high, medium, or low.
SELECT 
    EmployeeID,
    FirstName,
    LastName,
    Salary,
    CASE 
        WHEN Salary >= 75000 THEN 'High'
        WHEN Salary >= 50000 THEN 'Medium'
        ELSE 'Low'
    END AS SalaryCategory
FROM Employees;