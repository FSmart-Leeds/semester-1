-- W1
SELECT membership, count(*) as total_trips , round(sum(trips.cost),2)
FROM members JOIN trips ON members.member_id = trips.member_id
GROUP BY members.membership
ORDER BY count(*) DESC
-- W2
SELECT first_name, last_name, count(*)
FROM members JOIN trips ON members.member_id = trips.member_id
GROUP BY members.member_id
HAVING count(*) > 10
ORDER BY count(*) DESC, last_name
-- W3
SELECT trips.trip_id, last_name, stations.name, duration_mins
FROM members 
	JOIN trips ON members.member_id = trips.member_id
	JOIN stations ON trips.start_station = stations.station_id
WHERE duration_mins > 60
ORDER BY duration_mins DESC
-- W4
SELECT name, count(*)
FROM stations JOIN trips ON stations.station_id = trips.start_station
WHERE trips.start_time LIKE '2026-11%'
GROUP BY stations.station_id
HAVING count(*) > 5 
ORDER BY count(*) DESC, name
-- W5
SELECT last_name, round(sum(cost), 2)
FROM members 
	JOIN trips ON members.member_id = trips.member_id
	JOIN bikes ON trips.bike_id = bikes.bike_id
WHERE bike_type = 'electric'
GROUP BY members.member_id
HAVING sum(cost) > 50
ORDER BY sum(cost) DESC
