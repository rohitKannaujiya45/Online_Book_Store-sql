-- Table-1
Create Table Books(
book_id Int Primary Key,
title varchar(50) Not Null,
author varchar(50) Not NUll,
genre varchar(30) Not Null,
published Int,
price Numeric(10,2),
stock Int Default 0
);

SELECT * FROM books;


-- Table-2
CREATE TABLE customers(
customer_id Int PRIMARY KEY,
name varchar(30) NOT NULL,
email Varchar(50) UNIQUE,
phone Varchar(20),
city Varchar(20),
country Varchar(20)
);


SELECT * FROM customers;


-- Table-3
CREATE TABLE Orders(
order_id INT PRIMARY KEY,
customer_id INT NOT NULL REFERENCES Customers(customer_id),
book_id INT NOT NULL REFERENCES Books(book_id),
order_date DATE,
quantity INT CHECK (quantity > 0),
total_amount NUMERIC(10,2)
);

SELECT * FROM orders;

-- **************************************************************************************
-- Q1.Retrieve all books in the "Fiction" genre.
SELECT book_id,title,genre FROM books
Where genre = 'Fiction';

-- Q2.Find books Published after the year 1950.
Select * from books
where published>1950;


-- Q3.List all Customers From the Canada.
SELECT name,country FROM customers
WHERE country='Canada';

-- Q4.Show Order Placed In November 2023.
SELECT * FROM orders
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

-- Q5.Retrive the Total Stock of Book availabe.
SELECT SUM(stock) AS Total_Stock_Availabe
FROM books;

-- Q6.Find The Details Of Most expensive Books.
SELECT * FROM Books
ORDER BY price DESC
LIMIT 1;

-- Q7.Show all customers who orders more than 1 qty of books.
SELECT c.name AS Customer_Name,o.quantity AS Order_Quanity FROM Orders o
JOIN
customers c
ON o.customer_id=c.customer_id
WHERE O.quantity>1;

-- Q8.Retrieve all orders where the Total amount axceeds $20.
SELECT * FROM orders
WHERE total_amount>20;

-- Q9.List all Genres Available in the books Table.
SELECT DISTINCT(genre) FROM books;

-- Q10.Find The Books with lowest stocks.
SELECT * FROM books
ORDER BY stock
LIMIT 10;
 -- or
SELECT * FROM books
WHERE stock=0;

-- ********************************************************************************
-- Q1.Retrieve the Total numbers of books sold for each genre.
SELECT (b.genre) AS Genres,SUM(o.quantity) AS Total_Quantity FROM orders o
JOIN
books b
ON o.book_id=b.book_id
GROUP BY b.genre
ORDER BY Total_Quantity;

-- Q2.Find The Avg price Of Books in the "Fantacy" genre.
SELECT  Round(AVG(price),2) AS Avg_Price FROM books
WHERE genre='Fantasy';

-- Q3.List Customer who Have placed at least 2 Orders.
SELECT c.name AS Customer_Name,o.quantity AS Order_Quantity FROM Orders o JOIN customers c
ON o.customer_id=c.customer_id
WHERE o.quantity>=2
ORDER BY o.quantity;

-- Q4.Find The Most Frequently Order Books.
SELECT o.book_id AS Book_Id, b.title AS Book_Title,COUNT(o.order_id) AS Times_Orders FROM Orders o 
JOIN books b
ON o.book_id=b.book_id
GROUP BY o.book_id,b.title
ORDER BY Times_Orders DESC
LIMIT 10;

-- Q5.Show the top 3 most Expensive books of "Fantasy" genre.
SELECT genre,price FROM books
WHERE genre='Fantasy'
ORDER BY Price DESC
LIMIT  3;

-- Q6.Retrive The Total Quantity of Books Sold By Each author.
SELECT b.author AS Author_Name,SUM(o.quantity) Total_Qty FROM Orders o JOIN Books b
ON 
o.book_id=b.book_id
GROUP BY b.author
ORDER BY Total_Qty DESC;

-- Q7.List The Cities where customer who spent over $30.
SELECT DISTINCT(c.city) AS city,o.total_amount AS Total_Amount
FROM Orders o JOIN customers c
ON
o.customer_id=c.customer_id
WHERE o.total_amount>30;


-- Q8.Find The customers who spent most on the order.
SELECT c.name AS Customer_Name,SUM(o.total_amount) AS Total_Amount
FROM Orders o JOIN customers c
ON
o.customer_id=c.customer_id
GROUP BY c.name
ORDER BY Total_Amount DESC
LIMIT 1;

-- Q9.Calculate the Stock Remaining after Fulfilling orders.
SELECT b.book_id,b.title,b.stock,
COALESCE(SUM(o.quantity), 0) AS total_ordered,
b.stock - COALESCE(SUM(o.quantity), 0) AS remaining_stock
FROM Books b
LEFT JOIN Orders o ON b.book_id = o.book_id
GROUP BY b.book_id, b.title, b.stock
ORDER BY remaining_stock;


