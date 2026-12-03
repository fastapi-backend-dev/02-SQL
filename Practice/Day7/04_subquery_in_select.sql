SELECT *, (SELECT ROUND(AVG(amount), 2) FROM payment)
FROM payment;



-- Gives Error: more than one row returned by a subquery used as an expression 
-- SELECT *, (SELECT amount FROM payment)
-- FROM payment;


-- This will work
SELECT *, (SELECT amount FROM payment LIMIT 1)
FROM payment;