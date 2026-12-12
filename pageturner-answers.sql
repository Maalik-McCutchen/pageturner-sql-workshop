-- Q1. List every book's title and price, with the most expensive first. 
SELECT title, price FROM books
ORDER BY price DESC;

-- Q2. Show the titles and publication years of all books published after the year 2000.
SELECT title, publication_year FROM books
WHERE publication_year > 2000;

-- Q3. List the full details of all customers from the USA.
SELECT * FROM customers
WHERE country = 'USA';

/* 
Q4. The marketing team wants to know which countries we have customers in. List each
country only once.
*/
SELECT DISTINCT country FROM customers;

-- Q5. Show the 5 cheapest books (title and price).
SELECT title, price FROM books
ORDER BY price ASC
LIMIT 5; 

-- Q6. Find every book whose title contains the word "Foundation".
SELECT * FROM books 
WHERE title LIKE "%Foundation%";

-- Q7. List all books that are out of stock (stock quantity of 0).
SELECT * FROM books 
WHERE stock_quantity = 0;

-- Q8. How many books does the store carry in total?
SELECT COUNT(*) FROM books;

-- Q9. What is the average price of a book? (Round it to 2 decimal places.)
SELECT ROUND(AVG(price), 2) FROM books; 

-- Q10. What are the highest and lowest book prices in the store? 
SELECT MAX(price), MIN(price) FROM books;

/*
Q11. How many books belong to each genre? Show the genre_id and the count. (Stretch
the moment you're comfortable: show the genre name instead of its id — that needs a
join, which is Tier 3.)
*/
SELECT g.name, COUNT(*) FROM books AS b
INNER JOIN genres AS g
ON g.genre_id = b.genre_id
GROUP BY g.genre_id;

-- Q12. What is the total stock quantity held in each genre? 
SELECT genre_id, SUM(stock_quantity) FROM books
GROUP BY genre_id;

-- Q13. List only the genres that contain more than 3 books.
SELECT genre_id, COUNT(*) FROM books
GROUP BY genre_id 
HAVING COUNT(*) > 3;

-- Q14. For each order status (Completed, Shipped, etc.), count how many orders have it. 
SELECT status, COUNT(*) FROM orders
GROUP BY status;

-- Q15. List each book title alongside its author's full name (first and last name).
SELECT b.title, CONCAT(a.first_name, ' ', a.last_name) FROM books AS b
INNER JOIN authors AS a 
ON b.author_id = a.author_id;

-- Q16. List each book title alongside its genre name.
SELECT b.title, g.name FROM books AS b
INNER JOIN genres AS g
ON b.genre_id = g.genre_id; 

-- Q17. Show every order's order id, order date, and the customer's full name. 
 SELECT o.order_id, o.order_date, CONCAT(c.first_name, ' ', c.last_name) 
 FROM orders AS o
 INNER JOIN customers AS c
 ON o.customer_id = c.customer_id;
 
 -- Q18. Show each order item's book title, quantity, and unit price. 
 SELECT b.title, oi.quantity, oi.unit_price
 FROM order_items AS oi
 INNER JOIN  books AS b 
 ON oi.book_id = b.book_id;
 
 /*
 Q19. List every author and how many books they have written. Authors with no books should
still appear, showing a count of 0.
*/
SELECT a.first_name, a.last_name, COUNT(b.book_id)
FROM authors AS a
LEFT JOIN books AS b 
ON a.author_id = b.author_id
GROUP BY a.author_id;

/*
Q20. List every customer's full name and how many orders they have placed. Customers who
have never ordered should still appear, showing 0.
*/
SELECT CONCAT(c.first_name, ' ', c.last_name), COUNT(o.order_id)
FROM customers AS c
LEFT JOIN orders AS o
ON c.customer_id = o.customer_id
GROUP BY  c.customer_id;

/*
Q21. For each book that has at least one review, show its title and its average rating
(rounded to 1 decimal place).
*/
SELECT b.title, ROUND(AVG(r.rating), 1) 
FROM books AS b
INNER JOIN reviews AS r
ON r.book_id = b.book_id
GROUP BY b.book_id;

-- Q22. Find all books priced above the average book price.
SELECT * 
FROM books
WHERE price >
(SELECT AVG(price) FROM books);

/*
Q23. Find all books that have never been ordered (they appear in books but never in
order_items).
*/
SELECT *
FROM books  
WHERE book_id NOT IN (SELECT book_id FROM order_items);

-- Q24. Find all customers who have never placed an order. 
SELECT *
FROM customers
WHERE customer_id NOT IN (SELECT customer_id FROM orders);

-- Q25. Which book has the most total reviews? Show the title and the number of reviews. 
SELECT b.title, COUNT(r.review_id) 
FROM books AS b
INNER JOIN reviews AS r
ON r.book_id = b.book_id
GROUP BY b.book_id
ORDER BY COUNT(r.review_id) DESC
LIMIT 1;