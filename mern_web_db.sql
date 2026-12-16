
CREATE DATABASE mern_web_db;
--Query OK, 1 row affected (0.02 sec)
USE mern_web_db;
--Database changed
-- TABLE 1 - DEPARTMENT
CREATE TABLE Department(
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) UNIQUE NOT NULL,
    location varchar(50) NOT NULL   
);
-- Query OK, 0 rows affected (0.12 sec)
-- TABLE 2 -USER

CREATE TABLE User(
    id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE,
    city VARCHAR(50) NOT NULL,
    role ENUM('ADMIN','STAFF') DEFAULT 'STAFF' ,
    is_active BOOLEAN DEFAULT TRUE,
    department_id INT FOREIGN KEY REFERENCES Department(department_id)
    create_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Query OK, 0 rows affected (0.13 sec)
-- Q2 

INSERT INTO Department (department_id,department_name,location)VALUES
(1,'IT','Pune'),
(2,'HR','Mumbai'),
(3,'Finance','Nashik'),
(4,'Marketing','Nagpur'),
(5,'Sales','Kolhapur');

-- Query OK, 5 rows affected (0.01 sec)
-- Records: 5  Duplicates: 0  Warnings: 0






INSERT INTO User (first_name,last_name,email,phone,city,role,department_id)VALUES
('Rahul','Patil','rahul@example',9000000001,'Pune','ADMIN',1),
('Priya','Sharma','priya@example',9000000002,'Mumbai','STAFF',2),
('Amit','Deshmukh','amit@example',9000000003,'Pune','STAFF',1),
('Sneha','joshi','sneha@example',9000000004,'Nashik','STAFF',3),
('Rohan','Shinde','rohan@example',9000000005,'Mumbai','ADMIN',2),
('Neha','Pawar','neha@example',9000000006,'Pune','STAFF',1),
('Akash','Kadam','akash@example',9000000007,'Nagpur','STAFF',4),
('Pooja','Jadhav','pooja@example',9000000008,'Kolhapur','STAFF',5),
('Aditya','More','aditya@example',9000000009,'Pune','STAFF',1),
('Sakshi','Kulkarni','sakshi@example',9000000010,'Mumbai','ADMIN',2);

-- Query OK, 10 rows affected (0.05 sec)
-- Records: 10  Duplicates: 0  Warnings: 0


--Q3. Display all records from both the users and departments tables.

-- SELECT * FROM USER;
-- +----+------------+-----------+----------------+------------+----------+-------+-----------+---------------+---------------------+
-- | id | first_name | last_name | email          | phone      | city     | role  | is_active | department_id | created_at          |
-- +----+------------+-----------+----------------+------------+----------+-------+-----------+---------------+---------------------+
-- |  1 | Rahul      | Patil     | rahul@example  | 9000000001 | Pune     | ADMIN |         1 |             1 | 2026-12-16 12:25:05 |
-- |  2 | Priya      | Sharma    | priya@example  | 9000000002 | Mumbai   | STAFF |         1 |             2 | 2026-12-16 12:25:05 |
-- |  3 | Amit       | Deshmukh  | amit@example   | 9000000003 | Pune     | STAFF |         1 |             1 | 2026-12-16 12:25:05 |
-- |  4 | Sneha      | joshi     | sneha@example  | 9000000004 | Nashik   | STAFF |         1 |             3 | 2026-12-16 12:25:05 |
-- |  5 | Rohan      | Shinde    | rohan@example  | 9000000005 | Mumbai   | ADMIN |         1 |             2 | 2026-12-16 12:25:05 |
-- |  6 | Neha       | Pawar     | neha@example   | 9000000006 | Pune     | STAFF |         1 |             1 | 2026-12-16 12:25:05 |
-- |  7 | Akash      | Kadam     | akash@example  | 9000000007 | Nagpur   | STAFF |         1 |             4 | 2026-12-16 12:25:05 |
-- |  8 | Pooja      | Jadhav    | pooja@example  | 9000000008 | Kolhapur | STAFF |         1 |             5 | 2026-12-16 12:25:05 |
-- |  9 | Aditya     | More      | aditya@example | 9000000009 | Pune     | STAFF |         1 |             1 | 2026-12-16 12:25:05 |
-- | 10 | Sakshi     | Kulkarni  | sakshi@example | 9000000010 | Mumbai   | ADMIN |         1 |             2 | 2026-12-16 12:25:05 |
-- +----+------------+-----------+----------------+------------+----------+-------+-----------+---------------+---------------------+
-- 10 rows in set (0.00 sec)


 SELECT * FROM DEPARTMENT;
-- +---------------+-----------------+----------+
-- | department_id | department_name | location |
-- +---------------+-----------------+----------+
-- |             1 | IT              | Pune     |
-- |             2 | HE              | Mumbai   |
-- |             3 | Finance         | Nashik   |
-- |             4 | Marketing       | Nagpur   |
-- |             5 | Sales           | Kolhapur |
-- +---------------+-----------------+----------+
-- 5 rows in set (0.00 sec)


--Q4. Display only the first name, last name, email and phone number of all users.

SELECT first_name, last_name, email, phone FROM User;
-- +------------+-----------+----------------+------------+
-- | first_name | last_name | email          | phone      |
-- +------------+-----------+----------------+------------+
-- | Rahul      | Patil     | rahul@example  | 9000000001 |
-- | Priya      | Sharma    | priya@example  | 9000000002 |
-- | Amit       | Deshmukh  | amit@example   | 9000000003 |
-- | Sneha      | joshi     | sneha@example  | 9000000004 |
-- | Rohan      | Shinde    | rohan@example  | 9000000005 |
-- | Neha       | Pawar     | neha@example   | 9000000006 |
-- | Akash      | Kadam     | akash@example  | 9000000007 |
-- | Pooja      | Jadhav    | pooja@example  | 9000000008 |
-- | Aditya     | More      | aditya@example | 9000000009 |
-- | Sakshi     | Kulkarni  | sakshi@example | 9000000010 |
-- +------------+-----------+----------------+------------+
-- 10 rows in set (0.00 sec)

--Q5. Display all users belonging to Pune.

-- SELECT * FROM User WHERE city='Pune';

-- +----+------------+-----------+----------------+------------+------+-------+-----------+---------------+---------------------+
-- | id | first_name | last_name | email          | phone      | city | role  | is_active | department_id | created_at          |
-- +----+------------+-----------+----------------+------------+------+-------+-----------+---------------+---------------------+
-- |  1 | Rahul      | Patil     | rahul@example  | 9000000001 | Pune | ADMIN |         1 |             1 | 2026-12-16 12:25:05 |
-- |  3 | Amit       | Deshmukh  | amit@example   | 9000000003 | Pune | STAFF |         1 |             1 | 2026-12-16 12:25:05 |
-- |  6 | Neha       | Pawar     | neha@example   | 9000000006 | Pune | STAFF |         1 |             1 | 2026-12-16 12:25:05 |
-- |  9 | Aditya     | More      | aditya@example | 9000000009 | Pune | STAFF |         1 |             1 | 2026-12-16 12:25:05 |
-- +----+------------+-----------+----------------+------------+------+-------+-----------+---------------+---------------------+
-- 4 rows in set (0.00 sec)


--Q6. Display all active STAFF members belonging to Pune.

SELECT * FROM User WHERE city='Pune' AND role='STAFF'AND is_active=1;

-- +----+------------+-----------+----------------+------------+------+-------+-----------+---------------+---------------------+
-- | id | first_name | last_name | email          | phone      | city | role  | is_active | department_id | created_at          |
-- +----+------------+-----------+----------------+------------+------+-------+-----------+---------------+---------------------+
-- |  3 | Amit       | Deshmukh  | amit@example   | 9000000003 | Pune | STAFF |         1 |             1 | 2026-12-16 12:25:05 |
-- |  6 | Neha       | Pawar     | neha@example   | 9000000006 | Pune | STAFF |         1 |             1 | 2026-12-16 12:25:05 |
-- |  9 | Aditya     | More      | aditya@example | 9000000009 | Pune | STAFF |         1 |             1 | 2026-12-16 12:25:05 |
-- +----+------------+-----------+----------------+------------+------+-------+-----------+---------------+---------------------+
-- 3 rows in set (0.00 sec)


--Q7. Display all users belonging to either Mumbai or Nashik.

 SELECT * FROM User WHERE city IN ('Mumbai','Nashik');
-- +----+------------+-----------+----------------+------------+--------+-------+-----------+---------------+---------------------+
-- | id | first_name | last_name | email          | phone      | city   | role  | is_active | department_id | created_at          |
-- +----+------------+-----------+----------------+------------+--------+-------+-----------+---------------+---------------------+
-- |  2 | Priya      | Sharma    | priya@example  | 9000000002 | Mumbai | STAFF |         1 |             2 | 2026-12-16 12:25:05 |
-- |  4 | Sneha      | joshi     | sneha@example  | 9000000004 | Nashik | STAFF |         1 |             3 | 2026-12-16 12:25:05 |
-- |  5 | Rohan      | Shinde    | rohan@example  | 9000000005 | Mumbai | ADMIN |         1 |             2 | 2026-12-16 12:25:05 |
-- | 10 | Sakshi     | Kulkarni  | sakshi@example | 9000000010 | Mumbai | ADMIN |         1 |             2 | 2026-12-16 12:25:05 |
-- +----+------------+-----------+----------------+------------+--------+-------+-----------+---------------+---------------------+
-- 4 rows in set (0.00 sec)

--Q8. Display all users in ascending order of their first name.

SELECT  first_name FROM User ORDER BY first_name ASC;

-- +------------+
-- | first_name |
-- +------------+
-- | Aditya     |
-- | Akash      |
-- | Amit       |
-- | Neha       |
-- | Pooja      |
-- | Priya      |
-- | Rahul      |
-- | Rohan      |
-- | Sakshi     |
-- | Sneha      |
-- +------------+
-- 10 rows in set (0.00 sec)


--Q9. Display the five most recently added users based on their ID.

SELECT * FROM User ORDER BY id DESC LIMIT 5;

-- mysql> SELECT * FROM User ORDER BY id DESC LIMIT 5;
-- +----+------------+-----------+----------------+------------+----------+-------+-----------+---------------+---------------------+
-- | id | first_name | last_name | email          | phone      | city     | role  | is_active | department_id | created_at          |
-- +----+------------+-----------+----------------+------------+----------+-------+-----------+---------------+---------------------+
-- | 10 | Sakshi     | Kulkarni  | sakshi@example | 9000000010 | Mumbai   | ADMIN |         1 |             2 | 2026-12-16 12:25:05 |
-- |  9 | Aditya     | More      | aditya@example | 9000000009 | Pune     | STAFF |         1 |             1 | 2026-12-16 12:25:05 |
-- |  8 | Pooja      | Jadhav    | pooja@example  | 9000000008 | Kolhapur | STAFF |         1 |             5 | 2026-12-16 12:25:05 |
-- |  7 | Akash      | Kadam     | akash@example  | 9000000007 | Nagpur   | STAFF |         1 |             4 | 2026-12-16 12:25:05 |
-- |  6 | Neha       | Pawar     | neha@example   | 9000000006 | Pune     | STAFF |         1 |             1 | 2026-12-16 12:25:05 |
-- +----+------------+-----------+----------------+------------+----------+-------+-----------+---------------+---------------------+
-- 5 rows in set (0.00 sec)


--Q10. Display the first name, last name and department name of all users along with their respective departments.

SELECT u.first_name, u.last_name, d.department_name
FROM User u
JOIN Department d ON u.department_id = d.department_id;

-- +------------+-----------+-----------------+
-- | first_name | last_name | department_name |
-- +------------+-----------+-----------------+
-- | Sneha      | joshi     | Finance         |
-- | Priya      | Sharma    | HR              |
-- | Rohan      | Shinde    | HR              |
-- | Sakshi     | Kulkarni  | HR              |
-- | Rahul      | Patil     | IT              |
-- | Amit       | Deshmukh  | IT              |
-- | Neha       | Pawar     | IT              |
-- | Aditya     | More      | IT              |
-- | Akash      | Kadam     | Marketing       |
-- | Pooja      | Jadhav    | Sales           |
-- +------------+-----------+-----------------+
-- 10 rows in set (0.00 sec)


--Q11. Display the first name, last name and email of all users working in the IT department.

SELECT u.first_name,u.last_name,u.email
FROM User u
JOIN Department d ON u.department_id = d.department_id
WHERE d.department_name='IT';

-- +------------+-----------+----------------+
-- | first_name | last_name | email          |
-- +------------+-----------+----------------+
-- | Rahul      | Patil     | rahul@example  |
-- | Amit       | Deshmukh  | amit@example   |
-- | Neha       | Pawar     | neha@example   |
-- | Aditya     | More      | aditya@example |
-- +------------+-----------+----------------+
-- 4 rows in set (0.00 sec)

--Q12. Display the first name, last name and department location of all users working in departments located in Mumbai

SELECT u.first_name,u.last_name,d.location
FROM User u
JOIN Department d ON u.department_id = d.department_id
WHERE d.location='Mumbai';

-- +------------+-----------+----------+
-- | first_name | last_name | location |
-- +------------+-----------+----------+
-- | Priya      | Sharma    | Mumbai   |
-- | Rohan      | Shinde    | Mumbai   |
-- | Sakshi     | Kulkarni  | Mumbai   |
-- +------------+-----------+----------+
-- 3 rows in set (0.00 sec)


--Q13. Display the first name, last name and department name of all users having the ADMIN role along with their respective departments.

SELECT u.first_name,u.last_name,d.department_name
FROM User u
JOIN Department d ON u.department_id = d.department_id
WHERE u.role='ADMIN';

-- +------------+-----------+-----------------+
-- | first_name | last_name | department_name |
-- +------------+-----------+-----------------+
-- | Rohan      | Shinde    | HR              |
-- | Sakshi     | Kulkarni  | HR              |
-- | Rahul      | Patil     | IT              |
-- +------------+-----------+-----------------+
-- 3 rows in set (0.00 sec)

--Q14. Display the first name, last name, user city and department name of all users belonging to Pune

SELECT u.first_name,u.last_name,u.city,d.department_name
FROM User u
JOIN Department d ON u.department_id = d.department_id
WHERE u.city='Pune';


-- +------------+-----------+------+-----------------+
-- | first_name | last_name | city | department_name |
-- +------------+-----------+------+-----------------+
-- | Rahul      | Patil     | Pune | IT              |
-- | Amit       | Deshmukh  | Pune | IT              |
-- | Neha       | Pawar     | Pune | IT              |
-- | Aditya     | More      | Pune | IT              |
-- +------------+-----------+------+-----------------+
-- 4 rows in set (0.00 sec)

--Q15. Display all users along with their department names, sorted alphabetically by department name.

SELECT u.first_name,u.last_name,d.department_name
FROM User u
JOIN Department d ON u.department_id = d.department_id
ORDER BY d.department_name ASC; 


-- +------------+-----------+-----------------+
-- | first_name | last_name | department_name |
-- +------------+-----------+-----------------+
-- | Sneha      | joshi     | Finance         |
-- | Priya      | Sharma    | HR              |
-- | Rohan      | Shinde    | HR              |
-- | Sakshi     | Kulkarni  | HR              |
-- | Rahul      | Patil     | IT              |
-- | Amit       | Deshmukh  | IT              |
-- | Neha       | Pawar     | IT              |
-- | Aditya     | More      | IT              |
-- | Akash      | Kadam     | Marketing       |
-- | Pooja      | Jadhav    | Sales           |
-- +------------+-----------+-----------------+
-- 10 rows in set (0.00 sec)

