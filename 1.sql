CREATE DATABASE AntiFraudSystem;
USE AntiFraudSystem;


CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    user_id INT,
    status VARCHAR(20) 
);


INSERT INTO Bookings (booking_id, user_id, status) VALUES 
(1, 1, 'COMPLETED'), (2, 1, 'COMPLETED'), (3, 1, 'COMPLETED'), (4, 1, 'COMPLETED'), (5, 1, 'COMPLETED'),
(6, 1, 'CANCELLED'), (7, 1, 'CANCELLED'), (8, 1, 'CANCELLED'), (9, 1, 'CANCELLED'), (10, 1, 'CANCELLED'), (11, 1, 'CANCELLED');


INSERT INTO Bookings (booking_id, user_id, status) VALUES 
(12, 2, 'COMPLETED'), (13, 2, 'COMPLETED'), (14, 2, 'COMPLETED'), (15, 2, 'COMPLETED'), (16, 2, 'COMPLETED'),
(17, 2, 'COMPLETED'), (18, 2, 'COMPLETED'), (19, 2, 'COMPLETED'), (20, 2, 'CANCELLED'), (21, 2, 'CANCELLED');


SELECT 
    user_id,
    COUNT(*) AS total_bookings,
    SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS total_cancelled
FROM Bookings
GROUP BY user_id
HAVING 
    COUNT(*) >= 10 
    AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;