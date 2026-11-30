-- Find list of all aircraft which was never used in a flight
SELECT
	ad.aircraft_code,
	model,
	flight_no,
	departure_airport,
	arrival_airport
	
FROM
	aircrafts_data ad
		LEFT JOIN
	flights f ON ad.aircraft_code = f.aircraft_code
WHERE
	f.aircraft_code IS NULL;