-- Find all tickets which do not have boarding pass associated with them
SELECT
	t.ticket_no,
	passenger_name,
	boarding_no,
	seat_no
FROM
	tickets t
		FULL OUTER JOIN
	boarding_passes bp ON t.ticket_no = bp.ticket_no
WHERE
	bp.ticket_no IS NULL
ORDER BY passenger_name;




-- Find all boarding passes which do not have ticket(s) associated with them (Result should be zero)
SELECT
	t.ticket_no,
	passenger_name,
	boarding_no,
	seat_no
FROM
	tickets t
		FULL OUTER JOIN
	boarding_passes bp ON t.ticket_no = bp.ticket_no
WHERE
	t.ticket_no IS NULL
ORDER BY passenger_name;


-- JOIN (Full Outer Join) and WHERE (column_name is Null) -> Use to get all records which are in one table but not in other table.