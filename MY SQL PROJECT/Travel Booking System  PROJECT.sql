
-- PROJECT CREATE DATABASE

CREATE DATABASE TravelBookingSystem;

USE TravelBookingSystem;


-- COMMIT FUNCTION

COMMIT;


-- PRIMARY TABLE 

CREATE TABLE Customers (
    Customer_id INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Age INT CHECK (Age>=18),
    Gender VARCHAR (10),
    Phone BIGINT
);

INSERT INTO Customers (Name, Email, Age, Gender, Phone)VALUES
('Charan Kumar', 'charan@example.com', 25, 'male', 9876543210),
('Anjali Sharma', 'anjali@example.com', 24, 'female', 9876512345),
('Ravi Verma', 'ravi@example.com', 26, 'male', 9876598765),
('Priya rai', 'priya@example.com', 23, 'female', 9876587654),
('Kiran Patel', 'kiran@example.com', 28, 'male', 9876577777);

-- FOREIGN TABLE

CREATE TABLE Flights (
    Flight_id INT PRIMARY KEY,
    Customer_id INT ,
    Flight_number VARCHAR(20),
    Start VARCHAR(100),
    Destination VARCHAR(100),
    Departure_time DATETIME,
    Arrival_time DATETIME,
    Seat_number VARCHAR(10) DEFAULT 'CHECKING',
    FOREIGN KEY (Customer_id) REFERENCES Customers (Customer_id)
);

INSERT INTO Flights (Flight_id, Customer_id, Flight_number, Start, Destination, Departure_time, Arrival_time, Seat_number)VALUES
(101, 1, 'AI202', 'Hyderabad', 'Delhi', '2025-04-10 08:00:00', '2025-04-10 10:30:00', 50),
(202, 2, '6E305', 'Chennai', 'Mumbai', '2025-04-11 14:15:00', '2025-04-11 16:45:00', DEFAULT),
(303, 3, 'SG408', 'Bangalore', 'Kolkata', '2025-04-12 09:00:00', '2025-04-12 12:30:00', 30),
(404, 4, 'UK512', 'Delhi', 'Goa', '2025-04-13 06:00:00', '2025-04-13 08:00:00', DEFAULT),
(505, 5, 'AI707', 'Mumbai', 'Hyderabad', '2025-04-14 18:00:00', '2025-04-14 20:00:00', 55);



-- SELECT , DROP, TRUNCATE, DESC FUNCTIONS


-- DROP TABLE Customers;

-- DROP TABLE Flights;


SELECT * FROM  Customers;

SELECT * FROM Flights;


-- TRUNCATE TABLE Customers;

-- TRUNCATE TABLE Flights;


DESC Customers;

DESC Flights;


-- ALTER FUNCTIONS


ALTER TABLE Customers ADD COLUMN Address varchar(100);

ALTER TABLE Customers RENAME COLUMN Phone TO Constact_number;

ALTER TABLE Customers MODIFY COLUMN Age INT FIRST;

ALTER TABLE Customers MODIFY COLUMN Age INT AFTER Email;


ALTER TABLE Flights ADD COLUMN Amount DECIMAL(10,2);

ALTER TABLE Flights RENAME COLUMN Amount TO Ticket_cost;


ALTER TABLE Customers DROP COLUMN Address;


-- UPDATE & DELETE FUNCTIONS


UPDATE Customers SET Address = 'Flat 101, Laxmi Apartments, Banjara Hills, Hyderabad, Telangana, 500034' WHERE Customer_id = 1;
UPDATE Customers SET Address = 'No. 27, R.K. Mutt Road, Mylapore, Chennai, Tamil Nadu, 600004' WHERE Customer_id = 2;
UPDATE Customers SET Address = 'No. 12, MG Road, Indiranagar, Bengaluru, Karnataka, 560038' WHERE Customer_id = 3;
UPDATE Customers SET Address = 'House No. 45, Sector 22, Dwarka, New Delhi, Delhi, 110075' WHERE Customer_id = 4;
UPDATE Customers SET Address = 'Plot No. 88, Shastri Nagar, Andheri West, Mumbai, Maharashtra, 400058' WHERE Customer_id = 5;


UPDATE Flights SET Seat_number = 60 WHERE Customer_id = 2 ;

UPDATE Flights SET Ticket_cost = 8000.00 WHERE Customer_id = 1;
UPDATE Flights SET Ticket_cost = 5500.00 WHERE Customer_id = 2;
UPDATE Flights SET Ticket_cost = 7000.00 WHERE Customer_id = 3;
UPDATE Flights SET Ticket_cost = 6550.00 WHERE Customer_id = 4;
UPDATE Flights SET Ticket_cost = 6000.00 WHERE Customer_id = 5;


DELETE FROM Flights WHERE Customer_id = 4;


-- SELECT FUNCTIONS

SELECT * FROM Customers WHERE Customer_id = 1;

SELECT * FROM Flights ORDER BY Flight_number ASC;

SELECT * FROM Flights ORDER BY Flight_number DESC;

SELECT * FROM Customers ORDER BY Name ASC;

SELECT * FROM Customers ORDER BY Name DESC;

SELECT * FROM Customers ORDER BY Customer_id ASC LIMIT 2;

SELECT * FROM Flights ORDER BY Customer_id DESC LIMIT 3;

SELECT * FROM Customers WHERE Customer_id ORDER BY Age ASC ;

SELECT * FROM Flights WHERE Customer_id ORDER BY Ticket_cost DESC;

SELECT * FROM Customers WHERE Customer_id ORDER BY Age ASC LIMIT 3;

SELECT * FROM Flights WHERE Customer_id ORDER BY Ticket_cost DESC LIMIT 2;


-- CREATE VIEW FUNCTIONS

CREATE VIEW Seat_check AS SELECT Customer_id, Flight_number, Seat_number FROM Flights WHERE Seat_number = 'CHECKING';

SELECT * FROM Seat_check;


CREATE VIEW Customer_details AS SELECT Customer_id, Name, Email, Constact_number FROM Customers WHERE Customer_id = 4;

SELECT * FROM Customer_details;


-- DROP VIEW Customer_details;




-- AGGREGATE FUNCTIONS


SELECT SUM(Ticket_cost) AS Total_price FROM Flights;

SELECT COUNT(*) AS Total_price FROM Flights WHERE Ticket_cost > 6000;

SELECT AVG(Ticket_cost) AS Total_price FROM Flights;

SELECT MAX(Ticket_cost) AS Total_price FROM Flights;

SELECT MIN(Ticket_cost) AS Total_price FROM Flights;



-- GROUP BY FUNCTION

SELECT Customer_id , AVG(Ticket_cost) AS Avg_cost FROM Flights GROUP BY Customer_id;



-- HAVING FUNCTION

SELECT Customer_id, SUM(Ticket_cost) AS Total_cost FROM Flights GROUP BY Customer_id HAVING (Ticket_cost) >6000;



-- WHERE FUNCTION

SELECT Customer_id , MAX(Ticket_cost) AS Amount FROM Flights WHERE Destination = 'Goa' GROUP BY customer_id;



-- JOINS FUNCTION


-- INNER JION FUNCTION

SELECT Customers.Customer_id, Customers.Name, Customers.Email, Flights.Flight_id, Flights.Seat_number,Flights.Ticket_cost
FROM customers
INNER JOIN Flights ON Customers.Customer_id = Flights.Flight_id;



-- LEFT JION FUNCTION

SELECT Customers.Customer_id, Customers.Name, Customers.Email, Flights.Flight_id, Flights.Seat_number,Flights.Ticket_cost
FROM customers
LEFT JOIN Flights ON Customers.Customer_id = Flights.Flight_id;



-- RIGHT JION FUNCTION

SELECT Customers.Customer_id, Customers.Name, Customers.Email, Flights.Flight_id, Flights.Seat_number,Flights.Ticket_cost
FROM customers
RIGHT JOIN Flights ON Customers.Customer_id = Flights.Flight_id;



-- FULL JION FUNCTION

SELECT Customers.Customer_id, Customers.Name, Customers.Email, Flights.Flight_id, Flights.Seat_number,Flights.Ticket_cost
FROM customers
LEFT JOIN Flights ON Customers.Customer_id = Flights.Flight_id
UNION
SELECT Customers.Customer_id, Customers.Name, Customers.Email, Flights.Flight_id, Flights.Seat_number,Flights.Ticket_cost
FROM customers
RIGHT JOIN Flights ON Customers.Customer_id = Flights.Flight_id;



-- CROSS JION FUNCTION

SELECT Flights.Flight_id, Customers.Name, Customers.Email, Customers.Customer_id, Flights.Seat_number,Flights.Ticket_cost
FROM customers
CROSS JOIN Flights ;



-- SUB-QUERY FUNCTIONS

SELECT * FROM Flights
 WHERE Ticket_cost =(SELECT MAX(Ticket_cost) FROM Flights);

SELECT * FROM Flights
 WHERE Ticket_cost =(SELECT MIN(Ticket_cost) FROM Flights);




-- STORED PROCEDURES CALL FUNCTIONS

 CALL CALLCUSTOMERS;
 
 CALL FLIGHTS;



-- TRIGGER FUNCTIONS

DELIMITER //

CREATE TRIGGER AfterCustomerDelete
AFTER DELETE ON Customers
FOR EACH ROW
BEGIN
INSERT INTO Deleted_Customers(CustomerName)VALUES(OLD.Name);
END //

DELIMITER ;


-- SAVEPOINT FUNCTION

SAVEPOINT After_Trigger_Update;



