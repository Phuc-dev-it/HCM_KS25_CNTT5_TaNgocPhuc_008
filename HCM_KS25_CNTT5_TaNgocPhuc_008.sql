/*tạo data base*/
CREATE DATABASE hackathon_db;
USE hackathon_db;
SET SQL_SAFE_UPDATES = 0;

/*tạo bảng Guests*/
CREATE TABLE Guests(
	guest_iD VARCHAR(5) PRIMARY KEY NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL  UNIQUE
);

/*tạo bảng RoomTypes*/
CREATE TABLE RoomTypes(
	type_id VARCHAR(5) PRIMARY KEY NOT NULL,
    type_name VARCHAR(100) NOT NULL UNIQUE
);

/*tạo bảng Rooms*/
CREATE TABLE Rooms (
    room_id VARCHAR(5) PRIMARY KEY NOT NULL,
    room_name VARCHAR(100) NOT NULL UNIQUE,
    type_id VARCHAR(5) NOT NULL,
    price_per_night DECIMAL(10 , 2 ) NOT NULL,
    capacity INT NOT NULL,
    FOREIGN KEY (type_id) REFERENCES RoomTypes(type_id)
);

/*tạo bảng Reservations*/
CREATE TABLE Reservations(
	reservartion_id INT PRIMARY KEY AUTO_INCREMENT,
    guest_id VARCHAR(5) NOT NULL,
    room_id VARCHAR(5) NOT NULL,
    status VARCHAR(20) NOT NULL	CHECK(status in ('BOOKED','CHECKED-IN','CANCELLED')),
    check_in_date DATE NOT NULL,
    FOREIGN KEY (guest_id) REFERENCES Guests(guest_id),
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id)
);


/*thêm dữ liệu vào bảng Guests*/
INSERT INTO Guests
VALUES 
	('G01','Lê Văn Tám','tam.lv@gmail.com','0901111111'),
    ('G02','Bùi Thị Lan','lan.bt@gmail.com','0902222222'),
    ('G03','Đỗ Hữu Trọng','trong.dh@gmail.com','0903333333'),
    ('G04','Lý Thanh Hà','ha.lt@gmail.com','0904444444'),
    ('G05','Trương Vĩnh Ký','kt.tv@gmail.com','0905555555');
    
/*thêm dữ liệu vào bảng RoomTypes*/
INSERT INTO RoomTypes
VALUES  
	('T01', 'Standard'),
    ('T02', 'Superior'),
    ('T03', 'Deluxe'),
    ('T04', 'Suite');
    
/*thêm dữ liệu vào bảng Rooms*/
INSERT INTO Rooms
VALUES 
	('R01','Phòng 101','T01',500000.00,2),
    ('R02','Phòng 102','T01',500000.00,2),
    ('R03','Phòng 201','T02',800000.00,2),
    ('R04','Phòng 301','T03',1200000.00,3),
    ('R05','Phòng 401','T04',2500000.00,4);
    
    
/*thêm dữ liệu vào bảng Reservations*/
INSERT INTO Reservations
VALUES  
	(1,'G01','R01','BOOKED','2025-10-01'),
    (2,'G02','R03','CHECKED-IN','2025-10-02'),
    (3,'G01','R02','CHECKED-IN','2025-10-03'),
    (4,'G04','R05','CANCELLED','2025-10-04'),
    (5,'G05','R01','BOOKED','2025-10-05');
    
/* Phần 1 câu 3 cập nhật capacity thêm 2 và price_per_night tăng 5% */
UPDATE Rooms
SET capacity = capacity + 2, price_per_night =  price_per_night*1.05
WHERE room_name = 'Phòng 401';
/*Phần 4 câu 2 cập nhật số điện thoại của khách hàng có id là G03*/
UPDATE Guests
SET phone ='0999999999'
WHERE guest_id = 'G03';
/*Phần 1 câu 5 xóa các bảng ghi trong bảng revervations có trạng thái cancelled và có ngày check in trước 2025-10-03*/
DELETE FROM Reservations WHERE status = 'CANCELLED' OR check_in_date < '2025-10-03';

/*Phần 2 câu 6 */
SELECT room_id,room_name,price_per_night
FROM Rooms
WHERE (price_per_night BETWEEN 800000 AND 2000000) AND capacity > 2;
/*Phần 2 câu 7 */
SELECT full_name,email
FROM GUESTS
WHERE full_name LIKE('Lê%');
/*Phần 2 câu 8*/
SELECT reservartion_id, guest_id,check_in_date
FROM Reservations
ORDER BY check_in_date DESC;
/*Phần 2 câu 9 */
SELECT *
FROM Rooms
ORDER BY price_per_night DESC
LIMIT 3;
/*Phần 2 câu 10 */
SELECT room_name,capacity
FROM ROOMS
LIMIT 3 OFFSET 2;

/*Phần 3 câu 11 */
SELECT rst.reservartion_id, g.full_name, r.room_name, rst.check_in_date
FROM Reservations rst
JOIN Guests g ON g.guest_id = rst.guest_id
JOIN Rooms r ON r.room_id = rst.room_id
WHERE status ='BOOKED';

/*Phần 3 câu 12 */
SELECT rt.type_name,r.room_name
FROM RoomTypes rt 
INNER JOIN Rooms r ON rt.type_id = r.type_id;

/*Phần 3 câu 15 */
SELECT room_id, room_name,price_per_night
FROM Rooms
WHERE price_per_night < (SELECT AVG(price_per_night) FROM Rooms);

/*Phần 3 câu 16 */
SELECT g.full_name , g.phone
FROM Guests g
JOIN Reservations rst ON g.guest_id = rst.guest_id
WHERE room_id = 'R01';









