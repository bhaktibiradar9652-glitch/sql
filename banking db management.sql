
show databases;
create database bankingdb;
use bankingdb;


create table customers(
customerid int primary key,
firstname varchar(50),
lastname varchar(50),
email varchar(100),
phone varchar(15),
accountcreationdate date);

describe customers;


CREATE TABLE Accounts (
AccountID INT,
AccountType VARCHAR(20),
Balance DECIMAL (10,2)
);

CREATE TABLE Transactions (
TransactionID INT,
TransactionDate DATE,
Amount DECIMAL(10,2),
TransactionType VARCHAR(20));


CREATE TABLE Branches (
BranchID INT,
BranchName VARCHAR(100),
BranchAddress VARCHAR(200),
BranchPhone VARCHAR(15));

CREATE TABLE AccountBranches (
AssignmentDate DATE
);

CREATE TABLE Loans (
    LoanID INT,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE
);

ALTER TABLE Customers
ADD DateOfBirth DATE;

ALTER TABLE Customers
MODIFY Phone VARCHAR(20);

ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (Balance >= 1000);

DROP TABLE AccountBranches;

ALTER TABLE Customers
ADD PRIMARY KEY (CustomerID);

ALTER TABLE Accounts
ADD CustomerID INT;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

ALTER TABLE Customers
MODIFY FirstName VARCHAR(50) NOT NULL;

ALTER TABLE Customers
ADD CONSTRAINT uq_Email UNIQUE (Email);

alter table accounts add constraint foreign key (customerid) references customers(customerid);

select *from accounts;

alter table accounts add branchid int;

alter table transactions add accountid int;

alter table loans add customerid int;


alter table accounts add constraint foreign key (branchid) references branches(branchid);

alter table branches add primary key (branchid);

alter table branches modify branchid int primary key;

describe branches;

select *from transactions;

alter table transactions add accountid int primary key;

alter table transactions drop column accountid;

alter table transactions add constraint foreign key(accountid) references accounts(accountid);

describe accounts ;

alter table accounts modify accountid int primary key;

select*from loans;

alter table loans add customerid int primary key;

alter table loans add constraint foreign key (customerid) references customers(customersid);


describe customers;

select * from loans; 

describe loans;

alter table customers
add accountcreationdate date;


alter table customers
drop column accountcreationdate;

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
(101,'Rahul','Sharma','rahul@gmail.com','9876543210','1998-04-15'),
(102,'aditi','rakh','aditi@gmail.com','85321629837','2008-03-24'),
(103,'sumit','jadhav','sumit@gmail.com','874655426','2007-06-20'),
(104,'mayur','khedhkar','mayur@gmqil.com','451626522','2006-06-04'),
(105,'adarsh','biradar','adardh@gmail.com','3254854326','2012-09-28');


select *from accounts;

INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(201,101,'Savings',25000);

INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(202,102,'saving',30000),
(203,103,'current',4000),
(204,104,'current',25000),
(205,105,'saving',3026);

select *from accounts;

select *from transactions;

insert into transactions
 (transactionid, transactiondate, amount, transactiontype) 
 values
(1, '2026-05-28', 250000, 'Deposit'),
(2, '2026-05-29', 15000, 'Withdrawal'),
(3, '2026-05-30', 50000, 'Deposit'),
(4, '2026-06-01', 10000, 'Transfer'),
(5, '2026-06-02', 75000, 'Deposit');

select *from loans;

insert into loans
(loanID, loanAmount, interestRate, startDate, endDate)
values
(1, 500000, 8.5, '2026-01-01', '2031-01-01'),
(2, 300000, 7.5, '2026-02-15', '2030-02-15'),
(3, 750000, 9.0, '2026-03-01', '2036-03-01'),
(4, 200000, 8.0, '2026-04-10', '2031-04-10'),
(5, 1000000, 9.5, '2026-05-01', '2036-05-01');

select *from branches;
 
 insert into branches
(branchid, branchname, branchaddress, branchphone)
values
(1, 'pune main branch', 'fc road, pune', '9876543210'),
(2, 'mumbai branch', 'andheri, mumbai', '9876543211'),
(3, 'nashik branch', 'college road, nashik', '9876543212'),
(4, 'nagpur branch', 'sitabuldi, nagpur', '9876543213'),
(5, 'kolhapur branch', 'rajarampuri, kolhapur', '9876543214');



SET SQL_SAFE_UPDATES=0;

UPDATE Customers
SET Phone='9999999999'
WHERE CustomerID=101;

SELECT * FROM Customers;

UPDATE Customers
SET Email='rahul.sharma@gmail.com'
WHERE CustomerID=101;

SELECT * FROM Customers;

update accounts
set balance=3000
where customerid=101;

select *from accounts;

DELETE FROM Transactions
WHERE TransactionID = 2;

SELECT * FROM Transactions;

DELETE FROM Accounts
WHERE AccountID = 202;

SELECT * FROM Accounts;

delete from transactions
where transactionid=1;

delete from accounts
where accountid=202;

select *from transactions;

select *from accounts;

select *from customers;

SELECT FirstName, LastName, Email, Phone
FROM Customers;

select accountid,accounttype,balance from accounts ;

SELECT *
FROM Accounts
WHERE AccountType = 'Savings';

SELECT *
FROM Accounts
WHERE Balance > 25000;

SELECT *
FROM Transactions
WHERE Amount BETWEEN 5000 AND 20000;

select *FROM Customers
WHERE CustomerID IN (101,102,103);

SELECT *
FROM Customers
WHERE FirstName LIKE 'R%';

select *from accounts where accounttype="current";

select *from accounts where balance<15000;

select *from transactions where amount between 1000 and 10000;

select * from customers where customerid in(104,105);

select *from customers where lastname like "s%";

SELECT *
FROM Customers
ORDER BY FirstName ASC;

SELECT *
FROM Accounts
ORDER BY Balance DESC;

SELECT DISTINCT AccountType
FROM Accounts;

SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 3;

select *from transactions limit 5 offset 2;

SELECT *FROM customers
ORDER BY LastName ASC;

SELECT *
FROM transactions
ORDER BY Amount DESC
LIMIT 5;

SELECT DISTINCT TransactionType
FROM transactions;

SELECT *
FROM transactions
LIMIT 4 OFFSET 3;

select *from customers where phone is null;

select *from customers  where email is not null;

SELECT *
FROM customers
WHERE Email IS NULL;

SELECT *
FROM accounts
WHERE Balance IS NOT NULL;

SELECT AccountID,Balance,
CASE
WHEN Balance >= 50000 THEN 'Premium Account'
WHEN Balance >= 25000 THEN 'Standard Account'
ELSE 'Basic Account'
END AS AccountCategory
FROM Accounts;

select TransactionID,Amount,
CASE
WHEN Amount >= 50000 THEN 'High Transaction'
WHEN Amount >= 25000 THEN 'Medium Transaction'
ELSE 'Low Transaction'
END AS TransactionCategory
FROM transactions;

SELECT AccountID,Balance,
RANK() OVER (ORDER BY Balance DESC) AS BalanceRank
FROM Accounts;

SELECT TransactionID,Amount,
SUM(Amount) OVER (ORDER BY TransactionDate) AS RunningTotal
FROM Transactions;

SELECT TransactionID,Amount,
AVG(Amount) OVER () AS AverageTransaction
FROM Transactions;

SELECT AccountID,Balance,
RANK() OVER (ORDER BY Balance DESC) AS BalanceRank
FROM Accounts;

SELECT AccountID,Balance,
SUM(Balance) OVER (ORDER BY AccountID)
AS RunningTotal
FROM Accounts;

SELECT TransactionID,Amount,
MAX(Amount) OVER () AS MaximumAmount
FROM Transactions;

SELECT *FROM Customers
WHERE FirstName LIKE 'A%';

SELECT *FROM Customers
WHERE Email LIKE '%gmail%';

SELECT *FROM Customers
WHERE LastName LIKE '%kar';

SELECT *FROM customers
WHERE firstname LIKE 'R%';

select *from customers
where email like '%yahoo%';

select *from customers
where lastname like 'P%';

select *from  customers
where phone like '%99';

SELECT *
FROM Accounts
WHERE AccountType IN ('Savings', 'Current');

SELECT *
FROM Transactions
WHERE TransactionType IN ('Deposit', 'Withdrawal');

SELECT *
FROM Customers
WHERE CustomerID IN (101,102,105);

select *from accounts
where accounttype in ('salary','savings');

select *from transactions where transactiontype in ('payment','deposit');
select *from transactions;

select *from customers
where customerid in (103,104);

select *from accounts
where accountid in (101,102,103);

SELECT *
FROM Customers
ORDER BY LastName ASC;

SELECT *
FROM Accounts
ORDER BY Balance DESC;

SELECT *
FROM Transactions
ORDER BY TransactionDate DESC;

select * from customers
order by firstname asc;

select * from accounts
order by accounttype asc;

select * from transactions
order by amount desc;

select * from customers
order by dateofbirth asc;

SELECT * FROM Accounts
ORDER BY Balance DESC
LIMIT 5;

SELECT *
FROM Customers
LIMIT 3;

SELECT *
FROM Transactions
LIMIT 5 OFFSET 3;

select * from transactions order by amount desc limit 3;

select * from customers limit 4;

select * from accounts limit 3 offset 2;

select * from transactions order by transactiondate desc limit 5;

SELECT *FROM Accounts
WHERE AccountType = 'Savings'
ORDER BY Balance DESC;

SELECT *
FROM Customers WHERE FirstName LIKE 'S%'
LIMIT 5;

SELECT * FROM Transactions
WHERE TransactionType IN ('Deposit','Withdrawal')
ORDER BY TransactionDate DESC;

select * from customers;

SELECT
FirstName,
UPPER(FirstName) AS UpperCaseName
FROM customers;

SELECT
FirstName,
LOWER(FirstName) AS LowerCaseName
FROM customers;

SELECT
FirstName,
LENGTH(FirstName) AS NameLength
FROM customers;

SELECT
FirstName,
LEFT(FirstName,3) AS Initials
FROM customers;

SELECT
CONCAT(FirstName,' - ',LastName) AS FullName
FROM customers;

SELECT ROUND(1256.75) AS Rounded_Value;


SELECT CEIL(1256.25) AS Ceiling_Value;

SELECT FLOOR(1256.75) AS Floor_Value;

SELECT ABS(-2500) AS Absolute_Value;

SELECT MOD(25,4) AS Remainder;

select *from customer;

SELECT CURDATE(); 

SELECT NOW();

SELECT CustomerID,
YEAR(DateOfBirth) AS BirthYear
FROM customers;

SELECT CustomerID,
MONTH(DateOfBirth) AS BirthMonth
FROM customers;

SELECT CustomerID,
DATEDIFF(CURDATE(),DateOfBirth) AS Days
FROM customers;

SELECT First Name,DateOfBirth,
IF(YEAR(DateOfBirth) <= 1995,'Adult','Young') AS Category
FROM Customers;

SELECT FirstName,
IFNULL(Phone, 'Not Available') AS PhoneNumber
FROM Customers;

SELECT GREATEST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS LatestBirthDate;

SELECT LEAST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS EarliestBirthDate;

SELECT FirstName,
NULLIF(FirstName,'Priya') AS Result
FROM Customers;

SELECT SUM(Balance) as total_balance
FROM Accounts;

SELECT AVG(Balance) AS average_balance
FROM Accounts;

SELECT MAX(Balance) AS highest_balance
FROM Accounts;

SELECT MIN(Balance) AS lowest_balance
FROM Accounts;

SELECT COUNT(*) AS total_accounts
FROM Accounts;

SELECT  AccountType,
SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType;

SELECT AccountType,
SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType
HAVING SUM(Balance) > 25000;

Select LoanID, CustomerID, LoanAmount, RANK() OVER(
ORDER BY LoanAmount DESC)
 AS LoanRank
FROM Loans;

SELECT LoanID, CustomerID,LoanAmount,
DENSE_RANK() OVER(
ORDER BY LoanAmount DESC)
AS DenseRank
FROM Loans;

SELECT LoanID, CustomerID,LoanAmount,
ROW_NUMBER() OVER(ORDER BY LoanAmount DESC)
AS RowNumber
FROM Loans;

SELECT LoanID,CustomerID,LoanAmount,
ROW_NUMBER() OVER(PARTITION BY CustomerID ORDER BY LoanAmount DESC)
AS RowNum
FROM Loans;

SELECT LoanID, CustomerID,LoanAmount,
SUM(LoanAmount) OVER(ORDER BY LoanAmount DESC)
AS RunningTotal
FROM Loans;

SELECT LoanID,CustomerID,LoanAmount,
LAG(LoanAmount) OVER(ORDER BY LoanAmount DESC)
AS PreviousLoanAmount
FROM Loans;

SELECT LoanID, CustomerID, LoanAmount,
LEAD(LoanAmount) OVER(ORDER BY LoanAmount DESC)
AS NextLoanAmount
FROM Loans;

SELECT
    a.AccountID, a.AccountType, a.Balance,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
FROM Accounts a
INNER JOIN Transactions t
ON a.AccountID = t.AccountID;

SELECT
    a.AccountID, a.AccountType, a.Balance,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
FROM Accounts a
LEFT JOIN Transactions t
ON a.AccountID = t.AccountID;

SELECT
    a.AccountID, a.AccountType, a.Balance,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
FROM Accounts a
INNER JOIN Transactions t
ON a.AccountID = t.AccountID
WHERE t.TransactionType = 'Deposit';

SELECT
    a.AccountID, a.AccountType, a.Balance,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
FROM Accounts a
INNER JOIN Transactions t
ON a.AccountID = t.AccountID
WHERE a.Balance > 30000
ORDER BY a.Balance DESC;






































































