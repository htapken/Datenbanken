-- Übungsblatt 11: Tabelle asset mit JSONB-Metadaten (PostgreSQL)
CREATE TABLE asset (id SERIAL PRIMARY KEY, titel TEXT NOT NULL, typ TEXT NOT NULL, meta JSONB);
INSERT INTO asset (titel, typ, meta) VALUES
 ('Boss-Theme',   'audio',  '{"bpm": 120, "codec": "ogg",  "tags": ["boss", "orchester"], "lizenz": "intern"}'),
 ('Wald-Ambient', 'audio',  '{"bpm": 70,  "codec": "ogg",  "tags": ["wald", "ambient"],   "lizenz": "extern"}'),
 ('Burg-Textur',  'textur', '{"aufloesung": [4096, 4096], "tags": ["stein", "burg"],       "lizenz": "intern"}'),
 ('Ritter-Modell','modell', '{"polygone": 18000, "tags": ["ritter", "burg"],              "lizenz": "intern"}'),
 ('Drachen-Modell','modell','{"polygone": 42000, "tags": ["drache", "boss"],              "lizenz": "extern"}'),
 ('Imagefilm-Cut','video',  '{"codec": "h264", "dauer_s": 95, "tags": ["film"],             "lizenz": "intern"}');
