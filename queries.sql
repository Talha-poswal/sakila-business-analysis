-- Sakila Movie Rental Business Analysis
-- Author: Talha Poswal
-- Database: Sakila (MySQL Sample Database)

USE sakila;

-- Question 1: Top 10 Customers by Total Spending
SELECT customer.first_name, customer.last_name, SUM(payment.amount) AS total_spent
FROM customer
INNER JOIN payment ON customer.customer_id = payment.customer_id
GROUP BY customer.customer_id, customer.first_name, customer.last_name
ORDER BY total_spent DESC
LIMIT 10;


-- Question 2: Top 10 Most Rented Films
SELECT film.title, COUNT(rental.rental_id) AS times_rented
FROM film
INNER JOIN inventory ON film.film_id = inventory.film_id
INNER JOIN rental ON inventory.inventory_id = rental.inventory_id
GROUP BY film.film_id, film.title
ORDER BY times_rented DESC
LIMIT 10;

-- Question 3: Revenue by Month
SELECT MONTH(payment_date) AS month, YEAR(payment_date) AS year, SUM(amount) AS total_revenue
FROM payment
GROUP BY YEAR(payment_date), MONTH(payment_date)
ORDER BY year, month;

-- Question 4: Revenue by Store
SELECT store.store_id, SUM(payment.amount) AS total_revenue
FROM payment
INNER JOIN staff ON payment.staff_id = staff.staff_id
INNER JOIN store ON staff.store_id = store.store_id
GROUP BY store.store_id
ORDER BY total_revenue DESC;

-- Question 5: Most Popular Film Category (by rentals)
SELECT category.name AS category_name, COUNT(rental.rental_id) AS total_rentals
FROM category
INNER JOIN film_category ON category.category_id = film_category.category_id
INNER JOIN film ON film_category.film_id = film.film_id
INNER JOIN inventory ON film.film_id = inventory.film_id
INNER JOIN rental ON inventory.inventory_id = rental.inventory_id
GROUP BY category.category_id, category.name
ORDER BY total_rentals DESC;
