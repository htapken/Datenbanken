-- Übungsblatt 9: Telemetrie-Tabelle mit 1 Million Zeilen (ca. 10 bis 30 Sekunden)
SELECT setseed(0.42);
CREATE TABLE spiel_event (
  id        BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  spieler_id INTEGER     NOT NULL,
  zeit       TIMESTAMPTZ NOT NULL,
  typ        TEXT        NOT NULL,
  punkte     INTEGER
);
INSERT INTO spiel_event (spieler_id, zeit, typ, punkte)
SELECT (random() * 99999)::int + 1,
       TIMESTAMPTZ '2026-01-01 00:00:00+00' + random() * INTERVAL '300 days',
       (ARRAY['login','level_up','boss_kill','kauf','logout'])[1 + (random() * 4)::int],
       (random() * 1000)::int
  FROM generate_series(1, 1000000);
ANALYZE spiel_event;
