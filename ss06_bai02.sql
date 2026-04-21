CREATE DATABASE hotel_room;
USE hotel_room;

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    hotel_id INT,
    room_name VARCHAR(100),
    price_per_night DECIMAL(10,2)
);

INSERT INTO Rooms  (room_id, hotel_id,room_name, price_per_night) VALUES
(1, 201, 'ECONOMY', 300000),
(2, 201, 'BUSINESS', 700000),
(3, 201, 'VIP SUITE', 1500000),
(4, 202, 'STANDARD', 450000),
(5, 202, 'DELUXE', 950000),
(6, 203, 'SINGLE', 250000),
(7, 203, 'DOUBLE', 600000);

SELECT hotel_id, MIN(price_per_night) AS price_min
FROM Rooms
GROUP BY hotel_id;
