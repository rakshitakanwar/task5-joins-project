-- Step 1: Tables banayein
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Orders;

CREATE TABLE Customers (
    customer_id INTEGER PRIMARY KEY,
    name TEXT,
    city TEXT
);

CREATE TABLE Orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    amount INTEGER
);

-- Step 2: Sample Data insert karein
INSERT INTO Customers (customer_id, name, city) VALUES
(1, 'Alice', 'New York'),
(2, 'Bob', 'Chicago'),
(3, 'Charlie', 'San Diego');

INSERT INTO Orders (order_id, customer_id, amount) VALUES
(101, 1, 250),
(102, 2, 450),
(103, 4, 300);

-- Step 3: INNER JOIN
-- Dono tables mein jahan match ho
SELECT 'INNER JOIN' AS join_type, Customers.name, Orders.amount
FROM Customers
INNER JOIN Orders ON Customers.customer_id = Orders.customer_id;

-- Step 4: LEFT JOIN
-- Sab Customers dikhayega, Order ho ya na ho
SELECT 'LEFT JOIN' AS join_type, Customers.name, Orders.amount
FROM Customers
LEFT JOIN Orders ON Customers.customer_id = Orders.customer_id;

-- Step 5: RIGHT JOIN (SQLite mein direct support nahi hai)
-- Workaround: Reverse LEFT JOIN
SELECT 'RIGHT JOIN' AS join_type, Customers.name, Orders.amount
FROM Orders
LEFT JOIN Customers ON Customers.customer_id = Orders.customer_id;

-- Step 6: FULL OUTER JOIN (SQLite mein direct support nahi hai)
-- Workaround: LEFT JOIN + RIGHT JOIN with UNION
SELECT 'FULL JOIN' AS join_type, Customers.name, Orders.amount
FROM Customers
LEFT JOIN Orders ON Customers.customer_id = Orders.customer_id

UNION

SELECT 'FULL JOIN' AS join_type, Customers.name, Orders.amount
FROM Orders
LEFT JOIN Customers ON Customers.customer_id = Orders.customer_id;
