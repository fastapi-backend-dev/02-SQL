CREATE VIEW customer_spendings
AS
SELECT first_name || ' ' || last_name AS name, SUM(amount) AS sum_amount
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY name;


SELECT * FROM customer_spendings;

DROP TABLE customer_spendings;