CREATE DATABASE FoodDelivery;
USE FoodDelivery;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    phone VARCHAR(15)
);

SHOW TABLES;

CREATE TABLE Restaurants (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(50),
    city VARCHAR(50),
    rating DECIMAL(2,1)
);

SHOW TABLES;

CREATE TABLE Delivery_Partners (
    partner_id INT PRIMARY KEY,
    partner_name VARCHAR(50),
    vehicle_type VARCHAR(20),
    rating DECIMAL(2,1)
);

SHOW TABLES;

CREATE TABLE Menu_Items (
    item_id INT PRIMARY KEY,
    restaurant_id INT,
    item_name VARCHAR(50),
    price DECIMAL(10,2),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id)
);

DESCRIBE Menu_Items;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    partner_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    order_status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id),
    FOREIGN KEY (partner_id) REFERENCES Delivery_Partners(partner_id)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_method VARCHAR(20),
    payment_status VARCHAR(20),
    amount DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

SHOW TABLES;

INSERT INTO Customers VALUES
(1,'Aravind','Madurai','9876543210'),
(2,'Karthik','Chennai','9876543211'),
(3,'Vijay','Coimbatore','9876543212'),
(4,'Ajay','Madurai','9876543213'),
(5,'Suresh','Trichy','9876543214'),
(6,'Praveen','Salem','9876543215'),
(7,'Rahul','Chennai','9876543216'),
(8,'Dinesh','Madurai','9876543217'),
(9,'Hari','Coimbatore','9876543218'),
(10,'Manoj','Trichy','9876543219');

SELECT * FROM Customers;

INSERT INTO Restaurants VALUES
(101,'Burger Hub','Madurai',4.5),
(102,'Pizza Point','Chennai',4.7),
(103,'Dosa Corner','Coimbatore',4.3),
(104,'Biryani House','Madurai',4.8),
(105,'Food Palace','Trichy',4.4);

SELECT * FROM Restaurants;

INSERT INTO Delivery_Partners VALUES
(201,'Ravi','Bike',4.6),
(202,'Suresh','Scooter',4.4),
(203,'Mani','Bike',4.8),
(204,'Kumar','Bike',4.2),
(205,'Vignesh','Scooter',4.7);

SELECT * FROM Delivery_Partners;

INSERT INTO Menu_Items VALUES
(301,101,'Cheese Burger',180),
(302,101,'Chicken Burger',220),
(303,102,'Veg Pizza',350),
(304,102,'Chicken Pizza',450),
(305,103,'Masala Dosa',90),
(306,103,'Ghee Roast',120),
(307,104,'Chicken Biryani',250),
(308,104,'Mutton Biryani',350),
(309,105,'Fried Rice',180),
(310,105,'Noodles',160);

SELECT * FROM Menu_Items;

INSERT INTO Orders VALUES
(401,1,101,201,'2025-01-01',180,'Delivered'),
(402,2,102,202,'2025-01-02',450,'Delivered'),
(403,3,103,203,'2025-01-03',90,'Delivered'),
(404,4,104,204,'2025-01-04',250,'Cancelled'),
(405,5,105,205,'2025-01-05',180,'Delivered'),
(406,6,101,201,'2025-01-06',220,'Delivered'),
(407,7,102,202,'2025-01-07',350,'Delivered'),
(408,8,104,203,'2025-01-08',350,'Delivered'),
(409,9,103,204,'2025-01-09',120,'Cancelled'),
(410,10,105,205,'2025-01-10',160,'Delivered');

SELECT * FROM Orders;

INSERT INTO Payments VALUES
(501,401,'UPI','Success',180),
(502,402,'Card','Success',450),
(503,403,'Cash','Success',90),
(504,404,'UPI','Failed',250),
(505,405,'Card','Success',180),
(506,406,'UPI','Success',220),
(507,407,'Cash','Success',350),
(508,408,'UPI','Success',350),
(509,409,'Card','Failed',120),
(510,410,'Cash','Success',160);

SELECT * FROM Payments;

SELECT COUNT(*) FROM Customers;
SELECT COUNT(*) FROM Restaurants;
SELECT COUNT(*) FROM Delivery_Partners;
SELECT COUNT(*) FROM Menu_Items;
SELECT COUNT(*) FROM Orders;
SELECT COUNT(*) FROM Payments;

SELECT * FROM Orders WHERE total_amount > 200;
SELECT * FROM Orders WHERE total_amount > 300;
SELECT * FROM Orders WHERE order_status = 'Delivered';
SELECT * FROM Orders WHERE order_status = 'Cancelled';
SELECT * FROM Customers WHERE city = 'Chennai';
SELECT * FROM Restaurants WHERE rating > 4.5;
SELECT * FROM Delivery_Partners WHERE vehicle_type = 'Bike';
SELECT * FROM Payments WHERE payment_status = 'Success';
SELECT * FROM Payments WHERE payment_method = 'UPI';
SELECT * FROM Menu_Items WHERE price > 200;

SELECT c.customer_name,
       o.total_amount
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id;


SELECT c.customer_name,
       o.order_status
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id;

SELECT r.restaurant_name,
       o.total_amount
FROM Restaurants r
JOIN Orders o
ON r.restaurant_id = o.restaurant_id;

SELECT c.customer_name,
       r.restaurant_name
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
JOIN Restaurants r
ON o.restaurant_id = r.restaurant_id;

SELECT c.customer_name,
       d.partner_name
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
JOIN Delivery_Partners d
ON o.partner_id = d.partner_id;

SELECT c.customer_name,
       o.order_id,
       o.total_amount
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered';

SELECT c.customer_name,
       p.payment_status
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
JOIN Payments p
ON o.order_id = p.order_id
WHERE p.payment_status = 'Failed';

SELECT c.customer_name,
       p.payment_method
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
JOIN Payments p
ON o.order_id = p.order_id
WHERE p.payment_method = 'UPI';

SELECT r.restaurant_name,
       r.rating,
       o.order_id
FROM Restaurants r
JOIN Orders o
ON r.restaurant_id = o.restaurant_id
WHERE r.rating > 4.5;

SELECT c.customer_name,
       c.city,
       r.restaurant_name
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
JOIN Restaurants r
ON o.restaurant_id = r.restaurant_id
WHERE c.city = r.city;

SELECT c.customer_name,
       COUNT(o.order_id) AS total_orders
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name;

SELECT r.restaurant_name,
       SUM(o.total_amount) AS total_revenue
FROM Restaurants r
JOIN Orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_name;

SELECT r.restaurant_name,
       AVG(o.total_amount) AS avg_order_value
FROM Restaurants r
JOIN Orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_name;

SELECT order_status,
       COUNT(*) AS total_orders
FROM Orders
GROUP BY order_status;

SELECT d.partner_name,
       SUM(o.total_amount) AS earnings
FROM Delivery_Partners d
JOIN Orders o
ON d.partner_id = o.partner_id
GROUP BY d.partner_name;

SELECT payment_method,
       COUNT(*) AS usage_count
FROM Payments
GROUP BY payment_method;

SELECT payment_status,
       COUNT(*) AS total
FROM Payments
GROUP BY payment_status;

SELECT r.restaurant_name,
       COUNT(o.order_id) AS total_orders
FROM Restaurants r
JOIN Orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_name
HAVING COUNT(o.order_id) > 1;

SELECT city,
       COUNT(*) AS total_customers
FROM Customers
GROUP BY city
HAVING COUNT(*) > 2;

SELECT *
FROM Orders
ORDER BY total_amount DESC
LIMIT 5;

SELECT *
FROM Orders
ORDER BY total_amount ASC
LIMIT 3;

SELECT c.customer_name,
       SUM(o.total_amount) AS total_spending
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_spending DESC
LIMIT 5;

SELECT *
FROM Restaurants
ORDER BY rating DESC
LIMIT 3;

SELECT *
FROM Orders
ORDER BY total_amount DESC
LIMIT 1 OFFSET 1;

SELECT c.customer_name,
       SUM(o.total_amount) AS total_spending
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING SUM(o.total_amount) >
(
    SELECT AVG(total_amount)
    FROM Orders
);

SELECT r.restaurant_name,
       SUM(o.total_amount) AS revenue
FROM Restaurants r
JOIN Orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_name
HAVING SUM(o.total_amount) >
(
    SELECT AVG(total_amount)
    FROM Orders
);

SELECT *
FROM Orders
WHERE total_amount >
(
    SELECT AVG(total_amount)
    FROM Orders
);

SELECT customer_name
FROM Customers
WHERE customer_id NOT IN
(
    SELECT customer_id
    FROM Orders
);

SELECT restaurant_name
FROM Restaurants
WHERE restaurant_id NOT IN
(
    SELECT restaurant_id
    FROM Orders
);

SELECT restaurant_name
FROM Restaurants
WHERE restaurant_id NOT IN
(
    SELECT restaurant_id
    FROM Orders
);

SELECT c.customer_name,
       SUM(o.total_amount) AS total_spending
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_spending DESC
LIMIT 1;

SELECT r.restaurant_name,
       SUM(o.total_amount) AS revenue
FROM Restaurants r
JOIN Orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_name
ORDER BY revenue DESC
LIMIT 1 OFFSET 1;

SELECT *
FROM Orders o1
WHERE total_amount >
(
    SELECT AVG(o2.total_amount)
    FROM Orders o2
    WHERE o1.customer_id = o2.customer_id
);

SELECT c.customer_name
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING COUNT(o.order_id) = 1;

UPDATE Payments
SET payment_status = 'Pending'
WHERE payment_status = 'Failed';

SELECT * FROM Payments;

UPDATE Restaurants
SET rating = rating + 0.1
WHERE rating < 4.5;

SELECT * FROM Restaurants;

DELETE FROM Orders WHERE order_status = 'Cancelled';
SELECT * FROM Orders;

DELIMITER $$

CREATE PROCEDURE GetOrdersAboveAmount(IN amount DECIMAL(10,2))
BEGIN
    SELECT *
    FROM Orders
    WHERE total_amount > amount;
END $$

DELIMITER ;

CALL GetOrdersAboveAmount(200);

DELIMITER $$

CREATE PROCEDURE GetRestaurantsAboveRating(IN min_rating DECIMAL(2,1))
BEGIN
    SELECT *
    FROM Restaurants
    WHERE rating > min_rating;
END $$

DELIMITER ;

CALL GetRestaurantsAboveRating(4.5);

