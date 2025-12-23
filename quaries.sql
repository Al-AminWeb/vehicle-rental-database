CREATE TABLE users
(
    user_id  serial PRIMARY KEY,
    name     varchar(50),
    email    varchar(100) UNIQUE,
    password varchar(50),
    phone    varchar(15),
    role     varchar(20)
);

CREATE TABLE vehicles
(
    vehicle_id          INT PRIMARY KEY,
    name                VARCHAR(50),
    type                VARCHAR(20),
    model               INT,
    registration_number VARCHAR(20) UNIQUE,
    rental_price        DECIMAL(10, 2),
    status              VARCHAR(20)
);

CREATE TABLE bookings
(
    booking_id INT PRIMARY KEY,
    user_id    INT,
    vehicle_id INT,
    start_date DATE,
    end_date   DATE,
    status     VARCHAR(20),
    total_cost DECIMAL(10, 2),
    FOREIGN KEY (user_id) REFERENCES users (user_id),
    FOREIGN KEY (vehicle_id) REFERENCES vehicles (vehicle_id)
);

INSERT INTO users (user_id, name, email, password, phone, role)
VALUES (1, 'Alice', 'alice@example.com', '123456', '1234567890', 'Customer'),
       (2, 'Bob', 'bob@example.com', '654321', '0987654321', 'Admin'),
       (3, 'Charlie', 'charlie@example.com', '789012', '1122334455', 'Customer');

INSERT INTO vehicles (vehicle_id, name, type, model, registration_number, rental_price, status)
VALUES (1, 'Toyota Corolla', 'car', 2022, 'ABC-123', 50, 'available'),
       (2, 'Honda Civic', 'car', 2021, 'DEF-456', 60, 'rented'),
       (3, 'Yamaha R15', 'bike', 2023, 'GHI-789', 30, 'available'),
       (4, 'Ford F-150', 'truck', 2020, 'JKL-012', 100, 'maintenance');

INSERT INTO bookings (booking_id, user_id, vehicle_id, start_date, end_date, status, total_cost)
VALUES (1, 1, 2, '2024-10-01', '2024-10-05', 'completed', 240),
       (2, 1, 2, '2024-11-01', '2024-11-03', 'completed', 120),
       (3, 3, 2, '2024-12-01', '2024-12-02', 'confirmed', 60),
       (4, 1, 1, '2024-12-10', '2024-12-12', 'pending', 100);

select bookings.booking_id,
       users.name    as customer_name,
       vehicles.name as vehicle_name,
       bookings.start_date,
       bookings.end_date,
       bookings.status
from bookings
         inner join users on users.user_id = bookings.user_id
         inner join vehicles on vehicles.vehicle_id = bookings.vehicle_id;

select vehicle_id, name, type, model, registration_number, rental_price, status
from vehicles
where not exists(select 1
                 from bookings
                 where bookings.vehicle_id = vehicles.vehicle_id);

select vehicle_id, name, type, model, registration_number, rental_price, status  from vehicles
where vehicles.type = 'car';

select vehicle_id
from bookings
group by vehicle_id
having count(bookings.vehicle_id) > 2;