CREATE DATABASE session06_BTTH;
USE session06_BTTH;
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(255) NOT NULL
);
CREATE TABLE hotels (
    hotel_id INT PRIMARY KEY,
    hotel_name VARCHAR(255),
    star_rating INT CHECK (star_rating BETWEEN 1 AND 5)
);
CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    user_id INT,
    hotel_id INT,
    status VARCHAR(20),
    total_price DECIMAL(18,2),

    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (hotel_id) REFERENCES hotels(hotel_id)
);
INSERT INTO users VALUES
(1, 'Nguyen Van A'),
(2, 'Tran Thi B'),
(3, 'Le Van C');
INSERT INTO hotels VALUES
(1, 'Sunrise Hotel', 5),
(2, 'Moonlight Resort', 4),
(3, 'Lotus Boutique', 3);
INSERT INTO bookings VALUES
(101, 1, 1, 'COMPLETED', 20000000),
(102, 1, 1, 'COMPLETED', 18000000),
(103, 1, 1, 'COMPLETED', 15000000),
(104, 1, 3, 'COMPLETED', 5000000),

(201, 2, 1, 'COMPLETED', 10000000),
(202, 2, 1, 'COMPLETED', 12000000),

(301, 3, 2, 'COMPLETED', 30000000),
(302, 3, 2, 'COMPLETED', 25000000),

(401, 1, 1, 'CANCELLED', 5000000),
(402, 3, 2, 'FAILED', 7000000);
SELECT
    u.user_name,
    CONCAT(h.star_rating, ' sao') AS hotel_class,
    SUM(b.total_price) AS total_spent
FROM bookings b
JOIN users u  ON b.user_id = u.user_id
JOIN hotels h ON b.hotel_id = h.hotel_id
WHERE b.status = 'COMPLETED'
GROUP BY
    u.user_id,
    u.user_name,
    h.star_rating
HAVING
    SUM(b.total_price) > 50000000
ORDER BY
    h.star_rating DESC,
    total_spent DESC;