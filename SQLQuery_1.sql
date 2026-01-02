create database PUBS;


select name from sys.databases


use PUBS

CREATE TABLE publishers (
    pub_id CHAR(4) PRIMARY KEY,
    pub_name VARCHAR(40),
    city VARCHAR(20),
    state CHAR(2),
    country VARCHAR(30)
);

CREATE TABLE pub_info (
    pub_id CHAR(4) PRIMARY KEY,
    logo IMAGE,
    pr_info TEXT,
    FOREIGN KEY (pub_id) REFERENCES publishers(pub_id)
);

CREATE TABLE authors (
    au_id VARCHAR(11) PRIMARY KEY,
    au_lname VARCHAR(40),
    au_fname VARCHAR(20),
    phone CHAR(12),
    address VARCHAR(40),
    city VARCHAR(20),
    state CHAR(2),
    zip CHAR(5),
    contract BIT
);

CREATE TABLE titles (
    title_id VARCHAR(6) PRIMARY KEY,
    title VARCHAR(80),
    type CHAR(12),
    pub_id CHAR(4),
    price MONEY,
    advance MONEY,
    royalty INT,
    ytd_sales INT,
    notes VARCHAR(200),
    pubdate DATETIME,
    FOREIGN KEY (pub_id) REFERENCES publishers(pub_id)
);

CREATE TABLE titleauthor (
    au_id VARCHAR(11),
    title_id VARCHAR(6),
    au_ord TINYINT,
    royaltyper INT,
    PRIMARY KEY (au_id, title_id),
    FOREIGN KEY (au_id) REFERENCES authors(au_id),
    FOREIGN KEY (title_id) REFERENCES titles(title_id)
);

CREATE TABLE roysched (
    title_id VARCHAR(6),
    lorange INT,
    hirange INT,
    royalty INT,
    FOREIGN KEY (title_id) REFERENCES titles(title_id)
);

CREATE TABLE stores (
    stor_id CHAR(4) PRIMARY KEY,
    stor_name VARCHAR(40),
    stor_address VARCHAR(40),
    city VARCHAR(20),
    state CHAR(2),
    zip CHAR(5)
);

CREATE TABLE discounts (
    discounttype VARCHAR(40),
    stor_id CHAR(4),
    lowqty SMALLINT,
    highqty SMALLINT,
    discount DECIMAL(4,2),
    FOREIGN KEY (stor_id) REFERENCES stores(stor_id)
);


CREATE TABLE sales (
    stor_id CHAR(4),
    ord_num VARCHAR(20),
    ord_date DATETIME,
    qty SMALLINT,
    payterms VARCHAR(12),
    title_id VARCHAR(6),
    FOREIGN KEY (stor_id) REFERENCES stores(stor_id),
    FOREIGN KEY (title_id) REFERENCES titles(title_id)
);





CREATE TABLE jobs (
    job_id SMALLINT PRIMARY KEY,
    job_desc VARCHAR(50),
    min_lvl TINYINT,
    max_lvl TINYINT
);

CREATE TABLE employee (
    emp_id CHAR(9) PRIMARY KEY,
    fname VARCHAR(20),
    minit CHAR(1),
    lname VARCHAR(30),
    job_id SMALLINT,
    job_lvl TINYINT,
    pub_id CHAR(4),
    hire_date DATETIME,
    FOREIGN KEY (job_id) REFERENCES jobs(job_id),
    FOREIGN KEY (pub_id) REFERENCES publishers(pub_id)
);

select name from sys.tables

INSERT INTO publishers (pub_id, pub_name, city, state, country)
VALUES
('0736','New Moon Books','Boston','MA','USA'),
('0877','Binnet & Hardley','Washington','DC','USA'),
('1389','Algodata Infosystems','Berkeley','CA','USA'),
('9999','Global Prints','London',NULL,'UK');


INSERT INTO titles
(title_id, title, type, pub_id, price, royalty, ytd_sales, pubdate)
VALUES
('BU1111','Business Basics','business','0736',20,15,12000,'2010-05-12'),
('PS2222','Psychology Secrets','psychology','0736',18,18,6000,'2012-03-10'),
('UN3333','Undecided Minds','undecided','0877',12,10,4000,'2015-07-21'),
('MC2222','Modern Science','business','0877',25,25,15000,'1991-11-15'),
('ST4444','Stars and Space','science','1389',NULL,12,18000,'2021-02-10'),
('US5555','Unknown Stories',NULL,'9999',5,5,8000,'2023-01-01');

INSERT INTO authors
(au_id, au_fname, au_lname, city, state)
VALUES
('A1','Sam','Smith','Menlo Park','CA'),
('A2','Sara','Jones','Menlo Park','CA'),
('A3','Dean','Brown','Boston','MA'),
('A4','Steven','King','Seattle','WA'),
('A5','Sophia','White','Boston','MA');

INSERT INTO titleauthor
(au_id, title_id, au_ord, royaltyper)
VALUES
('A1','BU1111',1,60),
('A2','BU1111',2,40),
('A1','PS2222',1,100),
('A3','UN3333',1,100),
('A4','MC2222',1,100),
('A5','ST4444',1,100),
('A1','US5555',1,100);
  

ALTER TABLE titles ADD tax_rate DECIMAL(5,2);
UPDATE titles SET tax_rate = 12;

SELECT title FROM titles
WHERE title LIKE '%s' OR title LIKE '%t';

SELECT title, type FROM titles
WHERE type IN ('business','psychology','undecided');

SELECT title FROM titles
WHERE ytd_sales > 5000 AND royalty < 20;

SELECT title, ytd_sales FROM titles
WHERE pub_id = '0736'
ORDER BY ytd_sales;

SELECT MAX(royalty) - MIN(royalty) AS royalty_difference
FROM titles
WHERE pub_id = '0877';


SELECT au_id, COUNT(title_id) AS book_count
FROM titleauthor
GROUP BY au_id;

SELECT title_id, COUNT(au_id) AS author_count
FROM titleauthor
GROUP BY title_id;

SELECT AVG(royaltyper) AS avg_royalty
FROM titleauthor
WHERE au_ord = 1;

SELECT title, price FROM titles
WHERE ytd_sales BETWEEN 10000 AND 20000
ORDER BY price;

SELECT COUNT(*) FROM authors
WHERE city = 'Menlo Park';


SELECT state, COUNT(*) AS author_count
FROM authors
GROUP BY state
ORDER BY state;

SELECT state, COUNT(*) 
FROM authors
WHERE au_fname LIKE 'S%'
GROUP BY state
HAVING COUNT(*) > 2;

SELECT REPLACE(REPLACE(title,' ','.'),'-','*') as modified_title FROM titles;

SELECT REPLACE(title,' ','') FROM titles;

SELECT LEFT(title, CHARINDEX(' ', title+' ')-1) AS first_word
FROM titles;

SELECT MONTH(pubdate) AS pub_month, COUNT(*) 
FROM titles
GROUP BY MONTH(pubdate);

SELECT t.title, p.pub_name
FROM titles t
JOIN publishers p ON t.pub_id = p.pub_id
WHERE p.country = 'USA';


SELECT p.pub_name, AVG(t.price) AS avg_price
FROM titles t
JOIN publishers p ON t.pub_id = p.pub_id
GROUP BY p.pub_name;

SELECT a.city, COUNT(ta.title_id) AS book_count
FROM authors a
JOIN titleauthor ta ON a.au_id = ta.au_id
GROUP BY a.city;


SELECT a.au_fname, t.title
FROM authors a
LEFT JOIN titleauthor ta ON a.au_id = ta.au_id
LEFT JOIN titles t ON ta.title_id = t.title_id;

SELECT t.title, p.pub_name, a.au_fname
FROM titles t
JOIN publishers p ON t.pub_id = p.pub_id
JOIN titleauthor ta ON t.title_id = ta.title_id AND ta.au_ord = 1
JOIN authors a ON ta.au_id = a.au_id;

SELECT p.city, MAX(t.price)
FROM titles t
JOIN publishers p ON t.pub_id = p.pub_id
GROUP BY p.city;

SELECT DISTINCT t.title
FROM titles t
JOIN titleauthor ta ON t.title_id = ta.title_id
JOIN authors a ON ta.au_id = a.au_id
WHERE a.city = 'Menlo Park';

SELECT DISTINCT p.pub_name
FROM titles t
JOIN publishers p ON t.pub_id = p.pub_id
WHERE YEAR(t.pubdate) = 1991;

SELECT t.title
FROM titles t
JOIN publishers p ON t.pub_id = p.pub_id
WHERE p.country <> 'USA';

SELECT DISTINCT t.title
FROM titles t
JOIN publishers p ON t.pub_id = p.pub_id
WHERE p.country = 'USA' OR t.price < 5;

CREATE VIEW vw_title_details AS  SELECT title,pub_id,YEAR(pubdate) AS pub_year,ISNULL(price,0) AS price,ISNULL(type,'Unknown') AS type FROM titles;

SELECT DISTINCT p.pub_name
FROM publishers p
JOIN titles t ON p.pub_id = t.pub_id
JOIN titleauthor ta ON t.title_id = ta.title_id
WHERE ta.au_id IN (
    SELECT au_id FROM titleauthor
    GROUP BY au_id
    HAVING COUNT(title_id) > 2
);


DELETE FROM titleauthor
WHERE au_id IN (
    SELECT au_id FROM authors WHERE au_fname = 'Dean'
);

UPDATE titles
SET price = (SELECT price FROM titles WHERE title_id = 'MC2222')
WHERE title_id = 'BU1111';

SELECT title FROM titles
WHERE pubdate >= DATEADD(YEAR,-25,GETDATE());

SELECT title FROM titles
WHERE pub_id IN (
    SELECT pub_id FROM titles WHERE YEAR(pubdate)=2021
);

CREATE VIEW vw_publisher_books AS
SELECT p.pub_name, p.city, COUNT(t.title_id) AS book_count
FROM publishers p
LEFT JOIN titles t ON p.pub_id = t.pub_id
GROUP BY p.pub_name, p.city;

