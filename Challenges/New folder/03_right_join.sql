-- The company wants to run a phone call campaing on all customers in
-- Texas (=district).
-- What are the customers (first_name, last_name, phone number and their
-- district) from Texas?
SELECT
	first_name,
	last_name,
	phone,
	district
FROM
	customer c
		JOIN
	address a ON c.address_id = a.address_id
WHERE
	district = 'Texas';


-- Are there any (old) addresses that are not related to any customer?
SELECT
	a.address_id,
	address,
	first_name,
	last_name
FROM
	customer c
		RIGHT JOIN
	address a ON c.address_id = a.address_id
WHERE
	c.address_id IS NULL;