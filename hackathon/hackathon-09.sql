create database hackathon ;
use hackathon;
set sql_safe_updates = 0;

-- Phần 1 : 
-- 1,2 
CREATE TABLE Passengers (
    passenger_id VARCHAR(5) PRIMARY KEY NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE Airlines (
    airline_id VARCHAR(5) PRIMARY KEY NOT NULL,
    airline_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Flights (
    flight_id VARCHAR(5) PRIMARY KEY NOT NULL,
    route_name VARCHAR(100) NOT NULL UNIQUE,
    airline_id VARCHAR(5) NOT NULL,
    ticket_price DECIMAL(10 , 2 ) NOT NULL,
    available_seats INT NOT NULL,
    FOREIGN KEY (airline_id)
        REFERENCES Airlines (airline_id)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    passenger_id VARCHAR(5) NOT NULL,
    flight_id VARCHAR(5) NOT NULL,
    status VARCHAR(20) NOT NULL,
    booking_date DATE NOT NULL,
    FOREIGN KEY (passenger_id)
        REFERENCES Passengers (passenger_id),
    FOREIGN KEY (flight_id)
        REFERENCES Flights (flight_id)
);

INSERT INTO Passengers
VALUES
('P01','Trần Văn Bình','binh.tv@gmail.com','0981111111'),
('P02','Lê Thị Hoa','hoa.lt@gmail.com','0982222222'),
('P03','Nguyễn Trọng Tuấn','tuan.nt@gmail.com','0983333333'),
('P04','Hoàng Minh Châu','chau.hm@gmail.com','0984444444'),
('P05','Đinh Kiều Oanh','oanh.dk@gmail.com','0985555555');

INSERT INTO Airlines
VALUES
('A01','Vietnam Airlines'),
('A02','VietJet Air'),
('A03','Bamboo Airways'),
('A04','Pacific Airlines');

INSERT INTO Flights
VALUES
('F01','HN-HCM','A01',2500000.00,50),
('F02','HN-DN','A01',1500000.00,30),
('F03','HCM-DN','A02',1200000.00,40),
('F04','HN-PQ','A03',3000000.00,20),
('F05','HCM-DL','A04',1000000.00,15);

INSERT INTO Bookings
VALUES
(1,'P01','F01','Booked','2025-10-01'),
(2,'P02','F03','Boarded','2025-10-02'),
(3,'P01','F02','Boarded','2025-10-03'),
(4,'P04','F05','Cancelled','2025-10-04'),
(5,'P05','F01','Booked','2025-10-05');

-- 3 
UPDATE Flights 
SET 
    available_seats = available_seats + 10,
    ticket_price = ticket_price * 1.05
WHERE
    route_name = 'HN-PQ';

-- 4 
UPDATE Passengers 
SET 
    phone = '0999999999'
WHERE
    passenger_id = 'P03';

-- 5 
DELETE FROM Bookings 
WHERE
    status = 'Cancelled'
    AND booking_date < '2025-10-03';

-- Phần 2:
-- 6 
SELECT 
    flight_id, flight_id, ticket_price
FROM
    Flights
WHERE
    (ticket_price BETWEEN 1200000 AND 2500000)
        AND available_seats > 0;
 
-- 7 
 SELECT 
    full_name, email
FROM
    Passengers
WHERE
    full_name LIKE '%Trần%';
    
-- 8 
SELECT 
    booking_id, passenger_id, booking_date
FROM
    Bookings
ORDER BY booking_date DESC;

-- 9 
SELECT 
    *
FROM
    Flights
ORDER BY ticket_price DESC
LIMIT 3;

-- 10
SELECT 
    route_name, available_seats
FROM
    Flights
LIMIT 2 OFFSET 2;


-- Phần 3:
-- 11
SELECT 
    b.booking_id, p.full_name, f.route_name, b.booking_date
FROM
    Bookings b
        JOIN
    Passengers p ON b.passenger_id = p.passenger_id
        JOIN
    Flights f ON b.flight_id = f.flight_id
WHERE
    b.status = 'Booked';
    

-- 12 
SELECT 
    a.airline_name, f.route_name
FROM
    Airlines a
        LEFT JOIN
    Flights f ON a.airline_id = f.airline_id;
    

-- 13
 SELECT 
    status, COUNT(passenger_id) AS Total_Bookings
FROM
    Bookings
GROUP BY status;


-- 14 
SELECT 
    p.full_name
FROM
    Passengers p
        JOIN
    Bookings b ON p.passenger_id = b.passenger_id
GROUP BY p.full_name
HAVING COUNT(b.passenger_id) >= 2;


-- 15
 SELECT 
    flight_id, route_name, ticket_price
FROM
    Flights
WHERE
    ticket_price < (SELECT 
            AVG(ticket_price)
        FROM
            Flights);
            
            
-- 16 
SELECT 
    p.full_name, p.phone
FROM
    Passengers p
        JOIN
    Bookings b ON p.passenger_id = b.passenger_id
WHERE
    flight_id = 'F01';

 

    
    



