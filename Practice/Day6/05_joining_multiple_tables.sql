SELECT
	t.ticket_no,
	t.passenger_name,
	f.scheduled_arrival
FROM
	flights f
		JOIN
	ticket_flights tf ON f.flight_id = tf.flight_id
		JOIN
	tickets t ON t.ticket_no = tf.ticket_no;