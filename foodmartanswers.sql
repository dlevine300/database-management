-- Query1 - Display a list of all Customers
-- ANS1:
SELECT * FROM customer;

-- Query2 - How Many Customers are there?
-- ANS2:
SELECT COUNT(*) AS total_customers FROM customer;
-- OR
SELECT COUNT(customer_id) AS total_customers FROM customer;

-- QUERY3 - How many customers are there from the different countries?
-- ANS3:
SELECT Country, COUNT(customer_id) AS total_customers FROM customer GROUP BY Country;

-- Query4 - How many children do customers from the different countries have?
-- ANS4:
SELECT Country, SUM(total_children) AS total_kids FROM customer GROUP BY Country;

-- Query5 - How many customers and children are there from the different countries?
-- ANS5:
SELECT Country, COUNT(customer_id) AS total_customers, SUM(total_children) AS total_kids FROM customer GROUP BY Country;

-- Query6 - How many children do singles have at home?
-- ANS6:
SELECT SUM(num_children_at_home) AS tot_children FROM customer WHERE marital_status='S';
-- CHECK>>
SELECT marital_status, SUM(num_children_at_home) AS tot_children FROM customer GROUP BY marital_status;

-- Query7 - How many children do singles males have?
-- ANS7:
SELECT SUM(total_children) AS tot_children FROM customer WHERE marital_status='S' AND gender='M';

-- Query8- How many total children do singles males have more than 2 children?
-- ANS8:
SELECT SUM(total_children) AS tot_children FROM customer WHERE marital_status='S' AND gender='M' AND total_children > 2;

-- Query9- How many singles males have more than 2 children?
-- ANS8:
SELECT COUNT(customer_id) AS tot_single_males FROM customer WHERE marital_status='S' AND gender='M' AND total_children > 2;

-- Query10- How many singles males have more than 2 children from the different countries?
-- ANS10:
SELECT Country, COUNT(customer_id) AS tot_single_males FROM customer WHERE marital_status='S' AND gender='M' AND total_children > 2 GROUP BY Country;

-- Query11 - How many members do we have in the different membership categories.
-- ANS11:
SELECT COUNT(customer_id) AS total_member, member_card FROM customer GROUP BY member_card;

-- Query12 - How many renters and homeowners are there for the different membership categories'.
-- ANS12:
SELECT COUNT(customer_id) AS total_member, member_card, houseowner FROM customer GROUP BY member_card, houseowner;

-- QUERY13 - What is the average salary paid to an employee based on their education level?
-- ANS13:
SELECT education_level, AVG(salary) as average_salary FROM employee GROUP BY education_level;

-- QUERY14 - Which department pays the most salary?
-- ANS14:
SELECT TOP 1 department_id, MAX(salary) AS max_salary FROM employee GROUP BY department_id ORDER BY MAX(salary) DESC;
-- OR
SELECT department_id, MAX(salary) AS max_salary FROM employee GROUP BY department_id ORDER BY MAX(salary) DESC;

-- Query15 - What if we want to display the department name too?
-- ANS15>>
SELECT TOP 1 employee.department_id, department_description, MAX(salary) AS max_salary
FROM employee INNER JOIN department ON department.department_id = employee.department_id
GROUP BY employee.department_id, department_description
ORDER BY MAX(salary) DESC;
-- OR
SELECT TOP 1 employee.department_id, department_description, MAX(salary) AS max_salary
FROM employee, department
WHERE department.department_id = employee.department_id
GROUP BY employee.department_id, department_description
ORDER BY MAX(salary) DESC;
-- OR
SELECT TOP 1 E.department_id, department_description, MAX(salary) AS max_salary
FROM employee AS E INNER JOIN department AS D ON D.department_id = E.department_id
GROUP BY E.department_id, department_description
ORDER BY MAX(salary) DESC;

-- QUERY16 - Who is the Highest paid employee? Display the employee name, salary, department, position title, education level.
-- ANS16>>
SELECT TOP 1 full_name, salary, E.department_id, department_description, position_id, position_title, education_level
FROM employee AS E INNER JOIN department AS D ON D.department_id = E.department_id
ORDER BY salary DESC;

-- QUERY17 - Is there any employee earning more than the max salary scale set for a position? Display the employee name, depart, position, salary, and the max scale for that position.
-- ANS17>>
SELECT full_name, salary, E.department_id, department_description, P.position_id, P.position_title, max_scale
FROM (employee AS E INNER JOIN department AS D ON D.department_id = E.department_id) INNER JOIN Position AS P ON P.position_id=E.position_id
WHERE salary > max_scale
ORDER BY salary DESC;
-- OR
SELECT full_name, salary, E.department_id, department_description, P.position_id, P.position_title, max_scale
FROM employee AS E, department AS D, Position AS P
WHERE salary > max_scale AND D.department_id = E.department_id AND P.position_id=E.position_id
ORDER BY salary DESC;

-- Query18 - What products were popular in 1997? Display the product id and the number of units sold.
-- ANS18>>
SELECT product_id, SUM(unit_sales) AS units_sold
FROM sales_fact_1997
GROUP BY product_id
ORDER BY SUM(unit_sales) DESC;
-- OR
SELECT product_id, SUM(unit_sales) AS units_sold
FROM sales_fact_1997
GROUP BY product_id
ORDER BY 2 DESC;
-- Display the top 10%
SELECT TOP 10 PERCENT product_id, SUM(unit_sales) AS units_sold
FROM sales_fact_1997
GROUP BY product_id
ORDER BY SUM(unit_sales) DESC;

-- Query18A - Enhance Query 18. Display the name of the product too.
-- ANS18>>
SELECT P.product_id, product_name, SUM(unit_sales) AS units_sold
FROM sales_fact_1997 AS S INNER JOIN product AS P ON P.product_id=S.product_id
GROUP BY P.product_id, product_name
ORDER BY SUM(unit_sales) DESC;

-- Query19 - What products were popular in 1997? Display the Customer name, customer state, product id, product name, the number of units sold and the amount it sold for and the cost to the store.
-- ANS19>>
SELECT fname, lname, state_province, P.product_id, product_name, SUM(unit_sales) AS units_sold, SUM(store_cost) AS cost, SUM(store_sales) AS Amount
FROM (sales_fact_1997 AS S INNER JOIN product AS P ON P.product_id=S.product_id) INNER JOIN customer AS C ON C.customer_id=S.customer_id
GROUP BY fname, lname, state_province, P.product_id, product_name
ORDER BY SUM(unit_sales) DESC;
-- OR
SELECT fname, lname, state_province, P.product_id, product_name, SUM(unit_sales) AS units_sold, SUM(store_cost) AS cost, SUM(store_sales) AS Amount
FROM (sales_fact_1997 AS S INNER JOIN product AS P ON P.product_id=S.product_id) INNER JOIN customer AS C ON C.customer_id=S.customer_id
GROUP BY fname, lname, state_province, P.product_id, product_name
ORDER BY SUM(unit_sales) DESC, SUM(store_sales) DESC;
-- OR
SELECT fname, lname, state_province, P.product_id, product_name, SUM(unit_sales) AS units_sold, SUM(store_cost) AS cost, SUM(store_sales) AS Amount
FROM (sales_fact_1997 AS S INNER JOIN product AS P ON P.product_id=S.product_id) INNER JOIN customer AS C ON C.customer_id=S.customer_id
GROUP BY fname, lname, state_province, P.product_id, product_name
ORDER BY 6 DESC, 8 DESC;

-- Query20 - How much revenue did a store earn from a product in 1997? Display the product name and the revenue.
-- ANS20>>
SELECT product_name, SUM(unit_sales*store_sales)- SUM(store_cost*unit_sales) AS revenue
FROM sales_fact_1997 AS S INNER JOIN product AS P ON P.product_id=S.product_id
GROUP BY product_name
ORDER BY 2 DESC;
-- OR
SELECT product_name, SUM(unit_sales*store_sales)- SUM(store_cost*unit_sales) AS revenue, SUM(unit_sales*store_sales) AS Sales, SUM(store_cost*unit_sales) AS cost
FROM sales_fact_1997 AS S INNER JOIN product AS P ON P.product_id=S.product_id
GROUP BY product_name
ORDER BY 2 DESC;

-- Query21- Count the number of units sold by the business day of the week within a specific quarter in 1997. Eg. 2nd Quarter. Display the Quarter, Year, Businessday and the total units sold.
-- ANS21>>
-- SHOWS ALL QUARTERS
SELECT quarter, the_year, the_day, SUM(unit_sales) AS units_sold
FROM sales_fact_1997 AS S INNER JOIN time_by_day AS T ON T.time_id=S.time_id
WHERE the_day NOT IN ('Saturday', 'Sunday')
GROUP BY quarter, the_year, the_day
ORDER BY the_year, SUM(unit_sales) DESC;
-- SPECIFIC QURTER like Q2
SELECT quarter, the_year, the_day, SUM(unit_sales) AS units_sold
FROM sales_fact_1997 AS S INNER JOIN time_by_day AS T ON T.time_id=S.time_id
WHERE the_day NOT IN ('Saturday', 'Sunday') AND quarter='Q2'
GROUP BY quarter, the_year, the_day
ORDER BY the_year, SUM(unit_sales) DESC;
-- OR
-- Total Units sold for the Business day
SELECT datepart('w', the_date) AS BusinessDay, YEAR(the_date) AS F_Year, SUM(unit_sales) AS units_sold
FROM sales_fact_1997 AS S INNER JOIN time_by_day AS T ON T.time_id=S

--Query22 - Count the number of units sold by the business day of the week within a specific quarter in 1997. Eg. 2nd Quarter. Display the Quarter, Year, Businessday and the total units sold. Compare it to 1998
ANS22>>
SELECT datepart('w', the_date) AS BusinessDay, YEAR(the_date) AS F_Year,
datepart('q', the_date) AS Quarter, SUM(unit_sales) AS units_sold
FROM sales_fact_1997 AS S INNER JOIN time_by_day AS T ON
T.time_id=S.time_id
WHERE YEAR(the_date) =1997 AND datepart('w', the_date) IN (2,3,4,5,6) AND
datepart('q', the_date) = 2
GROUP BY datepart('w', the_date), YEAR(the_date), datepart('q', the_date);
UNION
SELECT datepart('w', the_date) AS BusinessDay, YEAR(the_date) AS F_Year,
datepart('q', the_date) AS Quarter, SUM(unit_sales) AS units_sold
FROM sales_fact_1998 AS S INNER JOIN time_by_day AS T ON
T.time_id=S.time_id
WHERE YEAR(the_date) =1998 AND datepart('w', the_date) IN (2,3,4,5,6) AND
datepart('q', the_date) = 2
GROUP BY datepart('w', the_date), YEAR(the_date), datepart('q', the_date);
OR
SELECT datepart('w', the_date) AS BusinessDay, YEAR(the_date)& '|| Q2' AS
YearQtr, SUM(unit_sales) AS units_sold
FROM sales_fact_1997 AS S INNER JOIN time_by_day AS T ON
T.time_id=S.time_id
WHERE YEAR(the_date) =1997 AND datepart('w', the_date) IN (2,3,4,5,6) AND
datepart('q', the_date) = 2
GROUP BY datepart('w', the_date), YEAR(the_date), datepart('q', the_date);
UNION
SELECT datepart('w', the_date) AS BusinessDay, YEAR(the_date)& '|| Q2'
AS YearQtr, SUM(unit_sales) AS units_sold
FROM sales_fact_1998 AS S INNER JOIN time_by_day AS T ON
T.time_id=S.time_id
WHERE YEAR(the_date) =1998 AND datepart('w', the_date) IN (2,3,4,5,6) AND
datepart('q', the_date) = 2
GROUP BY datepart('w', the_date), YEAR(the_date), datepart('q', the_date);
Query23 - Which 1997 promotion campaign was successful in terms of
quantity, revenue, and profit in the different regions.
SELECT S.promotion_id, promotion_name, cost, SUM(unit_sales) AS quantity,
SUM(store_sales) AS revenue,
--Query24 - Which promotion should we run again besides No Promotion
--Query25 - Compare the cost of the promotion with the profit. Exclude No Promotion
--Query26 - Which Promotion costs less than the profit
--Query27 - Which products had NO revenue in 1997
