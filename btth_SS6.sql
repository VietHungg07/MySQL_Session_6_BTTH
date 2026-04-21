CREATE DATABASE btth_ss6;
USE btth_ss6;
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(100)
);

CREATE TABLE hotels (
    hotel_id INT PRIMARY KEY,
    hotel_name VARCHAR(100),
    star_rating INT
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    user_id INT,
    hotel_id INT,
    total_price DECIMAL(15,2),
    status VARCHAR(20)
);
-- Users
INSERT INTO users VALUES
(1, 'An'),
(2, 'Binh'),
(3, 'Cuong');

-- Hotels
INSERT INTO hotels VALUES
(1, 'Hotel A', 5),
(2, 'Hotel B', 4),
(3, 'Hotel C', 3);

-- Bookings
INSERT INTO bookings VALUES
(1, 1, 1, 20000000, 'COMPLETED'),
(2, 1, 1, 20000000, 'COMPLETED'),
(3, 1, 1, 15000000, 'COMPLETED'),

(4, 2, 1, 30000000, 'COMPLETED'),
(5, 2, 1, 25000000, 'COMPLETED'),

(6, 3, 2, 10000000, 'COMPLETED'),
(7, 3, 2, 12000000, 'CANCELLED');
SELECT 
    u.user_name,
    h.star_rating,
    SUM(b.total_price) AS total_spent
FROM bookings b
JOIN users u 
    ON b.user_id = u.user_id
JOIN hotels h 
    ON b.hotel_id = h.hotel_id
WHERE b.status = 'COMPLETED'
GROUP BY 
    u.user_id, u.user_name, 
    h.star_rating
HAVING SUM(b.total_price) > 50000000
ORDER BY 
    h.star_rating DESC,
    total_spent DESC;