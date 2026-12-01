SELECT * FROM seats;

SELECT * FROM flights;

SELECT * FROM boarding_passes;


SELECT
	s.fare_conditions,
	COUNT(*)
FROM
	flights f
		JOIN
	boarding_passes bp ON f.flight_id = bp.flight_id
		JOIN
	seats s ON bp.seat_no = s.seat_no AND f.aircraft_code = s.aircraft_code
GROUP BY s.fare_conditions
ORDER BY 2 DESC;