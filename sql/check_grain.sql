-- Grain check: is the join key unique on each side?
-- Any row returned means that key appears more than once, so a join on it will repeat rows.

\echo '== stations: one row per station_id? (expect no rows) =='
SELECT station_id, count(*) AS rows_per_key
FROM stations
GROUP BY station_id
HAVING count(*) > 1;

\echo '== tickets: one row per station_id? (rows here are the "many" side) =='
SELECT station_id, count(*) AS rows_per_key
FROM tickets
GROUP BY station_id
HAVING count(*) > 1
ORDER BY station_id;
