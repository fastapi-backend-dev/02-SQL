SELECT
	p.customer_id,
	amount,
	first_name,
	last_name
FROM
	payment p
		JOIN
	customer c ON p.customer_id = c.customer_id
WHERE p.customer_id = 1;



SELECT
	p.staff_id,
	amount,
	first_name,
	last_name,
	email
FROM
	payment p
		JOIN
	staff s ON p.staff_id = s.staff_id
WHERE s.staff_id = 1;