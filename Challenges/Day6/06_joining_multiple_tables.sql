SELECT
	first_name,
	last_name,
	email,
	co.country
FROM
	customer c
		LEFT JOIN
	address a ON c.address_id = a.address_id
		LEFT JOIN
	city ct ON a.city_id = ct.city_id
		LEFT JOIN
	country co ON ct.country_id = co.country_id
WHERE
	co.country = 'Brazil';


-- SELECT
-- 	first_name,
-- 	last_name,
-- 	email,
-- 	co.country
-- FROM
-- 	customer c
-- 		LEFT JOIN
-- 	address a ON c.address_id = a.address_id
-- 		LEFT JOIN
-- 	city ct ON a.city_id = ct.city_id
-- 		LEFT JOIN
-- 	country co ON ct.country_id = co.country_id AND co.country = 'Brazil';


-- Both of above query gave same result, but use 2nd query for performance improvement.