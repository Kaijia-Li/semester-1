sql
-- W1

SELECT m.membership,
       COUNT(*) AS num_trips,
       ROUND(SUM(t.cost), 2) AS total_cost
FROM trips t
JOIN members m ON t.member_id = m.member_id
GROUP BY m.membership
ORDER BY num_trips DESC;

-- W2

SELECT m.first_name,
       m.last_name,
       COUNT(*) AS num_trips
FROM trips t
JOIN members m ON t.member_id = m.member_id
GROUP BY m.member_id, m.first_name, m.last_name
HAVING COUNT(*) > 10
ORDER BY num_trips DESC, m.last_name ASC;

-- W3

SELECT t.trip_id,
       m.last_name,
       s.name,
       t.duration_mins
FROM trips t
JOIN members m ON t.member_id = m.member_id
JOIN stations s ON t.start_station = s.station_id
WHERE t.duration_mins > 60
ORDER BY t.duration_mins DESC;

-- W4

SELECT s.name,
       COUNT(*) AS num_trips
FROM trips t
JOIN stations s ON t.start_station = s.station_id
WHERE t.start_time LIKE '2026-11%'
GROUP BY s.station_id, s.name
HAVING COUNT(*) > 5
ORDER BY num_trips DESC, s.name ASC;

-- W5

SELECT m.last_name,
       ROUND(SUM(t.cost), 2) AS total_spent
FROM trips t
JOIN members m ON t.member_id = m.member_id
JOIN bikes b ON t.bike_id = b.bike_id
WHERE b.bike_type = 'electric'
GROUP BY m.member_id, m.last_name
HAVING SUM(t.cost) > 50
ORDER BY SUM(t.cost) DESC;