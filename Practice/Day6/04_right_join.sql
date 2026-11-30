SELECT
	ad.aircraft_code,
	model,
	flight_no,
	departure_airport,
	arrival_airport
	
FROM
	flights f
		RIGHT JOIN
	 aircrafts_data ad ON ad.aircraft_code = f.aircraft_code
WHERE
	f.aircraft_code IS NULL;