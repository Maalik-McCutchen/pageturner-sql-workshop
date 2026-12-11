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
country only once.*/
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
