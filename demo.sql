PRAGMA foreign_keys=ON;
BEGIN;
CREATE TABLE Customer(
 customer_id INTEGER PRIMARY KEY CHECK(customer_id>0),
 full_name TEXT NOT NULL CHECK(length(trim(full_name)) BETWEEN 1 AND 50),
 city TEXT NOT NULL CHECK(length(trim(city)) BETWEEN 1 AND 40)
) STRICT;
CREATE TABLE Account(
 account_id INTEGER PRIMARY KEY CHECK(account_id>0),
 account_type TEXT NOT NULL CHECK(account_type IN ('Current','Savings')),
 balance INTEGER NOT NULL CHECK(balance BETWEEN 0 AND 999999999),
 account_no TEXT NOT NULL UNIQUE CHECK(length(account_no) BETWEEN 1 AND 15),
 opened_on TEXT NOT NULL CHECK(date(opened_on,'+0 days') IS opened_on),
 customer_id INTEGER NOT NULL REFERENCES Customer(customer_id)
) STRICT;
CREATE TABLE Loan(
 loan_id INTEGER PRIMARY KEY CHECK(loan_id>0),
 loan_type TEXT NOT NULL CHECK(loan_type IN ('Home','Car','Personal')),
 principal INTEGER NOT NULL CHECK(principal BETWEEN 1 AND 999999999),
 loan_ref TEXT NOT NULL UNIQUE CHECK(length(loan_ref) BETWEEN 1 AND 15),
 issued_on TEXT NOT NULL CHECK(date(issued_on,'+0 days') IS issued_on),
 customer_id INTEGER NOT NULL REFERENCES Customer(customer_id)
) STRICT;
INSERT INTO Customer VALUES (1,'Lina Saad','Jazan'),(2,'Badr Ali','Riyadh'),(3,'Maha Adel','Abha');
INSERT INTO Account VALUES (101,'Savings',18500,'AC-1001','2026-01-12',1),(102,'Current',7200,'AC-1002','2026-02-08',2),(103,'Current',9300,'AC-1003','2026-03-15',1);
INSERT INTO Loan VALUES (5001,'Car',64000,'LN-8001','2026-05-10',2),(5002,'Home',420000,'LN-8002','2026-06-21',3),(5003,'Personal',12000,'LN-8003','2026-07-02',2);
COMMIT;
CREATE VIEW customer_summary AS
SELECT c.customer_id, c.full_name, IFNULL(a.total_balance,0) total_balance,
       IFNULL(l.total_principal,0) total_principal
FROM Customer c
LEFT JOIN (SELECT customer_id, SUM(balance) total_balance FROM Account GROUP BY customer_id) a
 ON a.customer_id=c.customer_id
LEFT JOIN (SELECT customer_id, SUM(principal) total_principal FROM Loan GROUP BY customer_id) l
 ON l.customer_id=c.customer_id;
SELECT * FROM customer_summary ORDER BY customer_id;
