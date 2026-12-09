CREATE TABLE `Customer` (
  `CustomerID` INT PRIMARY KEY,
  `Name` VARCHAR(255),
  `Email` VARCHAR(255),
  `Phone` VARCHAR(255),
  `Password` VARCHAR(255)
);

CREATE TABLE `Staff` (
  `StaffID` INT PRIMARY KEY,
  `Name` VARCHAR(255),
  `Role` VARCHAR(255),
  `Phone` VARCHAR(255),
  `Gmail` VARCHAR(255) COMMENT 'Optional'
);

CREATE TABLE `Category` (
  `CategoryID` INT PRIMARY KEY,
  `CategoryName` VARCHAR(255)
);

CREATE TABLE `Tables` (
  `TableNumber` INT PRIMARY KEY,
  `Capacity` INT COMMENT 'Optional'
);

CREATE TABLE `MenuItem` (
  `MenuItemID` INT PRIMARY KEY,
  `Name` VARCHAR(255),
  `ImageURL` VARCHAR(255),
  `Description` VARCHAR(255) COMMENT 'Optional',
  `Price` DECIMAL,
  `CategoryID` INT,
  FOREIGN KEY (`CategoryID`) REFERENCES `Category` (`CategoryID`)
);

CREATE TABLE `Reservation` (
  `ReservationID` INT PRIMARY KEY,
  `CustomerID` INT,
  `TableNumber` INT,
  `ReservationDate` DATE,
  `ReservationTime` TIME,
  `NumberOfGuests` INT,
  FOREIGN KEY (`CustomerID`) REFERENCES `Customer` (`CustomerID`),
  FOREIGN KEY (`TableNumber`) REFERENCES `Tables` (`TableNumber`)
);

CREATE TABLE `Order` (
  `OrderID` INT PRIMARY KEY,
  `CustomerID` INT,
  `OrderDate` DATE,
  `TotalAmount` DECIMAL COMMENT 'Optional',
  FOREIGN KEY (`CustomerID`) REFERENCES `Customer` (`CustomerID`)
);

CREATE TABLE `OrderItem` (
  `OrderItemID` INT PRIMARY KEY,
  `OrderID` INT,
  `MenuItemID` INT,
  `Quantity` INT,
  FOREIGN KEY (`OrderID`) REFERENCES `Order` (`OrderID`),
  FOREIGN KEY (`MenuItemID`) REFERENCES `MenuItem` (`MenuItemID`)
);

CREATE TABLE `Payment` (
  `PaymentID` INT PRIMARY KEY,
  `OrderID` INT,
  `PaymentMethod` VARCHAR(255),
  `PaymentStatus` VARCHAR(255) COMMENT 'Optional',
  FOREIGN KEY (`OrderID`) REFERENCES `Order` (`OrderID`)
);

INSERT INTO `Customer` (`CustomerID`, `Name`, `Email`, `Phone`, `Password`) VALUES
(1, 'Ahmed Ali', 'ahmed.ali@example.com', '01012345678', 'pass123'),
(2, 'Sara Mohamed', 'sara.mohamed@example.com', '01198765432', 'sara2025'),
(3, 'Omar Khaled', 'omar.khaled@example.com', '01234567890', 'omar_pass'),
(4, 'Fatma Hassan', 'fatma.hassan@example.com', '01065432198', 'fatma789'),
(5, 'Youssef Amr', 'youssef.amr@example.com', '01112398765', 'youssef321'),
(6, 'Nour Ehab', 'nour.ehab@example.com', '01298765432', 'nour2025'),
(7, 'Mahmoud Sami', 'mahmoud.sami@example.com', '01045678912', 'mahmoud_pass'),
(8, 'Hana Khaled', 'hana.khaled@example.com', '01178945612', 'hana123'),
(9, 'Ali Mostafa', 'ali.mostafa@example.com', '01232165498', 'ali456'),
(10, 'Lina Adel', 'lina.adel@example.com', '01098765432', 'lina789');

INSERT INTO `Staff` (`StaffID`, `Name`, `Role`, `Phone`, `Gmail`) VALUES
(1, 'Mona Hassan', 'Manager', '01011122233', 'mona.hassan@gmail.com'),
(2, 'Khaled Samir', 'Waiter', '01122233344', NULL),
(3, 'Laila Ahmed', 'Chef', '01233344455', 'laila.chef@gmail.com'),
(4, 'Hassan Omar', 'Waiter', '01044455566', 'hassan.omar@gmail.com'),
(5, 'Rania Yasser', 'Receptionist', '01155566677', NULL),
(6, 'Amr Tarek', 'Chef', '01266677788', 'amr.chef@gmail.com'),
(7, 'Sama Mahmoud', 'Waiter', '01077788899', NULL),
(8, 'Tamer Ali', 'Manager', '01188899900', 'tamer.ali@gmail.com'),
(9, 'Dina Khaled', 'Receptionist', '01299900011', 'dina.khaled@gmail.com'),
(10, 'Yasser Nabil', 'Chef', '01000011122', NULL);

INSERT INTO `Category` (`CategoryID`, `CategoryName`) VALUES
(1, 'Appetizers'),
(2, 'Main Course'),
(3, 'Desserts'),
(4, 'Drinks'),
(5, 'Salads'),
(6, 'Soups'),
(7, 'Pasta'),
(8, 'Seafood'),
(9, 'Breakfast'),
(10, 'Snacks');

INSERT INTO `Tables` (`TableNumber`, `Capacity`) VALUES
(1, 4),
(2, 6),
(3, 2),
(4, 8),
(5, 4),
(6, 10),
(7, 2),
(8, 6),
(9, 4),
(10, 8);

INSERT INTO `MenuItem` (`MenuItemID`, `Name`, `ImageURL`, `Description`, `Price`, `CategoryID`) VALUES
(1, 'Spring Rolls', 'https://example.com/spring_rolls.jpg', 'Crispy rolls with veggies', 50.00, 1),
(2, 'Grilled Chicken', 'https://example.com/chicken.jpg', NULL, 120.00, 2),
(3, 'Chocolate Cake', 'https://example.com/cake.jpg', 'Rich chocolate dessert', 40.00, 3),
(4, 'Orange Juice', 'https://example.com/orange.jpg', 'Freshly squeezed', 30.00, 4),
(5, 'Caesar Salad', 'https://example.com/caesar.jpg', 'With croutons and dressing', 60.00, 5),
(6, 'Tomato Soup', 'https://example.com/soup.jpg', NULL, 45.00, 6),
(7, 'Spaghetti Bolognese', 'https://example.com/spaghetti.jpg', 'With meat sauce', 90.00, 7),
(8, 'Grilled Salmon', 'https://example.com/salmon.jpg', 'Served with lemon', 150.00, 8),
(9, 'Pancakes', 'https://example.com/pancakes.jpg', 'With maple syrup', 70.00, 9),
(10, 'French Fries', 'https://example.com/fries.jpg', NULL, 35.00, 10);

INSERT INTO `Reservation` (`ReservationID`, `CustomerID`, `TableNumber`, `ReservationDate`, `ReservationTime`, `NumberOfGuests`) VALUES
(1, 1, 1, '2025-05-15', '18:00:00', 3),
(2, 2, 2, '2025-05-16', '19:30:00', 5),
(3, 3, 3, '2025-05-17', '20:00:00', 2),
(4, 4, 4, '2025-05-18', '17:00:00', 6),
(5, 5, 5, '2025-05-19', '18:30:00', 4),
(6, 6, 6, '2025-05-20', '19:00:00', 8),
(7, 7, 7, '2025-05-21', '20:30:00', 2),
(8, 8, 8, '2025-05-22', '18:00:00', 5),
(9, 9, 9, '2025-05-23', '19:30:00', 3),
(10, 10, 10, '2025-05-24', '20:00:00', 7);

INSERT INTO `Order` (`OrderID`, `CustomerID`, `OrderDate`, `TotalAmount`) VALUES
(1, 1, '2025-05-15', 210.00),
(2, 2, '2025-05-16', NULL),
(3, 3, '2025-05-17', 160.00),
(4, 4, '2025-05-18', 300.00),
(5, 5, '2025-05-19', 180.00),
(6, 6, '2025-05-20', NULL),
(7, 7, '2025-05-21', 250.00),
(8, 8, '2025-05-22', 200.00),
(9, 9, '2025-05-23', 140.00),
(10, 10, '2025-05-24', NULL);

INSERT INTO `OrderItem` (`OrderItemID`, `OrderID`, `MenuItemID`, `Quantity`) VALUES
(1, 1, 1, 2),
(2, 1, 2, 1),
(3, 2, 3, 1),
(4, 3, 4, 3),
(5, 4, 5, 2),
(6, 5, 6, 1),
(7, 6, 7, 2),
(8, 7, 8, 1),
(9, 8, 9, 2),
(10, 9, 10, 4);

INSERT INTO `Payment` (`PaymentID`, `OrderID`, `PaymentMethod`, `PaymentStatus`) VALUES
(1, 1, 'Credit Card', 'Completed'),
(2, 2, 'Cash', 'Pending'),
(3, 3, 'Mobile Payment', NULL),
(4, 4, 'Credit Card', 'Completed'),
(5, 5, 'Cash', 'Pending'),
(6, 6, 'Mobile Payment', 'Completed'),
(7, 7, 'Credit Card', NULL),
(8, 8, 'Cash', 'Completed'),
(9, 9, 'Mobile Payment', 'Pending'),
(10, 10, 'Credit Card', 'Completed');
SELECT '___________This Tables___________' AS message;


SELECT * FROM `Customer`;
SELECT * FROM `Category`;
SELECT * FROM `MenuItem`;
SELECT * FROM `Order`;
SELECT * FROM `OrderItem`;
SELECT * FROM `Payment`;
SELECT * FROM `Reservation`;
SELECT * FROM `Staff`;
SELECT * FROM `Tables`;
SELECT '________________This is querys_______________' AS message;
SELECT '________________QUERY_1:Find chocolate items sorted by price _______________' AS message;


--  Find chocolate items sorted by price (high to low)
SELECT m.Name AS 'Item Name', m.Description AS 'Description', m.Price AS 'Price', c.CategoryName AS 'Category'
FROM MenuItem m JOIN Category c ON m.CategoryID = c.CategoryID
WHERE m.Description LIKE '%chocolate%' OR m.Name LIKE '%chocolate%'
ORDER BY m.Price DESC;
SELECT '________________QUERY_2:Sales stats per menu category_______________' AS message;

-- 2. Sales stats per menu category (best sellers first)
SELECT c.CategoryName AS 'Category', COUNT(oi.OrderItemID) AS 'Order Count', 
       SUM(m.Price * oi.Quantity) AS 'Total Sales', AVG(m.Price) AS 'Average Price',
       MAX(m.Price) AS 'Highest Price', MIN(m.Price) AS 'Lowest Price'
FROM OrderItem oi JOIN MenuItem m ON oi.MenuItemID = m.MenuItemID JOIN Category c ON m.CategoryID = c.CategoryID
GROUP BY c.CategoryName ORDER BY SUM(m.Price * oi.Quantity) DESC;
SELECT '________________ QUERY_3:Customers by reservation count _______________' AS message;

-- 3. Customers by reservation count (least to most)
SELECT c.Name AS 'Customer Name', c.Email AS 'Email', COUNT(r.ReservationID) AS 'Reservation Count'
FROM Customer c LEFT JOIN Reservation r ON c.CustomerID = r.CustomerID
GROUP BY c.CustomerID, c.Name, c.Email ORDER BY COUNT(r.ReservationID) ASC;
SELECT '________________ QUERY_4:Top 5 highest value orders with detailsSELEC _______________' AS message;


-- 4. Top 5 highest value orders with detailsSELECT 

SELECT o.OrderID AS 'Order ID', c.Name AS 'Customer Name', o.OrderDate AS 'Order Date',
       o.TotalAmount AS 'Total Amount', COUNT(oi.OrderItemID) AS 'Item Count'
FROM `Order` o JOIN Customer c ON o.CustomerID = c.CustomerID JOIN OrderItem oi ON o.OrderID = oi.OrderID
WHERE o.TotalAmount IS NOT NULL GROUP BY o.OrderID, c.Name, o.OrderDate, o.TotalAmount
ORDER BY o.TotalAmount DESC LIMIT 5;
SELECT '________________QUERY_5:Payment report with order statuses_______________' AS message;

-- 5. Payment report with order statuses
SELECT p.PaymentID AS 'Payment ID', o.OrderID AS 'Order ID', c.Name AS 'Customer Name',
       p.PaymentMethod AS 'Payment Method', p.PaymentStatus AS 'Payment Status',
       o.TotalAmount AS 'Amount', o.OrderDate AS 'Order Date',
       CASE WHEN p.PaymentStatus = 'Completed' THEN 'Paid'
            WHEN p.PaymentStatus = 'Pending' THEN 'Pending Payment'
            ELSE 'Unknown' END AS 'Status (English)'
FROM Payment p JOIN `Order` o ON p.OrderID = o.OrderID JOIN Customer c ON o.CustomerID = c.CustomerID
WHERE o.OrderDate BETWEEN '2025-05-15' AND '2025-05-20'
ORDER BY o.OrderDate ASC, p.PaymentStatus DESC;
