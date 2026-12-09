SELECT * FROM payment;

UPDATE payment
SET amount = 1.99
WHERE amount = 0.99;


ALTER TABLE customer
ADD COLUMN initials VARCHAR(10);

UPDATE customer
SET initials = LEFT(first_name, 1) || '.' || LEFT(last_name, 1) || '.';

SELECT * FROM customer;