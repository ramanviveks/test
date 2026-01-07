create database GalaxyBooksDB;

use GalaxyBooksDB;

create table Books
(book_id int primary key auto_increment,
title varchar(20) not null,
author varchar(20),
price decimal check (price>0), 
category varchar(20) check (category in ("Fiction","Non-Fiction","Sci-Fi","Biography")),
published_year int);

create table customers
(customer_id int primary key auto_increment,
name varchar(20) not null,
email varchar(30) unique,
registration_date date default(curdate()));

INSERT INTO Books (book_id, title, author, price, category, published_year) VALUES
(1, 'The Horizon', 'A. Miller', 350.50, 'Fiction', 2018),
(2, 'Space Trails', 'L. Carter', 499.99, 'Sci-Fi', 2021),
(3, 'Life of Tesla', 'J. Morgan', 299.00, 'Biography', 2015),
(4, 'Mind Matters', 'K. Adams', 199.75, 'Non-Fiction', 2020),
(5, 'Galaxy Wars', 'S. Daniels', 450.00, 'Sci-Fi', 2022);

INSERT INTO customers (customer_id, name, email) VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com'),
(2, 'Anita Verma', 'anita@yahoo.com'),
(3, 'Vikram Rao', 'vikram123@outlook.com');

 update Books set price = price*1.1 where category='Sci-Fi';
 
update customers set email='anita_verma@yahoo.com' where customer_id=2;

select * from Books where published_year>2000;

select category,count(book_id) from Books group by category;


