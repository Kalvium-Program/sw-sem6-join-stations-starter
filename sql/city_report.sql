-- City report: total docks across all stations, and open tickets.
SELECT count(*)            AS joined_rows,
       sum(s.capacity)     AS total_docks,
       count(t.ticket_id)  AS open_tickets
FROM stations s
JOIN tickets t ON t.station_id = s.station_id;
