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
SELECT genre_id, COUNT(*) FROM books
GROUP BY genre_id;

-- Q12. What is the total stock quantity held in each genre? 
SELECT genre_id, SUM(stock_quantity) FROM books
GROUP BY genre_id;

-- Q13. List only the genres that contain more than 3 books.
SELECT genre_id, COUNT(*) FROM books
GROUP BY genre_id 
HAVING COUNT(*) > 3;

-- Q14. For each order status (Completed, Shipped, etc.), count how many orders have it. 
SELECT status, COUNT(*) FROM orders
GROUP BY status 