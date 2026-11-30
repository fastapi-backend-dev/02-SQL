SELECT
	t.ticket_no,
	passenger_name,
	boarding_no,
	seat_no
FROM
	tickets t
		FULL OUTER JOIN
	boarding_passes bp ON t.ticket_no = bp.ticket_no;