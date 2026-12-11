Create Table Books(
book_id Int Primary Key,
title varchar(50) Not Null,
author varchar(50) Not NUll,
genre varchar(30) Not Null,
published Int,
price Numeric(10,2),
stock Int Default 0
);

ALTER TABLE books
    ALTER COLUMN title TYPE VARCHAR(100);

select * from books;

Create Table customers(
customer_id Int Primary Key,
name varchar(30) Not Null,
email Varchar(50) Unique,
phone Varchar(20),
city Varchar(20),
country Varchar(20)
);

ALTER TABLE customers
    ALTER COLUMN country TYPE VARCHAR(100),
    ALTER COLUMN city TYPE VARCHAR(100);

select * from customers;

CREATE TABLE Orders (
order_id INT PRIMARY KEY,
customer_id INT NOT NULL REFERENCES Customers(customer_id),
book_id INT NOT NULL REFERENCES Books(book_id),
order_date DATE,
quantity INT CHECK (quantity > 0),
total_amount NUMERIC(10,2)
);

select * from orders;

-- **************************************************************************************
-- Q1.Retrieve all books in the "Fiction" genre.
Select book_id,title,genre from books
Where genre = 'Fiction';

-- Q2.Find books Published after the year 1950.
Select * from books
where published>1950;


-- Q3.List all Customers From the Canada.
select name,country from customers
where country='Canada';

-- Q4.Show Order Placed In November 2023.
Select * from orders
where order_date Between '2023-11-01' AND '2023-11-30';

-- Q5.Retrive the Total Stock of Book availabe.
Select sum(stock) as Total_Stock_Availabe
from books;

-- Q6.Find The Details Of Most expensive Books.
Select * from Books
Order By price DESC
Limit 1;

-- Q7.Show all customers who orders more than 1 qty of books.
Select c.name as Customer_Name,o.quantity as Order_Quanity from Orders o
Join
customers c
on o.customer_id=c.customer_id
Where O.quantity>1;

-- Q8.Retrieve all orders where the Total amount axceeds $20.
Select * from orders
Where total_amount>20;

-- Q9.List all Genres Available in the books Table.
Select distinct(genre) from books;

-- Q10.Find The Books with lowest stocks.
Select * from books
Order by stock
Limit 10;
 -- or
Select * from books
Where stock=0;

-- ********************************************************************************
-- Q1.Retrieve the Total numbers of books sold for each genre.
Select (b.genre) as Genres,sum(o.quantity) as Total_Quantity from orders o
Join
books b
On o.book_id=b.book_id
Group by b.genre
Order by Total_Quantity;

-- Q2.Find The Avg price Of Books in the "Fantacy" genre.
Select  Round(Avg(price),2) As Avg_Price from books
Where genre='Fantasy';

-- Q3.List Customer who Have placed at least 2 Orders.
Select c.name AS Customer_Name,o.quantity AS Order_Quantity from Orders o Join customers c
On o.customer_id=c.customer_id
Where o.quantity>=2
Order by o.quantity;

-- Q4.Find The Most Frequently Order Books.
Select o.book_id AS Book_Id, b.title AS Book_Title,count(o.order_id) AS Times_Orders from Orders o Join books b
On o.book_id=b.book_id
Group by o.book_id,b.title
Order by Times_Orders Desc
Limit 10;

-- Q5.Show the top 3 most Expensive books of "Fantasy" genre.
Select genre,price from books
Where genre='Fantasy'
Order by Price DESC
Limit 3;

-- Q6.Retrive The Total Quantity of Books Sold By Each author.
Select b.author as Author_Name,sum(o.quantity) Total_Qty from Orders o Join Books b
On 
o.book_id=b.book_id
Group BY b.author
Order by Total_Qty DESC;

-- Q7.List The Cities where customer who spent over $30.
Select distinct(c.city) AS city,o.total_amount AS Total_Amount
from Orders o Join customers c
On
o.customer_id=c.customer_id
Where o.total_amount>30;


-- Q8.Find The customers who spent most on the order.
Select c.name AS Customer_Name,sum(o.total_amount) AS Total_Amount
from Orders o Join customers c
On
o.customer_id=c.customer_id
Group By c.name
Order By Total_Amount DESC
Limit 1;

-- Q9.Calculate the Stock Remaining after Fulfilling orders.
SELECT b.book_id,
       b.title,
       b.stock,
       COALESCE(SUM(o.quantity), 0) AS total_ordered,
       b.stock - COALESCE(SUM(o.quantity), 0) AS remaining_stock
FROM Books b
LEFT JOIN Orders o ON b.book_id = o.book_id
GROUP BY b.book_id, b.title, b.stock
ORDER BY remaining_stock;


