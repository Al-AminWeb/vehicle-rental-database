Below is a **clean, professional `README.md`** that matches your **submission.md requirements** and accurately documents **your SQL project and queries**. You can copy-paste this directly into your repository.

---

# 🚗 Vehicle Rental Management System (SQL Project)

## 📌 Project Overview

This project represents a **Vehicle Rental Management System** designed using **PostgreSQL SQL**.
It demonstrates core database concepts including **table creation, relationships, data insertion, joins, filtering, grouping, and subqueries**.

The system manages:

* Users (customers and admin)
* Vehicles (cars, bikes, trucks)
* Bookings (vehicle rental records)

---

## 🧱 Database Schema

### 1️⃣ Users Table

Stores system users such as **customers** and **admins**.

| Column   | Description                |
| -------- | -------------------------- |
| user_id  | Primary key                |
| name     | User name                  |
| email    | Unique email               |
| password | User password              |
| phone    | Phone number               |
| role     | User role (Customer/Admin) |

---

### 2️⃣ Vehicles Table

Stores information about rentable vehicles.

| Column              | Description                      |
| ------------------- | -------------------------------- |
| vehicle_id          | Primary key                      |
| name                | Vehicle name                     |
| type                | Car / Bike / Truck               |
| model               | Model year                       |
| registration_number | Unique registration              |
| rental_price        | Price per day                    |
| status              | Available / Rented / Maintenance |

---

### 3️⃣ Bookings Table

Stores vehicle rental transactions.

| Column     | Description                     |
| ---------- | ------------------------------- |
| booking_id | Primary key                     |
| user_id    | Foreign key → users             |
| vehicle_id | Foreign key → vehicles          |
| start_date | Rental start                    |
| end_date   | Rental end                      |
| status     | Pending / Confirmed / Completed |
| total_cost | Total rental cost               |

---

## 🔗 Relationships

* **One User → Many Bookings**
* **One Vehicle → Many Bookings**
* Foreign keys enforce **referential integrity**

---

## 📊 SQL Queries Implemented

### ✅ 1. Create Tables

* Users
* Vehicles
* Bookings (with foreign key constraints)

---

### ✅ 2. Insert Sample Data

* 3 users
* 4 vehicles
* 4 bookings

---

### ✅ 3. Booking Details (INNER JOIN)

Retrieve booking details with **customer name and vehicle name**.

```sql
SELECT bookings.booking_id,
       users.name AS customer_name,
       vehicles.name AS vehicle_name,
       bookings.start_date,
       bookings.end_date,
       bookings.status
FROM bookings
INNER JOIN users ON users.user_id = bookings.user_id
INNER JOIN vehicles ON vehicles.vehicle_id = bookings.vehicle_id;
```

---

### ✅ 4. Available Vehicles (NOT EXISTS)

Find vehicles that have **never been booked**.

```sql
SELECT vehicle_id, name, type, model, registration_number, rental_price, status
FROM vehicles
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings
    WHERE bookings.vehicle_id = vehicles.vehicle_id
);
```

---

### ✅ 5. Filter Vehicles by Type

Retrieve all vehicles of type **car**.

```sql
SELECT vehicle_id, name, type, model, registration_number, rental_price, status
FROM vehicles
WHERE type = 'car';
```

---

### ✅ 6. Vehicles Booked More Than Twice (GROUP BY + HAVING)

Identify frequently booked vehicles.

```sql
SELECT vehicle_id
FROM bookings
GROUP BY vehicle_id
HAVING COUNT(vehicle_id) > 2;
```

---

