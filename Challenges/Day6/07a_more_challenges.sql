-- More challenges

-- Question 1:
-- Which passenger (passenger_name) has spent most amount in their bookings (total_amount)?
-- Answer: ALEKSANDR IVANOV with 80964000.
SELECT
	t.passenger_name,
	SUM(b.total_amount) AS total_amount
FROM
	tickets t
		JOIN
	bookings b ON t.book_ref = b.book_ref
GROUP BY t.passenger_name
ORDER BY total_amount DESC;



-- Question 2:
-- Which fare_condition has ALEKSANDR IVANOV used the most?
-- Answer: Economy 2131 times.
SELECT
	tf.fare_conditions,
	COUNT(*)
FROM
	tickets t
		JOIN
	ticket_flights tf ON t.ticket_no = tf.ticket_no
WHERE
	t.passenger_name = 'ALEKSANDR IVANOV'
GROUP BY tf.fare_conditions
ORDER BY 2 DESC;
