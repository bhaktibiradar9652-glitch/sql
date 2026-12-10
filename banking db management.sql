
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
























