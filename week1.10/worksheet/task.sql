-- W1

SELECT m.membership, COUNT(*) AS num_of_trips, ROUND(SUM(cost), 2) AS total_cost
FROM members m JOIN trips t
ON m.member_id = t.member_id
GROUP BY m.membership
ORDER BY num_of_trips DESC; 

-- W2

SELECT m.first_name, m.last_name, COUNT(*) AS total_trips
FROM trips t JOIN members m
    ON t.member_id = m.member_id
GROUP BY t.member_id
HAVING total_trips > 10
ORDER BY total_trips DESC, m.last_name;

-- W3

SELECT t.trip_id, m.last_name, s.name, t.duration_mins 
FROM trips t 
    JOIN members m ON t.member_id = m.member_id
    JOIN stations s ON t.start_station = s.station_id
WHERE duration_mins > 60
GROUP BY t.trip_id
ORDER BY duration_mins DESC;

-- W4

SELECT s.name, COUNT(*) AS num_trips
FROM trips t
    JOIN stations s ON s.station_id = t.start_station
WHERE t.start_time LIKE '2026-11-%'
GROUP BY s.station_id, s.name
HAVING num_trips > 5
ORDER BY num_trips DESC, s.name;

-- W5

SELECT m.last_name, ROUND(SUM(t.cost), 2) AS total_spent
FROM members m 
    JOIN trips t ON m.member_id = t.member_id
    JOIN bikes b ON t.bike_id = b.bike_id
WHERE b.bike_type == 'electric'
GROUP BY m.member_id
HAVING total_spent > 50
ORDER BY total_spent DESC;