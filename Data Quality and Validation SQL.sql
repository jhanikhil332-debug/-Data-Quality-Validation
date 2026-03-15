CREATE DATABASE etl_data_quality;
USE etl_data_quality;

### Question:7 Write an SQL query on Sales_Transactions to list all duplicate keys and their counts using the
#business key (Customer_ID + Product_ID + Txn_Date + Txn_Amount )

CREATE TABLE Sales_Transactions (
    Transaction_ID INT PRIMARY KEY,
    Customer_ID INT,
    Product_ID VARCHAR(10),
    Txn_Date DATE,
    Txn_Amount DECIMAL(10,2)
);

INSERT INTO Sales_Transactions VALUES
(1,101,'P01','2024-05-10',500),
(2,101,'P01','2024-05-10',500),
(3,102,'P02','2024-05-11',700),
(4,205,'P03','2024-05-12',400),
(5,103,'P04','2024-05-13',900),
(6,309,'P05','2024-05-14',300);

SELECT 
Customer_ID,
Product_ID,
Txn_Date,
Txn_Amount,
COUNT(*) AS duplicate_count
FROM Sales_Transactions
GROUP BY Customer_ID, Product_ID, Txn_Date, Txn_Amount
HAVING COUNT(*) > 1;

### Question:8 Identify Sales_Transactions.Customer_ID values that violate referential integrity when joined with
#Customers_Master and write a query to detect such violations.

CREATE TABLE Customers_Master (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(50)
);

INSERT INTO Customers_Master VALUES
(101,'Rahul'),
(102,'Anita'),
(103,'Vikas'),
(104,'Priya');

SELECT DISTINCT s.Customer_ID
FROM Sales_Transactions s
LEFT JOIN Customers_Master c
ON s.Customer_ID = c.Customer_ID
WHERE c.Customer_ID IS NULL;