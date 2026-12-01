-- Challenge1
SELECT
	s.seat_no,
	COUNT(*)
FROM
	seats s
		LEFT JOIN
	boarding_passes bp ON s.seat_no = bp.seat_no
GROUP BY s.seat_no
ORDER BY count(*) DESC;



-- Challenge2
SELECT
	RIGHT(bp.seat_no, 1),
	COUNT(*)
FROM
	seats s
		LEFT JOIN
	boarding_passes bp ON s.seat_no = bp.seat_no
GROUP BY RIGHT(bp.seat_no, 1)
ORDER BY count(*) DESC;


-- Additional Challenge
SELECT
	fare_conditions,
	COUNT(*)
FROM
	seats s
		LEFT JOIN
	boarding_passes bp ON s.seat_no = bp.seat_no
GROUP BY fare_conditions
ORDER BY count(*) DESC;