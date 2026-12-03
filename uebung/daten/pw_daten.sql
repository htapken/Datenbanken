-- PixelWerk Studio: Beispieldaten (nach pw_schema.sql ausführen)
BEGIN;
INSERT INTO abteilung (abtnr, aname, leiter, leitung_seit) VALUES
  (1, 'Entwicklung', NULL, NULL),
  (2, 'Grafik', NULL, NULL),
  (3, 'Audio', NULL, NULL),
  (4, 'Produktion', NULL, NULL),
  (5, 'Marketing', NULL, NULL);
INSERT INTO mitarbeiter (mnr, vname, nname, geschlecht, gehalt, abt, vorgesetzter, gebdatum, ort) VALUES
  (1, 'Anna', 'Schmidt', 'W', 78000, 4, NULL, '1980-05-14', 'Osnabrück'),
  (2, 'Ben', 'Krause', 'M', 62000, 1, NULL, '1992-11-02', 'Osnabrück'),
  (3, 'Clara', 'Wolf', 'W', 70000, 1, NULL, '1987-03-21', 'Bramsche'),
  (4, 'David', 'Meyer', 'M', 54000, 2, NULL, '1995-07-30', 'Osnabrück'),
  (5, 'Eva', 'Lang', 'W', 66000, 2, NULL, '1989-01-09', 'Georgsmarienhütte'),
  (6, 'Felix', 'Braun', 'M', 48000, 3, NULL, '1998-09-17', 'Osnabrück'),
  (7, 'Gina', 'Roth', 'W', 59000, 3, NULL, '1991-12-25', 'Melle'),
  (8, 'Hannes', 'Vogel', 'M', 51000, 1, NULL, '1996-04-04', 'Bramsche'),
  (9, 'Ida', 'Schulz', 'W', 45000, 2, NULL, '2000-02-28', 'Osnabrück'),
  (10, 'Jonas', 'Berg', 'M', 52000, NULL, NULL, '1993-08-11', 'Melle');
-- Vorgesetzte und Abteilungsleiter nachträglich setzen (Zirkelbezug)
UPDATE mitarbeiter SET vorgesetzter = 3 WHERE mnr = 2;
UPDATE mitarbeiter SET vorgesetzter = 1 WHERE mnr = 3;
UPDATE mitarbeiter SET vorgesetzter = 5 WHERE mnr = 4;
UPDATE mitarbeiter SET vorgesetzter = 1 WHERE mnr = 5;
UPDATE mitarbeiter SET vorgesetzter = 7 WHERE mnr = 6;
UPDATE mitarbeiter SET vorgesetzter = 1 WHERE mnr = 7;
UPDATE mitarbeiter SET vorgesetzter = 3 WHERE mnr = 8;
UPDATE mitarbeiter SET vorgesetzter = 5 WHERE mnr = 9;
UPDATE mitarbeiter SET vorgesetzter = 1 WHERE mnr = 10;
UPDATE abteilung SET leiter = 3, leitung_seit = '2019-04-01' WHERE abtnr = 1;
UPDATE abteilung SET leiter = 5, leitung_seit = '2020-01-01' WHERE abtnr = 2;
UPDATE abteilung SET leiter = 7, leitung_seit = '2021-07-01' WHERE abtnr = 3;
UPDATE abteilung SET leiter = 1, leitung_seit = '2018-01-01' WHERE abtnr = 4;
INSERT INTO abt_standort (abtnr, standort) VALUES
  (1, 'Osnabrück'),
  (1, 'Berlin'),
  (2, 'Osnabrück'),
  (3, 'Osnabrück'),
  (4, 'Osnabrück'),
  (4, 'Köln'),
  (5, 'Berlin');
INSERT INTO projekt (pnr, ptitel, pstandort, kontr_abt, budget) VALUES
  (1, 'Dungeon Dash', 'Osnabrück', 1, 250000),
  (2, 'AR-Museumsführer', 'Köln', 1, 180000),
  (3, 'Imagefilm Stadtwerke', 'Osnabrück', 2, 60000),
  (4, 'Soundlogo Relaunch', 'Berlin', 3, 25000);
INSERT INTO arbeitet_an (mnr, pnr, stunden) VALUES
  (2, 1, 20),
  (3, 1, 10),
  (3, 2, 15),
  (8, 1, 30),
  (2, 2, 15),
  (4, 3, 25),
  (5, 3, 10),
  (5, 1, 8),
  (9, 3, 30),
  (6, 4, 20),
  (7, 4, 12),
  (7, 1, 6);
INSERT INTO meilenstein (pnr, msnr, bezeichnung, faellig) VALUES
  (1, 1, 'Prototyp', '2026-03-01'),
  (1, 2, 'Beta', '2026-06-15'),
  (1, 3, 'Release', '2026-09-01'),
  (2, 1, 'Konzept', '2026-02-10'),
  (3, 1, 'Rohschnitt', '2026-04-01');
COMMIT;
