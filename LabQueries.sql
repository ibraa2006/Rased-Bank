-- Run after OracleBank.sql. Expected results refer to the original sample.
-- DML practice on a temporary row, preserving all original data
SAVEPOINT before_practice;
INSERT INTO Customer VALUES (99,'Test Client','Jazan');
UPDATE Customer SET city='Abha' WHERE customer_id=99;
SELECT * FROM Customer WHERE customer_id=99;
DELETE FROM Customer WHERE customer_id=99;
ROLLBACK TO before_practice;

-- Selection, sorting and logical operators
SELECT DISTINCT city FROM Customer ORDER BY city;
SELECT account_no,balance FROM Account WHERE balance BETWEEN 7000 AND 10000 ORDER BY balance DESC;
SELECT * FROM Customer WHERE city IN ('Abha','Jazan') AND full_name LIKE 'L%';
-- String, numerical, conversion and date functions
SELECT UPPER(full_name), LENGTH(full_name), SUBSTR(city,1,3) FROM Customer;
SELECT account_no,TO_CHAR(opened_on,'YYYY-MM-DD') opened,
       TRUNC(SYSDATE)-TRUNC(opened_on) days_open, ROUND(balance/1000,2) thousands FROM Account;
SELECT COUNT(*), MIN(balance), MAX(balance), SUM(balance), AVG(balance) FROM Account;
-- Who owns several accounts? Lina Saad, 2 accounts, SAR 27800
SELECT c.full_name, COUNT(*) num_accounts, SUM(a.balance) total
FROM Customer c JOIN Account a ON c.customer_id=a.customer_id
GROUP BY c.customer_id,c.full_name HAVING COUNT(*)>1;
-- Set operators: 1,2,3 / 6 rows / 2 / 1
SELECT customer_id FROM Account UNION SELECT customer_id FROM Loan;
SELECT customer_id FROM Account UNION ALL SELECT customer_id FROM Loan;
SELECT customer_id FROM Account INTERSECT SELECT customer_id FROM Loan;
SELECT customer_id FROM Account MINUS SELECT customer_id FROM Loan;
-- Outer join retains Maha even without an account
SELECT c.full_name,a.account_no FROM Customer c LEFT JOIN Account a ON a.customer_id=c.customer_id ORDER BY c.customer_id;
-- Self join: distinct pairs of accounts with the same owner
SELECT a.account_no,b.account_no FROM Account a JOIN Account b
ON a.customer_id=b.customer_id AND a.account_id<b.account_id;
SELECT c.full_name,l.loan_type FROM Customer c CROSS JOIN (SELECT DISTINCT loan_type FROM Loan) l;
-- Subqueries and views
SELECT account_no FROM Account WHERE balance>(SELECT AVG(balance) FROM Account);
SELECT full_name FROM Customer c WHERE NOT EXISTS (SELECT 1 FROM Account a WHERE a.customer_id=c.customer_id);
SELECT * FROM customer_summary ORDER BY total_balance DESC;
SELECT customer_id FROM Loan MINUS SELECT customer_id FROM Account;
