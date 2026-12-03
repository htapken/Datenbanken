-- Importtabelle für Aufgabe 5 (Datenqualität)
CREATE TABLE kunde_import (
  id INTEGER PRIMARY KEY, name VARCHAR(60), email VARCHAR(80), plz VARCHAR(10), land VARCHAR(20)
);
INSERT INTO kunde_import VALUES
  (1, 'Anna Schmidt',  'anna@example.com',       '49074', 'DE'),
  (2, 'anna schmidt ', 'Anna@Example.com',       '49074', 'DE'),
  (3, 'Ben Krause',    NULL,                     '4907',  'DE'),
  (4, 'Clara Wolf',    'clara(at)example.com',   '49124', 'de'),
  (5, 'David Meyer',   'david@example.com',      '49074', 'DE'),
  (6, 'Eva Lang',      'eva@example.com',        '49xyz', 'DE'),
  (7, 'Ida Schulz',    'ida@example.com',        '49074', 'Deutschland'),
  (8, 'Ben Krause',    'ben@example.com',        '49124', 'DE');
