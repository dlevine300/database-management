--Query1 - Display a list of all Customers

Select * From customer;

--Query2 - How Many Customers are there?

Select Count(customers) as total Customers
From customers;

--QUERY3 - How many customers are there from the different countries?

Select country, count(*) as Customers
From customer
Group By country;

--Query4 - How many children do customers from the different countries have?

select country, sum(total_children) as Customers
As Customers
from customers
group by country;

--Query5 - How many customers and children are there from the different countries?

Select country,
      Count(*) as Customers
      sum(total_kids) as kids
from customers
group by country;

--Query6 - How many children do singles have at home?

Select sum(total_kids) as kids
from customer
where marital_status = 'S'; --S = single M = married


--Query 7: How many children do singles males have?

SELECT SUM(total_kids) AS kids
FROM customer
WHERE marital_status = 'S' AND gender = 'M';

--Query 8: How many total children do singles males have more than 2 children?

SELECT SUM(total_kids) AS kids
FROM customer
WHERE marital_status = 'S' AND gender = 'M' AND total_kids > 2;

--Query 9: How many singles males have more than 2 children?

SELECT COUNT(*) AS customers
FROM customer
WHERE marital_status = 'S' AND gender = 'M' AND total_kids > 2;

--Query 10: How many singles males have more than 2 children from the different countries?

SELECT country, COUNT(*) AS customers
FROM customer
WHERE marital_status = 'S' AND gender = 'M' AND total_kids > 2
GROUP BY country;

--Query 11: How many members do we have in the different membership categories?

SELECT member_card, COUNT(*) AS customers
FROM customer
GROUP BY member_card;

--Query 12: How many renters and homeowners are there for the different membership categories?

SELECT member_card, houseowner, COUNT(*) AS customers
FROM customer
GROUP BY member_card, houseowner;

--QUERY 13: What is the average salary paid to an employee based on their education level?

SELECT education_level, AVG(salary) AS avg_salary
FROM employee
GROUP BY education_level;

--QUERY 14: Which department pays the most salary?

SELECT department_id, SUM(salary) AS total_salary
FROM employee
GROUP BY department_id
ORDER BY total_salary DESC
LIMIT 1;

--Query 15: What if we want to display the department name too?

SELECT d.department_description, SUM(e.salary) AS total_salary
FROM employee e
JOIN department d ON e.department_id = d.department_id
GROUP BY d.department_description
ORDER BY total_salary DESC;

--QUERY 16: Who is the Highest paid employee? Display the employee name, salary, department, position title, education level.

SELECT e.full_name, e.salary, d.department_description, e.position_title, e.education_level
FROM employee e
JOIN department d ON e.department_id = d.department_id
ORDER BY e.salary DESC
LIMIT 1;

--QUERY 17: Is there any employee earning more than the max salary scale set for a position? Display the employee name, depart, position, salary, and the max scale for that position.

SELECT e.full_name, d.department_description, p.position_title, e.salary, p.max_scale
FROM employee e
JOIN department d ON e.department_id = d.department_id
JOIN position p ON e.position_id = p.position_id
WHERE e.salary > p.max_scale;

--Query 18: What products were popular in 1997? Display the product id and the number of units sold.

SELECT product_id, SUM(unit_sales) AS total_units_sold
FROM sales_fact_1997
GROUP BY product_id
ORDER BY total_units_sold DESC;

--Query 18A: Enhance Query 18. Display the name of the product too.

SELECT p.product_name, s.product_id, SUM(s.unit_sales) AS total_units_sold
FROM sales_fact_1997 s
JOIN product p ON s.product_id = p.product_id
GROUP BY p.product_name, s.product_id
ORDER BY total_units_sold DESC;

--Query 19: What products were popular in 1997? Display the Customer name, customer state, product id, product name, the number of units sold and the amount it sold for and the cost to the store.

SELECT c.fname, c.lname, c.state_province, s.product_id, p.product_name, s.unit_sales, s.store_sales, s.store_cost
FROM sales_fact_1997 s
JOIN customer c ON s.customer_id = c.customer_id
JOIN product p ON s.product_id = p.product_id;

--Query 20: How much revenue did a store earn from a product in 1997? Display the product name and the revenue.

SELECT p.product_name, SUM(s.store_sales) AS revenue
FROM sales_fact_1997 s
JOIN product p ON s.product_id = p.product_id
GROUP BY p.product_name;

--Query 21: Count the number of units sold by the business day of the week within a specific quarter in 1997. Eg. 2nd Quarter. Display the Quarter, Year, Businessday and the total units sold.

SELECT t.quarter, t.the_year, t.day_of_week, SUM(s.unit_sales) AS total_units_sold
FROM sales_fact_1997 s
JOIN time_by_day t ON s.time_id = t.time_id
WHERE t.quarter = 'Q2'
GROUP BY t.quarter, t.the_year, t.day_of_week;

--Query 22: Count the number of units sold by the business day of the week within a specific quarter in 1997 vs 1998.

SELECT t.quarter, t.the_year, t.day_of_week, SUM(s.unit_sales) AS total_units_sold
FROM (SELECT * FROM sales_fact_1997 UNION ALL SELECT * FROM sales_fact_1998) s
JOIN time_by_day t ON s.time_id = t.time_id
WHERE t.quarter = 'Q2'
GROUP BY t.quarter, t.the_year, t.day_of_week;

--Query 23: Which 1997 promotion campaign was successful in terms of quantity, revenue, and profit in the different regions.

SELECT r.region_name, p.promotion_name, SUM(s.unit_sales) AS total_units, SUM(s.store_sales) AS revenue, SUM(s.store_sales - s.store_cost) AS profit
FROM sales_fact_1997 s
JOIN promotion p ON s.promotion_id = p.promotion_id
JOIN store st ON s.store_id = st.store_id
JOIN region r ON st.region_id = r.region_id
GROUP BY r.region_name, p.promotion_name;

--Query 24: Which promotion should we run again besides No Promotion

SELECT p.promotion_name, SUM(s.store_sales - s.store_cost) AS profit
FROM sales_fact_1997 s
JOIN promotion p ON s.promotion_id = p.promotion_id
WHERE p.promotion_name <> 'No Promotion'
GROUP BY p.promotion_name
ORDER BY profit DESC
LIMIT 1;

--Query 25: Compare the cost of the promotion with the profit. Exclude No Promotion

SELECT p.promotion_name, p.cost, SUM(s.store_sales - s.store_cost) AS profit
FROM sales_fact_1997 s
JOIN promotion p ON s.promotion_id = p.promotion_id
WHERE p.promotion_name <> 'No Promotion'
GROUP BY p.promotion_name, p.cost;

--Query 26: Which Promotion costs less than the profit

SELECT p.promotion_name
FROM sales_fact_1997 s
JOIN promotion p ON s.promotion_id = p.promotion_id
WHERE p.promotion_name <> 'No Promotion'
GROUP BY p.promotion_name, p.cost
HAVING SUM(s.store_sales - s.store_cost) > p.cost;

--Query 27: Which products had NO revenue in 1997

SELECT product_name
FROM product
WHERE product_id NOT IN (SELECT DISTINCT product_id FROM sales_fact_1997);
