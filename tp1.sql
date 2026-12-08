-- Question 1
SELECT salesman_id, name, city, commission
FROM salesman
WHERE city = 'Paris' OR city = 'Rome';

-- Question 2
SELECT ord_no, purch_amt, ord_date, customer_id, salesman_id
FROM orders
WHERE purch_amt BETWEEN 500 AND 4000
  AND purch_amt NOT IN (948.50, 1983.43);

-- Question 3
SELECT c.cust_name, c.city, s.name, s.city, s.commission
FROM customer c
JOIN salesman s ON c.salesman_id = s.salesman_id
WHERE c.city <> s.city
  AND s.commission > 0.12;

-- Question 4
SELECT o.ord_no, o.ord_date, o.purch_amt, c.cust_name, c.grade, s.name, s.commission
FROM orders o
JOIN customer c ON o.customer_id = c.customer_id
JOIN salesman s ON o.salesman_id = s.salesman_id;

-- Question 5
SELECT *
FROM orders
NATURAL JOIN customer
NATURAL JOIN salesman;

-- Question 6
SELECT c.cust_name, c.city, o.ord_no, o.ord_date, o.purch_amt
FROM customer c
LEFT JOIN orders o ON c.customer_id = o.customer_id
ORDER BY o.ord_date;