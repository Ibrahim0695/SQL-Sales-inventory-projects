create schema assignment;

set search_path = assignment;

-- CREATE Customers table in the assignment schema
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    phone_number VARCHAR(50),
    registration_date DATE,
    membership_status VARCHAR(10)
);

-- CREATE Products table in the assignment schema
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10, 2),
    supplier VARCHAR(100),
    stock_quantity INT
);

-- CREATE Sales table in the assignment schema
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity_sold INT,
    sale_date DATE,
    total_amount DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES assignment.customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES assignment.products(product_id)
);

-- CREATE Inventory table in the assignment schema
CREATE TABLE inventory (
    product_id INT PRIMARY KEY,
    stock_quantity INT,
    FOREIGN KEY (product_id) REFERENCES assignment.products(product_id)
);

--inserting values into customers table
INSERT INTO customers 
(customer_id, first_name, last_name, email, phone_number, registration_date, membership_status) 
VALUES
(1, 'Karen', 'Molina', 'gonzalezkimberly@glass.com', '(728)697-1206', '2020-08-27', 'Bronze'),
(2, 'Elizabeth', 'Archer', 'tramirez@gmail.com', '778.104.6553', '2023-08-28', 'Silver'),
(3, 'Roberta', 'Massey', 'davislori@gmail.com', '+1-365-606-7458x399', '2024-06-12', 'Bronze'),
(4, 'Jacob', 'Adams', 'andrew72@hotmail.com', '246-459-1425x462', '2023-02-10', 'Gold'),
(5, 'Cynthia', 'Lowery', 'suarezkiara@ramsey.com', '001-279-688-8177x4015', '2020-11-13', 'Silver'),
(6, 'Emily', 'King', 'igoodwin@howard.com', '(931)575-5422x5900', '2021-05-01', 'Silver'),
(7, 'Linda', 'Larsen', 'pware@yahoo.com', '289-050-2028x7673', '2021-08-20', 'Silver'),
(8, 'Angela', 'Hanson', 'zanderson@gmail.com', '+1-403-917-3585', '2023-03-17', 'Bronze'),
(9, 'Whitney', 'Wilson', 'norma70@yahoo.com', '001-594-317-6656', '2024-01-27', 'Bronze'),
(10, 'Angela', 'Atkins', 'burnsjorge@medina.org', '344.217.5788', '2025-02-05', 'Silver'),
(11, 'Gary', 'Lucero', 'ssnyder@hotmail.com', '001-842-595-7853', '2024-10-08', 'Silver'),
(12, 'Matthew', 'Romero', 'jennifer22@gmail.com', '556.328.91896', '2022-04-07', 'Bronze'),
(13, 'Ronald', 'Thompson', 'hramos@hayes.biz', '298-487-2483', '2023-07-31', 'Bronze'),
(14, 'Suzanne', 'Anderson', 'michaelcole@ruiz-ware.com', '+1-018-029-7257', '2023-11-02', 'Bronze'),
(15, 'Mary', 'Kelly', 'matthewmurphy@gmail.com', '(845)934-9x286', '2021-01-20', 'Bronze'),
(16, 'John', 'George', 'burnettlauren@gmail.com', '+1-708-200-4286', '2022-05-17', 'Bronze'),
(17, 'James', 'Rodriguez', 'brownbrian@blair-sanford.com', '8826047658', '2022-11-25', 'Gold'),
(18, 'Steven', 'Burnett', 'zblackburn@yahoo.com', '(055)912-6726x1246', '2020-01-28', 'Gold'),
(19, 'Jonathan', 'White', 'millsseth@choi-kelly.org', '755-979-1934x772', '2022-02-06', 'Bronze'),
(20, 'Christopher', 'Santiago', 'heidimaddox@hotmail.com', '118-589-6973x058', '2021-10-16', 'Silver'),
(21, 'John', 'Diaz', 'gsmith@hotmail.com', '369.915.4337', '2022-09-17', 'Gold'),
(22, 'Curtis', 'Rose', 'ryanmartinez@moore.com', '(921)461-2128', '2021-12-14', 'Bronze'),
(23, 'Charles', 'Hughes', 'jonesangela@frank-lynn.com', '(152)603-5387x8994', '2024-07-29', 'Silver'),
(24, 'Sarah', 'Cooke', 'whitedennis@tucker.org', '(641)830-6756x56741', '2024-12-15', 'Bronze'),
(25, 'Luis', 'Harrison', 'melvin70@gmail.com', '516.509.9493', '2021-08-19', 'Silver'),
(26, 'Annette', 'Greene', 'aaron68@hall.com', '(733)734-1847x1078', '2025-04-12', 'Bronze'),
(27, 'Melissa', 'Jacobson', 'becklarry@gmail.com', '562-245-7784x4729', '2023-04-28', 'Bronze'),
(28, 'Julie', 'Gardner', 'adamsrodney@hall.com', '+1-014-029-3206x188', '2024-03-31', 'Gold'),
(29, 'Margaret', 'Taylor', 'lfuller@hotmail.com', '(299)340-8900x297', '2021-09-06', 'Bronze'),
(30, 'Erika', 'Mckee', 'wsmith@gmail.com', '(160)040-7321', '2021-05-25', 'Silver'),
(31, 'Donna', 'Whitney', 'justinnicholson@gmail.com', '7086491657', '2022-08-07', 'Gold'),
(32, 'Kristina', 'Wade', 'ashley30@richards-young.com', '603-604-2831x303', '2024-03-16', 'Silver'),
(33, 'Joshua', 'Green', 'ihartman@yahoo.com', '988-232-8285x00933', '2024-05-14', 'Silver'),
(34, 'John', 'Leblanc', 'herickson@green.info', '229.016.2527x20209', '2022-12-24', 'Silver'),
(35, 'Nicholas', 'Campbell', 'ghernandez@hotmail.com', '(982)215-6626', '2022-06-06', 'Gold'),
(36, 'Christopher', 'Hicks', 'ryan48@gmail.com', '884.881.7758', '2021-04-03', 'Silver'),
(37, 'Craig', 'Miller', 'scampbell@johnson.net', '390-328-7286x021', '2024-04-30', 'Silver'),
(38, 'Jennifer', 'Bailey', 'dwright@hotmail.com', '001-992-011-9250', '2022-09-07', 'Silver'),
(39, 'Emma', 'Davis', 'lisalester@hotmail.com', '911.706.3025', '2021-06-04', 'Gold'),
(40, 'Michael', 'Wilson', 'lmerritt@wallace-wang.com', '462.021.3233', '2025-01-14', 'Bronze'),
(41, 'Sarah', 'Church', 'deniseramos@gmail.com', '(840)285-3653x61868', '2021-03-14', 'Silver'),
(42, 'Carolyn', 'Stevenson', 'george62@garrison.net', '040.179.1155', '2024-07-26', 'Silver'),
(43, 'Sarah', 'Cole', 'amandamartin@hotmail.com', '481-651-5206x4800', '2024-07-27', 'Silver'),
(44, 'Jeremiah', 'Lozano', 'bethany38@lopez.net', '846-327-7426', '2023-01-02', 'Bronze'),
(45, 'Leslie', 'Boyd', 'cartermorgan@scott-franco.com', '+1-583-786-3525', '2022-10-22', 'Silver'),
(46, 'Carrie', 'Anderson', 'stevenlivingston@yahoo.com', '+1-086-709-5530x6149', '2024-08-23', 'Gold'),
(47, 'Jared', 'Davis', 'mooretodd@cook.com', '001-069-544-8807x2397', '2022-08-29', 'Bronze'),
(48, 'James', 'Soto', 'patriciaburns@yahoo.com', '129.857.8193x421', '2023-01-27', 'Gold'),
(49, 'Cody', 'Kline', 'bradfordleslie@hotmail.com', '+1-710-706-3703x7998', '2022-06-28', 'Bronze'),
(50, 'Jennifer', 'Perkins', 'austinowens@hill.info', '762.009.1882', '2020-10-19', 'Silver');


select * from customers;

-- Inserting data into Products table
INSERT INTO products 
(product_id, product_name, category, price, supplier, stock_quantity) 
VALUES
(1, 'Laptop', 'Electronics', 999.99, 'Dell', 50),
(2, 'Smartphone', 'Electronics', 799.99, 'Samsung', 150),
(3, 'Washing Machine', 'Appliances', 499.99, 'LG', 30),
(4, 'Headphones', 'Accessories', 199.99, 'Sony', 100),
(5, 'Refrigerator', 'Appliances', 1200.00, 'Whirlpool', 40),
(6, 'Smart TV', 'Electronics', 1500.00, 'Samsung', 20),
(7, 'Microwave', 'Appliances', 180.00, 'Panasonic', 75),
(8, 'Blender', 'Appliances', 50.00, 'Ninja', 200),
(9, 'Gaming Console', 'Electronics', 350.00, 'Sony', 60),
(10, 'Wireless Mouse', 'Accessories', 25.00, 'Logitech', 300),
(11, 'Keyboard', 'Accessories', 49.99, 'Logitech', 250),
(12, 'Monitor', 'Electronics', 250.00, 'Acer', 120),
(13, 'External Hard Drive', 'Electronics', 80.00, 'Seagate', 90),
(14, 'Tablet', 'Electronics', 400.00, 'Apple', 70),
(15, 'Smartwatch', 'Electronics', 199.99, 'Apple', 120);

select * from products;

-- Inserting data Sales table
INSERT INTO sales 
(sale_id, customer_id, product_id, quantity_sold, sale_date, total_amount) 
VALUES
(1, 1, 1, 1, '2023-07-15', 999.99),
(2, 2, 2, 2, '2023-08-20', 1599.98),
(3, 3, 3, 1, '2023-09-10', 499.99),
(4, 4, 4, 3, '2023-07-25', 599.97),
(5, 5, 5, 1, '2023-06-18', 1200.00),
(6, 6, 6, 1, '2023-10-05', 1500.00),
(7, 7, 7, 1, '2023-08-01', 180.00),
(8, 8, 8, 2, '2023-09-02', 100.00),
(9, 9, 9, 1, '2023-10-10', 350.00),
(10, 10, 10, 3, '2023-11-12', 75.00),
(11, 11, 11, 2, '2023-12-01', 100.00),
(12, 12, 12, 1, '2023-12-07', 250.00),
(13, 13, 13, 1, '2024-01-15', 80.00),
(14, 14, 14, 1, '2024-02-05', 400.00),
(15, 15, 15, 1, '2024-01-05', 199.99);

-- Inserting data into assignment.Inventory table
INSERT INTO inventory 
(product_id, stock_quantity) 
VALUES
(1, 50),
(2, 150),
(3, 30),
(4, 100),
(5, 40),
(6, 20),
(7, 75),
(8, 200),
(9, 60),
(10, 300),
(11, 250),
(12, 120),
(13, 90),
(14, 70),
(15, 120);

-- Select all data from assignment.Customers table
SELECT * FROM customers;

-- Select all data from assignment.Products table
SELECT * FROM products;

-- Select all data from assignment.Sales table
SELECT * FROM sales;

-- Select all data from assignment.Inventory table
SELECT * FROM inventory;



--Q1 SELECTING * FROM CUSTOMERS TABLE
select * from customers;

--Q2 SUM OF ALL PRODUCTS
select SUM(stock_quantity)as total_products 
from products;

--Q3 PRODUCT NAME AND PRICE WHERE PRICE IS GREATER THAN 500
select product_name, price 
from products
where price>600;

--Q4 AVERAGE PRICE OF ALL PRODUCTS
select AVG(price) as average_price
from products;

--Q5 TOTAL SALES
select SUM(total_amount)as total_sales 
from sales;

--Q6 DISTINCT MEMBERSHIP STATUSES FROM THE `CUSTOMERS` TABLE.
select distinct membership_status
FROM Customers;

-- Q7 CONCATENATE FIRST AND LAST NAMES OF ALL CUSTOMERS AND SHOW THE RESULT AS `FULL_NAME`.
 select concat( first_name, ' ', last_name)as full_name 
 from customers;

--Q8  ALL PRODUCTS IN THE `PRODUCTS` TABLE WHERE THE CATEGORY IS 'ELECTRONICS'.
select * 
from products 
where category = 'Electronics';

--Q9 HIGHEST PRICE FROM THE `PRODUCTS` TABLE.
select MAX(price) as highest_price
from Products;

--Q10 COUNT THE NUMBER OF SALES FOR EACH PRODUCT FROM THE `SALES` TABLE.
select product_id, count(total_amount)as sales_count
from sales
group by product_id
order by product_id;

--Q11 TOTAL QUANTITY SOLD FOR EACH PRODUCT FROM THE `SALES` TABLE.
select product_id, SUM(quantity_sold) AS total_quantity_sold
from Sales
group by product_id 
order by product_id;

--Q12 LOWEST PRICE OF PRODUCTS IN THE `PRODUCTS` TABLE.
select MIN(price) as lowest_price
from Products;

--Q13 CUSTOMERS WHO HAVE PURCHASED PRODUCTS WITH A PRICE GREATER THAN 1000.
select distinct c.customer_id, c.first_name, c.last_name, p.price
from customers c
join sales s on c.customer_id = s.customer_id
join products p on s.product_id = p.product_id
where p.price > 1000;

--Q14 JOIN THE `SALES` AND `PRODUCTS` TABLES ON PRODUCT_ID, AND SHOW PRODUCT NAME AND TOTAL SALES AMOUNT PER PRODUCT
select product_name, total_amount as total_sales
from products p
join sales s on s.product_id = p.product_id;

--Q15 JOIN THE `CUSTOMERS` AND `SALES` TABLES AND FIND THE TOTAL AMOUNT SPENT BY EACH CUSTOMER.
select c.first_name, last_name, total_amount
from customers c
join sales s on s.customer_id = c.customer_id;

--Q16 JOIN THE `CUSTOMERS`, `SALES`, AND `PRODUCTS` TABLES, AND SHOW EACH CUSTOMER'S FIRST AND LAST NAME, PRODUCT NAME, AND QUANTITY SOLD.
select distinct c.customer_id, c.first_name, c.last_name, p.product_name,  quantity_sold
from customers c
join sales s on c.customer_id = s.customer_id
join products p on s.product_id = p.product_id
order by customer_id;
 
--Q17 PERFORM A SELF-JOIN ON THE `CUSTOMERS` TABLE AND FIND ALL PAIRS OF CUSTOMERS WHO HAVE THE SAME MEMBERSHIP STATUS
select  c.first_name, c.last_name, c.membership_status
from customers c, customers m
where c.customer_id= m.customer_id
order by membership_status;

--Q18 JOIN THE `SALES` AND `PRODUCTS` TABLES, AND CALCULATE THE TOTAL NUMBER OF SALES FOR EACH PRODUCT
select product_name, total_amount * quantity_sold as total_sales
from products p
join sales s on s.product_id = p.product_id;

--Q19  PRODUCTS IN THE `PRODUCTS` TABLE WHERE THE STOCK QUANTITY IS LESS THAN 10.
select product_name, stock_quantity
from products 
where stock_quantity < 10;

--Q20 JOIN THE `SALES` TABLE AND THE `PRODUCTS` TABLE, AND FIND PRODUCTS WITH TOTAL SALES QUANTITY GREATER THAN 5.
select product_name, quantity_sold as total_sales_quantity
from products p
join sales s on s.product_id = p.product_id
where quantity_sold > 5;

--Q21 CUSTOMERS WHO HAVE PURCHASED PRODUCTS THAT ARE EITHER IN THE 'ELECTRONICS' OR 'APPLIANCES' CATEGORY
select distinct c.customer_id, c.first_name, c.last_name, p.product_name,  p.category
from customers c
join sales s on c.customer_id = s.customer_id
join products p on s.product_id = p.product_id 
where p.category = 'Electronics' or p.category ='Appliances';

-- 22. WRITE A QUERY TO CALCULATE THE TOTAL SALES AMOUNT PER PRODUCT AND GROUP THE RESULT BY PRODUCT NAME.
select p.product_id, p.product_name, total_amount * quantity_sold as total_sales
from products p
join sales s on s.product_id = p.product_id;

-- 23. WRITE A QUERY TO JOIN THE `SALES` TABLE WITH THE `CUSTOMERS` TABLE AND SELECT CUSTOMERS WHO MADE A PURCHASE IN THE YEAR 2023
select c.customer_id, c.first_name, c.last_name, s.sale_date,
from customers c
join sales s on c.customer_id = s.customer_id
where s.sale_date between '2023-01-01' and '2023-12-31';

-- 24. WRITE A QUERY TO FIND THE CUSTOMERS WITH THE HIGHEST TOTAL SALES IN 2023.
select c.customer_id, c.first_name, c.last_name, s.sale_date,total_amount * quantity_sold as total_sales
from customers c
join sales s on c.customer_id = s.customer_id
where s.sale_date between '2023-01-01' and '2023-12-31'
order by total_sales desc limit 1;

-- 25. WRITE A QUERY TO JOIN THE `PRODUCTS` AND `SALES` TABLES AND SELECT THE MOST EXPENSIVE PRODUCT SOLD.
select p.product_id, p.product_name, total_amount as total_sales
from products p
join sales s on s.product_id = p.product_id
order by total_sales desc limit 1;

-- 26. WRITE A QUERY TO FIND THE TOTAL NUMBER OF CUSTOMERS WHO HAVE PURCHASED PRODUCTS WORTH MORE THAN 500.
select count( customer_id) as total_customers
from  sales s
join products p on s.product_id = p.product_id
where p.price > 500;

-- 27. WRITE A QUERY TO JOIN THE `PRODUCTS`, `SALES`, AND `CUSTOMERS` TABLES AND FIND THE TOTAL NUMBER OF SALES MADE BY CUSTOMERS WHO ARE IN THE 'GOLD' MEMBERSHIP TIER.
select membership_status, SUM(total_amount)  as total_number_sales
from customers c
join sales s on c.customer_id = s.customer_id
join products p on s.product_id = p.product_id
where membership_status = 'Gold'
group by membership_status;

-- 28. WRITE A QUERY TO JOIN THE `PRODUCTS` AND `INVENTORY` TABLES AND FIND ALL PRODUCTS THAT HAVE LOW STOCK (LESS THAN 10).
select p.product_name, i.stock_quantity
from products p
join inventory i on i.product_id= p.product_id
where i.stock_quantity < 10;

-- 29. WRITE A QUERY TO FIND CUSTOMERS WHO HAVE PURCHASED MORE THAN 5 PRODUCTS AND SHOW THE TOTAL QUANTITY OF PRODUCTS THEY HAVE BOUGHT.
select distinct c.customer_id, c.first_name, c.last_name, quantity_sold
from customers c
join sales s on c.customer_id = s.customer_id
 join products p on s.product_id = p.product_id
where quantity_sold > 5;

-- 30. WRITE A QUERY TO FIND THE AVERAGE QUANTITY SOLD PER PRODUCT.
select product_name, AVG(quantity_sold)
from products p
join sales s on s.product_id= p.product_id
group by product_name;

-- 31. Write a query to find the number of sales made in the month of December 2023.
select sale_id, total_amount as total_number_sales
from sales 
where sale_date between '2023-12-01' and '2023-12-31';

-- 32. Write a query to find the total amount spent by each customer in 2023 and list the customers in descending order.
select distinct c.customer_id, c.first_name, c.last_name, total_amount
from customers c
join sales s on c.customer_id = s.customer_id
where s.sale_date between '2023-01-01' and '2023-12-31'
order by total_amount desc;

-- 33. Write a query to find all products that have been sold but have less than 5 units left in stock.
select p.product_id, p.product_name, i.stock_quantity
from products p
join sales s ON p.product_id = s.product_id
join inventory i on i.product_id = p.product_id
where i.stock_quantity < 5;

-- 34. Write a query to find the total sales for each product and order the result by the highest sales.
select  p.product_id, p.product_name, total_amount * quantity_sold as total_sales
from products p
join sales s ON s.product_id = p.product_id
group by p.product_id, p.product_name, total_sales
order by total_sales desc;

-- 35. Write a query to find all customers who bought products within 7 days of their registration date.
select distinct c.customer_id, c.first_name, c.last_name, c.registration_date, s.sale_date
from customers c
join sales s on c.customer_id = s.customer_id
WHERE s.sale_date BETWEEN c.registration_date AND c.registration_date + INTERVAL '7 days';

-- 36. Write a query to join the `Sales` table with the `Products` table and filter the results by products priced between 100 and 500.
select  p.product_id, p.product_name, total_amount
from products p
join sales s ON s.product_id = p.product_id
where total_amount between '101' and '500';

-- 37. Write a query to find the most frequent customer who made purchases from the `Sales` table.
SELECT c.customer_id, c.first_name,c.last_name, COUNT(s.sale_id) AS total_purchases
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id,c.first_name,c.last_name 
ORDER BY total_purchases DESC;

-- 38. Write a query to find the total quantity of products sold per customer.
select c.customer_id, c.first_name,c.last_name, quantity_sold
from customers c
join sales s ON c.customer_id = s.customer_id
order by quantity_sold desc;

-- 39. Write a query to find the products with the highest stock and lowest stock, and display them together in a single result set.
-- Products with highest stock
SELECT p.product_id, p.product_name, i.stock_quantity
FROM products p
join inventory i on i.product_id = p.product_id 
ORDER BY i.stock_quantity asc
LIMIT 1

UNION 

select p.product_id, p.product_name, i.stock_quantity
from products p
join inventory i on i.product_id = p.product_id 
order by stock_quantity ASC
limit 1;

-- 40. Write a query to find products whose names contain the word 'Phone' and their total sales.
select p.product_id, p.product_name, quantity_sold AS total_sales
from products p
right join sales s ON p.product_id = s.product_id
where p.product_name LIKE '%phone%'
group by p.product_id, p.product_name, quantity_sold;

-- 41. Write a query to perform an `INNER JOIN` between `Customers` and `Sales`, then display the total sales amount and the product names for customers in the 'Gold' membership status.
select c.customer_id, c.first_name,c.last_name,p.product_name, total_amount
from customers c
inner join sales s on c.customer_id = s.customer_id
inner join products p on p.product_id= s.product_id 
where membership_status = 'Gold';

-- 42. Write a query to find the total sales of products by category.
select category, SUM(total_amount) as total_sales
from products p
join sales s on s.product_id = p.product_id
group by category;

-- 43. Write a query to join the `Products` table with the `Sales` table, and calculate the total sales for each product, grouped by month and year.
select p.product_id, p.product_name, quantity_sold* total_amount AS total_sales,EXTRACT(month from sale_date)as MONTH, EXTRACT(year from sale_date)as YEAR
from products p
join sales s ON p.product_id = s.product_id
group by p.product_id, p.product_name,total_sales, EXTRACT(month from sale_date), EXTRACT(year from sale_date);

-- 44. Write a query to join the `Sales` and `Inventory` tables and find products that have been sold but still have stock remaining.
SELECT p.product_id, p.product_name, i.stock_quantity
FROM products p
join inventory i on i.product_id = p.product_id 
where i.stock_quantity > 1;

-- 45. Write a query to find the top 5 customers who have made the highest purchases.
select c.customer_id, c.first_name,c.last_name, total_amount
from customers c
inner join sales s on c.customer_id = s.customer_id
inner join products p on p.product_id= s.product_id
order by total_amount desc limit 5 ;

-- 46. Write a query to calculate the total number of unique products sold in 2023.
select COUNT(DISTINCT product_id) as unique_products_sold_2023
from  sales
where EXTRACT(YEAR FROM sale_date) = 2023;

-- 47. Write a query to find the products that have not been sold in the last 6 months.
select p.product_id, p.product_name
from products p
where p.product_id NOT IN (
    select product_id 
    from sales 
    where sale_date = CURRENT_DATE - INTERVAL '6 months'
);

--48. Write a query to select the products with a price range between $200 and $800, and find the total quantity sold for each.
select p.product_id, p.product_name, p.price, s.quantity_sold
from products p
join sales s on s.product_id = p.product_id
where price between '200'and '800'
group by p.product_id, p.product_name, p.price, s.quantity_sold ;

-- 49. Write a query to find the customers who spent the most money in the year 2023.
select distinct c.customer_id, c.first_name, c.last_name, total_amount
from customers c
join sales s on c.customer_id = s.customer_id
where s.sale_date between '2023-01-01' and '2023-12-31'
order by total_amount desc limit 1;

-- 50. Write a query to select the products that have been sold more than 100 times and have a price greater than 200.
select p.product_id, p.product_name, p.price, quantity_sold as total_quantity_sold
from products p
join sales s on p.product_id = s.product_id
where p.price > 200
group by  p.product_id, p.product_name, p.price,total_quantity_sold
having quantity_sold > 100;

-- 51. Which customers have spent more than the average spending of all customers?
SELECT c.customer_id, c.first_name, c.last_name, SUM(p.price * s.quantity_sold) as total_spent
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
JOIN products p ON s.product_id = p.product_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING SUM(p.price * s.quantity_sold) > (
    SELECT AVG(total_spent)
    FROM (
        SELECT SUM(p.price * s.quantity_sold) as total_spent
        FROM sales s
        JOIN products p ON s.product_id = p.product_id
        GROUP BY s.customer_id
    ) AS customer_spending
);

-- 52. Which products are priced higher than the average price of all products?
SELECT product_id, product_name, price
FROM products
WHERE price > (
    SELECT ROUND(AVG(price), 2)
    FROM Products
);

-- 53. Which customers have never made a purchase?
SELECT c.customer_id, c.first_name, c. last_name
FROM customers c
WHERE c.customer_id NOT IN (
    SELECT customer_id
    FROM sales
);

-- 54. Which products have never been sold?
SELECT p.product_id, p.product_name, p.price
FROM products p
WHERE p.product_id NOT IN (
    SELECT product_id
    FROM Sales
);

-- 55. Which customer made the single most expensive purchase (total amount)?
SELECT c.customer_id, c.first_name, c.last_name,
       total_amount
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
JOIN products p ON s.product_id = p.product_id
WHERE total_amount = (
    SELECT MAX(total_amount)
    FROM sales
    JOIN products p ON sales.product_id = p.product_id
);

-- 56. Which products have total sales greater than the average total sales across all products?
SELECT p.product_id, p.product_name, 
       SUM(total_amount* quantity_sold) AS total_sales
FROM products p
JOIN sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(total_amount* quantity_sold) > (
    SELECT AVG(product_total_sales)
    FROM (
        SELECT SUM(total_amount* quantity_sold) AS product_total_sales
        FROM sales s2
        JOIN products p2 ON s2.product_id = p2.product_id
        GROUP BY s2.product_id
    ) AS all_products_sales
);

-- 57. Which customers registered earlier than the average registration date?
-- Average of a date column can be calculated using; SELECT TO_TIMESTAMP(AVG(EXTRACT(EPOCH FROM registration_date)))::DATE FROM assignment.customers

SELECT c.customer_id, c.first_name, c.last_name, c.registration_date
FROM customers c
WHERE c.registration_date < (
    SELECT TO_TIMESTAMP(AVG(EXTRACT(EPOCH FROM registration_date)))::DATE
    FROM Customers
);

-- 58. Which products have a price higher than the average price within their own category?
SELECT p.product_id, p.product_name, p.category, p.price
FROM products p
WHERE p.price > (
    SELECT AVG(p2.price)
    FROM Products p2
    WHERE p2.category = p.category
);

-- 59. Which customers have spent more than the customer with ID = 10?
SELECT c.customer_id,  c.first_name, c.last_name, SUM(total_amount* quantity_sold) as total_spent
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
JOIN products p ON s.product_id = p.product_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING SUM(total_amount* quantity_sold) > (
    SELECT SUM(total_amount* quantity_sold)
    FROM sales s
    JOIN products p ON s.product_id = p.product_id
    WHERE s.customer_id = 10
);

-- 60. Which products have total quantity sold greater than the overall average quantity sold?
SELECT p.product_id, p.product_name, 
       SUM(quantity_sold) AS total_quantity_sold
FROM products p
JOIN sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(quantity_sold) > (
    SELECT AVG(total_quantity)
    FROM (
        SELECT product_id, SUM(quantity_sold) AS total_quantity
        FROM Sales
        GROUP BY product_id
    ) AS product_quantities
);

-- 71. Rank customers based on the total amount they have spent.
SELECT c.customer_id,  c.first_name, c.last_name, s.total_amount, row_number() over ( order by total_amount) as
spending_rank
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
JOIN products p ON s.product_id = p.product_id
GROUP BY c.customer_id, c.first_name, c.last_name, s.total_amount
order by spending_rank;

--72. Rank products based on total quantity sold

SELECT p.product_id, p.product_name, 
       SUM(s.quantity_sold) AS total_qty_sold,
       RANK() OVER (ORDER BY SUM(s.quantity_sold) DESC) AS rank
FROM products p
JOIN sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name;

--73. Identify the 3rd highest spending customer

SELECT customer_id, customer_name, total_spent
FROM (
    SELECT c.customer_id, c.first_name, c.last_name
           SUM(s.quantity_sold * p.price) AS total_spent,
           DENSE_RANK() OVER (ORDER BY SUM(s.quantity_sold * p.price) DESC) AS rank
    FROM customers c
    JOIN sales s ON c.customer_id = s.customer_id
    JOIN products p ON s.product_id = p.product_id
    GROUP BY c.customer_id, c.first_name, c.last_name
) ranked
WHERE rank = 3;


