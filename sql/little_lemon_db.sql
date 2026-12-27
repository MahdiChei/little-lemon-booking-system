-- Little Lemon Booking System — schema + stored procedures
DROP DATABASE IF EXISTS little_lemon_db;
CREATE DATABASE little_lemon_db;
USE little_lemon_db;

CREATE TABLE Customers (
    CustomerID VARCHAR(30) PRIMARY KEY,
    CustomerName VARCHAR(150) NOT NULL,
    City VARCHAR(100),
    Country VARCHAR(100),
    PostalCode VARCHAR(50),
    CountryCode VARCHAR(10)
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(150) NOT NULL,
    Role VARCHAR(100),
    Salary DECIMAL(10,2)
);

CREATE TABLE Menu (
    MenuID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    CuisineName VARCHAR(100),
    StarterName VARCHAR(100),
    DesertName VARCHAR(100),
    Drink VARCHAR(100),
    Sides VARCHAR(100),
    Price DECIMAL(8,2)
);

CREATE TABLE Bookings (
    BookingID INT PRIMARY KEY,
    BookingDate DATE NOT NULL,
    TableNumber INT NOT NULL,
    CustomerID VARCHAR(30),
    EmployeeID INT,
    CONSTRAINT fk_booking_customer FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID),
    CONSTRAINT fk_booking_employee FOREIGN KEY (EmployeeID)
        REFERENCES Employees(EmployeeID)
);

CREATE TABLE Orders (
    OrderID VARCHAR(30) PRIMARY KEY,
    OrderDate DATE,
    DeliveryDate DATE,
    CustomerID VARCHAR(30),
    Quantity INT,
    Cost DECIMAL(10,2),
    Sales DECIMAL(10,2),
    Discount DECIMAL(5,2),
    DeliveryCost DECIMAL(10,2),
    CourseName VARCHAR(100),
    CuisineName VARCHAR(100),
    StarterName VARCHAR(100),
    DesertName VARCHAR(100),
    Drink VARCHAR(100),
    Sides VARCHAR(100),
    CONSTRAINT fk_order_customer FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
);

-- Sample data ---------------------------------------------------------
INSERT INTO Employees VALUES
(1,'Giorgos Dioudis','Head Chef',5000.00),
(2,'Fatma Kaya','Assistant Chef',4000.00),
(3,'John Millar','Receptionist',3000.00),
(4,'Elena Santorini','Waitress',2500.00);

INSERT INTO Menu VALUES
(1,'Greek salad','Greek','Olives','Greek yoghurt','Athens White wine','Tapas',12.00),
(2,'Bean soup','Italian','Flatbread','Ice cream','Corfu Red Wine','Potato salad',9.00),
(3,'Pizza','Italian','Minestrone','Cheesecake','Italian Coffee','Bruschetta',15.00),
(4,'Carbonara','Turkish','Tomato bread','Affogato','Roma Red wine','Focaccia',14.00),
(5,'Kabasa','Greek','Falafel','Turkish yoghurt','Ankara White Wine','Meatballs',13.00),
(6,'Shwarma','Italian','Hummus','Baklava','Turkish Coffee','Fries',11.00);

INSERT INTO Customers VALUES
('72-055-7985','Laney Fadden','Daruoyan','China','993-0031','CN'),
('65-353-0657','Giacopo Bramich','Ongjin','North Korea','216282','KP'),
('90-876-6799','Lia Bonar','Quince Mil','Peru','663246','PE'),
('73-873-4827','Merrill Baudon','Susaki','Japan','987-0352','JP'),
('80-927-5246','Tasia Fautly','Tobruk','Libya','351 01','LY');

INSERT INTO Bookings VALUES
(1,'2023-06-15',3,'72-055-7985',1),
(2,'2023-06-16',5,'65-353-0657',2),
(3,'2023-06-17',2,'90-876-6799',3),
(4,'2023-06-18',4,'73-873-4827',1),
(5,'2023-06-19',1,'80-927-5246',2);

INSERT INTO Orders VALUES
('54-366-6861','2020-06-15','2020-03-26','72-055-7985',2,125.00,187.50,20.00,60.51,'Greek salad','Greek','Olives','Greek yoghurt','Athens White wine','Tapas'),
('63-761-3686','2020-08-25','2020-07-17','65-353-0657',1,235.00,352.50,15.00,96.75,'Bean soup','Italian','Flatbread','Ice cream','Corfu Red Wine','Potato salad'),
('65-351-6434','2021-08-17','2020-04-24','90-876-6799',3,75.00,112.50,10.52,36.37,'Pizza','Italian','Minestrone','Cheesecake','Italian Coffee','Bruschetta'),
('36-917-2834','2021-08-14','2020-04-13','73-873-4827',3,220.00,330.00,11.23,5.49,'Carbonara','Turkish','Tomato bread','Affogato','Roma Red wine','Focaccia'),
('86-114-9232','2020-12-20','2021-02-02','80-927-5246',2,320.00,480.00,51.05,63.64,'Kabasa','Greek','Falafel','Turkish yoghurt','Ankara White Wine','Meatballs');

-- ==================== STORED PROCEDURES ====================
DELIMITER //

DROP PROCEDURE IF EXISTS GetMaxQuantity//
CREATE PROCEDURE GetMaxQuantity()
BEGIN
    SELECT MAX(Quantity) AS 'Max Quantity in Order' FROM Orders;
END//

DROP PROCEDURE IF EXISTS ManageBooking//
CREATE PROCEDURE ManageBooking(IN p_booking_id INT)
BEGIN
    SELECT BookingID, BookingDate, TableNumber, CustomerID, EmployeeID
    FROM Bookings WHERE BookingID = p_booking_id;
END//

DROP PROCEDURE IF EXISTS AddBooking//
CREATE PROCEDURE AddBooking(
    IN p_booking_id INT,
    IN p_customer_id VARCHAR(30),
    IN p_table_number INT,
    IN p_booking_date DATE
)
BEGIN
    INSERT INTO Bookings (BookingID, BookingDate, TableNumber, CustomerID, EmployeeID)
    VALUES (p_booking_id, p_booking_date, p_table_number, p_customer_id, 3);
    SELECT CONCAT('New booking ', p_booking_id, ' added') AS Confirmation;
END//

DROP PROCEDURE IF EXISTS UpdateBooking//
CREATE PROCEDURE UpdateBooking(IN p_booking_id INT, IN p_booking_date DATE)
BEGIN
    UPDATE Bookings SET BookingDate = p_booking_date WHERE BookingID = p_booking_id;
    SELECT CONCAT('Booking ', p_booking_id, ' updated') AS Confirmation;
END//

DROP PROCEDURE IF EXISTS CancelBooking//
CREATE PROCEDURE CancelBooking(IN p_booking_id INT)
BEGIN
    DELETE FROM Bookings WHERE BookingID = p_booking_id;
    SELECT CONCAT('Booking ', p_booking_id, ' cancelled') AS Confirmation;
END//

DELIMITER ;

-- Convenience summary view for Tableau / reporting
CREATE OR REPLACE VIEW vw_orders_summary AS
SELECT o.OrderID, o.OrderDate, o.DeliveryDate, o.Quantity,
       o.Cost, o.Sales, o.Discount, o.DeliveryCost,
       o.CourseName, o.CuisineName, o.StarterName,
       o.DesertName, o.Drink, o.Sides,
       c.CustomerName, c.City, c.Country, c.CountryCode
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID;
