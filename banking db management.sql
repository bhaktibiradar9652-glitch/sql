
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
































