-- Grain check: how many tickets does each station have?
SELECT station_id, count(*) AS tickets_per_station
FROM tickets
GROUP BY station_id
ORDER BY station_id;
