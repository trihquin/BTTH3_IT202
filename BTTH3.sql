CREATE DATABASE CINE_MAGIC;
USE CINE_MAGIC;

CREATE TABLE movies (
	 id INT PRIMARY KEY AUTO_INCREMENT, 
     title VARCHAR(150) NOT NULL, 
     duration_minutes INT NOT NULL, 
     age_restriction INT CHECK( age_restriction = 0 OR age_restriction = 13 OR age_restriction = 16 OR age_restriction = 18) DEFAULT 0
);

CREATE TABLE rooms (
	id INT PRIMARY KEY AUTO_INCREMENT, 
    name_rooms VARCHAR(100) NOT NULL, 
    max_seats INT NOT NULL, 
    status_rooms BOOLEAN DEFAULT TRUE
);

CREATE TABLE showtimes (
	id INT PRIMARY KEY AUTO_INCREMENT, 
    movie_id INT, 
    room_id INT, 
    show_time TIME, 
    ticket_price DECIMAL(12,0) CHECK (ticket_price >= 0) NOT NULL,
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (room_id) REFERENCES rooms(id)
);

CREATE TABLE bookings (
	 id INT PRIMARY KEY AUTO_INCREMENT, 
     showtime_id INT, 
     customer_name VARCHAR(100) NOT NULL, 
     phone VARCHAR(15) NOT NULL, 
     booking_date DATE NOT NULL,
     FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
);


INSERT INTO movies (title, duration_minutes, age_restriction) 
VALUES
('Mưa đỏ', 110, 13),
('Tử chiến trên không', 130, 18), 
('Phi phong', 105, 13),
('Thám tử Kiên', 95, 0);


INSERT INTO rooms (name_rooms, max_seats, status_rooms) 
VALUES
('Phòng 1', 100, TRUE),
('Phòng 2', 80, TRUE),
('Phòng 3', 120, FALSE);


INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price) 
VALUES
(1, 1, '09:00:00', 90000),
(2, 2, '11:30:00', 120000),
(3, 1, '14:00:00', 95000),
(4, 2, '16:30:00', 85000),
(1, 1, '19:00:00', 100000);


INSERT INTO bookings (showtime_id, customer_name, phone, booking_date) 
VALUES
(1, 'Nguyễn Văn A', '0901111111', '2026-05-01'),
(2, 'Trần Thị B', '0902222222', '2026-05-01'),
(3, 'Lê Văn C', '0903333333', '2026-05-02'),
(4, 'Phạm Thị D', '0904444444', '2026-05-02'),
(5, 'Hoàng Văn E', '0905555555', '2026-05-03'),
(1, 'Đỗ Thị F', '0906666666', '2026-05-03'),
(2, 'Nguyễn Văn G', '0907777777', '2026-05-04'),
(3, 'Trần Thị H', '0908888888', '2026-05-04'),
(4, 'Lê Văn I', '0909999999', '2026-05-05'),
(5, 'Phạm Thị K', '0900000000', '2026-05-05');


SET SQL_SAFE_UPDATES = 0;
UPDATE rooms
SET status_rooms = FALSE
WHERE name_rooms = 'Phòng 1';


UPDATE showtimes
SET room_id = 2
WHERE room_id = 1;


DELETE FROM bookings
WHERE phone = '0987654321';


DELETE b
FROM bookings b
JOIN showtimes s ON b.showtime_id = s.id
WHERE s.movie_id = 3;

DELETE FROM showtimes
WHERE movie_id = 3;

DELETE FROM movies
WHERE id = 3;


