create database library_database;

use library_database;
create table books 
(book_id int primary key,
title varchar(100),
author varchar(50),
genre varchar(30),
publication_year year,
price decimal(10,2),
stock int);

INSERT INTO books (book_id, title, author, genre, publication_year, price, stock) VALUES
(101, 'Cosmic Adventure', 'John Steller', 'Science Fiction', 2005, 25.90, 8),
(102, 'Dreams of Tomorrow', 'Jane Bright', 'Science Fiction', 2002, 19.90, 10),
(103, 'The Silent Woods', 'Karan Bhatia', 'Horror', 1998, 15.50, 3),
(104, 'Magic Kingdoms', 'Julia Verma', 'Fantasy', 2010, 35.00, 6),
(105, 'Dark Night Tales', 'Rahul Sen', 'Horror', 2007, 22.00, 12),
(106, 'Journey to Mars', 'James Carter', 'Science Fiction', 2021, 45.00, 7),
(107, 'Forgotten Realms', 'Aarav Mehta', 'Fantasy', 1995, 12.75, 14),
(108, 'Ocean Adventures', 'Jason Lee', 'Adventure', 2008, 18.00, 5),
(109, 'Adventure of Time', 'Jill Raymond', 'Fantasy', 2003, 27.50, 9),
(110, 'Galactic Discovery', 'Arun Dev', 'Science Fiction', 1999, 55.00, 4),
(111, 'History of Space', 'Joseph Kumar', 'Non-Fiction', 2001, 30.00, 11),
(112, 'Science of Stars', 'John Maxwell', 'Science', 2015, 60.00, 2),
(113, 'Forest Adventure', 'Manoj Rao', 'Fantasy', 1992, 10.00, 13),
(114, 'Alien World', 'Jerome Blake', 'Science Fiction', 2004, 22.50, 16),
(115, 'Horror House', 'Vikrant Singh', 'Horror', 2012, 42.00, 1);

-- Published after the year 2000 (PublicationYear > 2000)

select * from books 
where publication_year>2000;

-- With a price greater than $20 (Price > 20)
select * from books where price>20;

-- Belonging to the "Science Fiction" or "Fantasy" genre (Genre).
select * from books where genre in ('Science Fiction','Fantasy');

-- Write a query to find all books that:
--    Are not in the "Horror" genre
select * from books where genre not like 'Horror';

--    Have more than 5 copies in stock.
select * from books where stock>5;

-- Write a query to find books with titles:

-- Containing the word "Adventure" anywhere in the title (Title LIKE '%Adventure%').
select * from books where title like '%Adventure%';

-- Written by authors whose names start with the letter "J" (Author LIKE 'J%').
select * from books where author like 'J%';

-- Write a query to find all books:

-- Published between 1990 and 2010 (PublicationYear BETWEEN 1990 AND 2010).
select * from books where publication_year between 1990 and 2010;

-- Priced between $10 and $50 (Price BETWEEN 10 AND 50).
select * from books where price between 10 and 50;

-- Write a query that combines all the above conditions to find books that:

-- Are published after the year 2000 and belong to the "Science Fiction" genre.
-- Are not in the "Horror" genre.
-- Have "Adventure" in the title or were written by authors starting with "J".
-- Have a price between $10 and $50 and were published between 1990 and 2010.

select * from books where 
(publication_year > 2000 and genre = 'Science Fiction') and 
(genre != 'Horror') and 
(title like '%Adventure%' or author like 'J%') and 
((price between 10 and 50) and (publication_year between 1990 and 2010));