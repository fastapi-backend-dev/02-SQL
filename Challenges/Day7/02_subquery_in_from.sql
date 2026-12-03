-- What is the average total amount spent per day (average daily revenue)?
SELECT ROUND(AVG(total_amount), 2) AS avg_total_amount_spent_per_day
FROM
	(SELECT DATE(payment_date), SUM(amount) AS total_amount
	FROM payment
	GROUP BY DATE(payment_date));