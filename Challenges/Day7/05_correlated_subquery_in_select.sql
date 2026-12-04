-- Show all the payments plus the total amount for every customer as well as the
-- number of payments of each customer.
SELECT
	*,
	(SELECT SUM(amount) FROM payment p2 WHERE p1.customer_id = p2.customer_id) AS sum_amount,
	(SELECT COUNT(*) FROM payment p3 WHERE p1.customer_id = p3.customer_id) AS count_record
FROM
	payment p1
ORDER BY customer_id;


-- Show only those films with the highest replacement costs in their rating
-- category plus show the average replacement cost in their rating category.
SELECT
	title, rating, replacement_cost,
	(SELECT MAX(replacement_cost) FROM film f2 WHERE f1.rating = f2.rating) AS highest_replacement_cost,
	(SELECT ROUND(AVG(replacement_cost), 2) FROM film f3 WHERE f1.rating = f3.rating) AS avg_replacement_cost
FROM
	film f1
ORDER BY rating;



-- Show only those payments with the highest payment for each customer's first
-- name - including the payment_id of that payment.
-- SELECT
-- 	c.first_name,
-- 	(SELECT MAX(amount) FROM payment p2 WHERE p1.payment_id = p2.payment_id),
-- 	p1.payment_id
-- FROM
-- 	customer c
-- 		JOIN
-- 	payment p1 ON c.customer_id = p1.customer_id;
SELECT first_name, amount, payment_id
FROM payment p1 JOIN customer c ON p1.customer_id = c.customer_id
WHERE amount = (SELECT MAX(amount) FROM payment p2 WHERE p1.customer_id = p2.customer_id);

-- How would you solve it if you would not need to see the payment_id?
SELECT first_name, MAX(amount)
FROM payment p JOIN customer c ON p.customer_id = c.customer_id
GROUP BY first_name;