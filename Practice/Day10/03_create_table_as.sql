CREATE TABLE customer_address
AS
SELECT first_name, last_name, email, address, city
FROM customer c
LEFT JOIN
address ON address.address_id = c.address_id
LEFT JOIN
city ON city.city_id = address.city_id;



SELECT * FROM customer_address;