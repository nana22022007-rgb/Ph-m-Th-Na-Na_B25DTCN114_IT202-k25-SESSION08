DROP DATABASE IF exists ontap;
CREATE DATABASE ontap;
USE ontap;

CREATE TABLE Customers (
	customer_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    license_no VARCHAR(20) UNIQUE,
    phone VARCHAR(15) NOT NULL,
    address VARCHAR(200) 
);

CREATE TABLE Staffs(
	staff_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    branch VARCHAR(50) NOT NULL,
    salary_base DECIMAL(15,2) CHECK (salary_base >=0),
    performance_score DECIMAL(3,2) DEFAULT 0
);

CREATE TABLE Rentals (
	rental_id INT PRIMARY KEY auto_increment,
    customer_id VARCHAR(10),
    staff_id VARCHAR(10),
    rental_date timestamp not null,
    return_date timestamp not null,
    status enum('Booked', 'PickedUp', 'Returned', 'Cancelled'),
    foreign key (customer_id) references customers(customer_id),
    foreign key (staff_id) references staffs(staff_id)
);

CREATE TABLE Payments (
	payment_id INT PRIMARY KEY auto_increment,
    rental_id INT,
    payment_method VARCHAR(50) NOT NULL,
    payment_date TIMESTAMP DEFAULT current_timestamp,
    amount DECIMAL(15, 2) CHECK (amount>= 0),
    foreign key (rental_id) references rentals(rental_id)
);

INSERT INTO Customers (customer_id, full_name, license_no, phone, address) VALUES
('C001', 'Nguyen Van A', '201234567', '0901234567', '123 Le Loi, TP.HCM'),
('C002', 'Tran Thi B', null, '0912345678', '456 Nguyen Hue, Da Nang'),
('C003', 'Le Van C', '201998877', '0923456789', '789 Tran Hung Dao, Hanoi'),
('C004', 'Pham Minh D', '201112233', '0934567890', '101 Vo Van Kiet, Can Tho'),
('C005', 'Hoang Thanh E', '201556677', '0945678901', '202 Hai Ba Trung, Hue');

INSERT INTO Staffs (staff_id, full_name, branch, salary_base, performance_score) VALUES
('S001', 'Dang Van NV1', 'Quận 1', 15000000, 4.5),
('S002', 'Nguyen Thi NV2', 'Quận 3', 12000000, 3.8),
('S003', 'Bui Minh NV3', 'Da Nang', 14000000, 4.2),
('S004', 'Vu Hoang NV4', 'Hanoi', 16000000, 4.9),
('S005', 'Tran Van NV5', 'Hanoi', 13500000, 3.5);


INSERT INTO Rentals (customer_id, staff_id, rental_date, return_date, status) VALUES
('C001', 'S001', '2025-01-01 08:00:00', '2025-01-05 17:00:00', 'Returned'),
('C002', 'S002', '2025-02-10 09:00:00', '2025-02-12 09:00:00', 'Returned'),
('C003', 'S001', '2025-03-01 10:30:00', '2025-03-05 10:30:00', 'PickedUp'),
('C004', 'S003', '2025-03-15 14:00:00', '2025-03-20 14:00:00', 'Booked'),
('C005', 'S004', '2025-03-20 07:00:00', '2025-03-21 07:00:00', 'Cancelled');


INSERT INTO Payments (rental_id, payment_method, payment_date, amount) VALUES
(1, 'Credit Card', '2025-01-05 17:30:00', 5000000),
(2, 'Cash', '2025-02-12 09:15:00', 2500000),
(3, 'E-Wallet', '2025-03-01 10:45:00', 4000000),
(4, 'Bank Transfer', '2025-03-14 15:00:00', 6000000),
(5, 'Credit Card', '2025-03-19 10:00:00', 500000);

UPDATE Customers
SET address = "Lien Chieu, Da Nang"
WHERE customer_id = "C003";

UPDATE staffs
SET salary_base = salary_base *1.1, performance_score = 4.8
WHERE staff_id = "S002";

DELETE FROM rentals 
where status = "Cancelled" and rental_date < "2024-01-01";

alter table Customers 
modify address varchar(200) default "Unknown";

alter table staffs
add column email varchar(100);

update payments 
set amount = amount * 0.95
where payment_method = "cash";

create table Staff_Backup like staffs;
insert into Staff_Backup select * from staffs;

alter table Rentals 
add constraint chk_date Check (return_date >=rental_date);

select * from staffs 
where performance_score >= 4.0 and branch = "Hanoi";

select * from customers 
where full_name like "%Hoang%" and phone is not null;

select rental_id, rental_date,status from rentals
order by rental_date desc;

select * from Payments
where payment_method = "Credit Card"
order by payment_date desc
limit 3;

select staff_id, full_name from Staffs
limit 2 offset 3;

select * from Payments
where amount between 1000000  and 5000000;

select * from Rentals
where rental_date between "2024-10-01" and "2024-10-31";

select distinct branch from staffs ;

select * from staffs
where branch in ("Hanoi","Da Nang");

select * from customers
where license_no is null;

select r.rental_id, c.full_name,s.full_name from Rentals as r
join customers as c
on r.customer_id = c.customer_id
join staffs as s
on r.staff_id = s.staff_id
where status = "PickedUp";

select s.full_name, r.rental_id  from staffs as s
left join Rentals as r 
on s.staff_id  = r.staff_id;

select payment_method, SUM(amount) from Payments
group by payment_method;

select s.full_name, count(r.rental_id) as count  from staffs as s
join Rentals as r 
on s.staff_id  = r.staff_id
group by s.full_name
having count >=2;

select * from Staffs
where salary_base > (select avg(salary_base) from staffs);

select c.full_name, SUM(p.amount) from Customers as c
inner join Rentals as r
on r.customer_id=c.customer_id
inner join Payments as p
on p.rental_id = r.rental_id
where r.status = "Returned"
group by c.full_name;

select p.rental_id,c.full_name,s.full_name,p.payment_method ,p.amount  from Customers as c
join rentals as r
on r.customer_id=c.customer_id
join staffs as s
on s.staff_id=r.staff_id
join payments as p
on p.rental_id = r.rental_id















