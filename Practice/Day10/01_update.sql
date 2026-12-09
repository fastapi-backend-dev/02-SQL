SELECT * FROM customer ORDER BY customer_id;


UPDATE customer
SET email = lower(email);