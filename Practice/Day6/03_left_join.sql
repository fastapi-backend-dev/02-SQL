SELECT
	ad.aircraft_code,
	model,
	flight_no,
	departure_airport,
	arrival_airport
	
FROM
	aircrafts_data ad
		LEFT JOIN
	flights f ON ad.aircraft_code = f.aircraft_code;