-- One row per docking station.
CREATE TABLE stations (
    station_id text PRIMARY KEY,
    name       text NOT NULL,
    capacity   integer NOT NULL     -- number of docks
);

-- One row per open maintenance ticket. A station can have many, or none.
CREATE TABLE tickets (
    ticket_id  integer PRIMARY KEY,
    station_id text NOT NULL REFERENCES stations (station_id),
    issue      text NOT NULL
);

INSERT INTO stations VALUES
 ('JC005', 'Grove St PATH',   20),
 ('JC009', 'Hamilton Park',   15),
 ('HB101', 'Hoboken Terminal', 25),
 ('JC034', 'Newport PATH',    10),
 ('JC115', 'Liberty Light Rail', 30);

INSERT INTO tickets VALUES
 (501, 'JC005', 'Dock 4 will not release'),
 (502, 'JC005', 'Screen cracked'),
 (503, 'JC009', 'Dock 11 jammed'),
 (504, 'HB101', 'Dock 2 jammed'),
 (505, 'HB101', 'Dock 9 jammed'),
 (506, 'HB101', 'Kiosk offline');
