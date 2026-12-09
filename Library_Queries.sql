CREATE DATABASE library_db;
USE library_db;
CREATE TABLE Books (
    Book_ID VARCHAR(20) PRIMARY KEY,
    Book_Title VARCHAR(255),
    Author VARCHAR(255),
    Category VARCHAR(100),
    Publisher VARCHAR(100),
    Publication_Year INT,
    ISBN VARCHAR(50),
    Total_Copies INT,
    Available_Copies INT
);
CREATE TABLE Members (
    Member_ID VARCHAR(20) PRIMARY KEY,
    Member_Name VARCHAR(255),
    Member_Type VARCHAR(50),
    Department VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100),
    Join_Date DATE,
    Active VARCHAR(10)
);
CREATE TABLE Transactions (
    Transaction_ID VARCHAR(20) PRIMARY KEY,
    Book_ID VARCHAR(20),
    Member_ID VARCHAR(20),
    Issue_Date DATE,
    Due_Date DATE,
    Return_Date DATE,
    Fine_INR INT,
    Status VARCHAR(50)
);
DROP TABLE Members;
CREATE TABLE Members (
    Member_ID VARCHAR(20) PRIMARY KEY,
    Member_Name VARCHAR(255),
    Member_Type VARCHAR(50),
    Department VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100),
    Join_Date DATE,
    Active VARCHAR(10)
);
DROP TABLE Members;
CREATE TABLE Members (
    Member_ID VARCHAR(20) PRIMARY KEY,
    Member_Name VARCHAR(255),
    Member_Type VARCHAR(50),
    Department VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100),
    Join_Date DATE,
    Active VARCHAR(10)
);
USE library_db;
DROP TABLE Members;

CREATE TABLE Members (
    Member_ID VARCHAR(50),
    Member_Name VARCHAR(255),
    Member_Type VARCHAR(50),
    Department VARCHAR(100),
    Phone VARCHAR(50),
    Email VARCHAR(100),
    Join_Date VARCHAR(50), 
    Active VARCHAR(20)
);
USE library_db;
DROP TABLE transactions;

CREATE TABLE transactions (
    Transaction_ID VARCHAR(50),
    Book_ID VARCHAR(50),
    Member_ID VARCHAR(50),
    Issue_Date VARCHAR(50),
    Due_Date VARCHAR(50),
    Return_Date VARCHAR(50),
    Fine_INR VARCHAR(50),
    Status VARCHAR(50)
);
SELECT 
    b.Book_Title, 
    COUNT(t.Transaction_ID) AS Times_Borrowed
FROM transactions t
JOIN books b ON t.Book_ID = b.Book_ID
GROUP BY b.Book_Title
ORDER BY Times_Borrowed DESC
LIMIT 5;
SELECT 
    m.Member_Name, 
    COUNT(t.Transaction_ID) AS Books_Borrowed
FROM transactions t
JOIN members m ON t.Member_ID = m.Member_ID
GROUP BY m.Member_Name
ORDER BY Books_Borrowed DESC
LIMIT 5;
SELECT 
    b.Category, 
    COUNT(t.Transaction_ID) AS Total_Borrowed
FROM transactions t
JOIN books b ON t.Book_ID = b.Book_ID
GROUP BY b.Category
ORDER BY Total_Borrowed DESC;
SELECT 
    LEFT(t.Issue_Date, 7) AS Month_Year, 
    COUNT(t.Transaction_ID) AS Total_Borrowed
FROM transactions t
GROUP BY Month_Year
ORDER BY Month_Year;
SELECT 
    Status, 
    COUNT(Transaction_ID) AS Total_Count
FROM transactions
GROUP BY Status;