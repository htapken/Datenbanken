-- Hilfstabellen für Übungsblatt 8
CREATE TABLE bereitschaft (mnr INT PRIMARY KEY, name TEXT);
INSERT INTO bereitschaft VALUES (2, 'Ben'), (3, 'Clara');
CREATE TABLE render_job (id INT PRIMARY KEY, szene TEXT, prioritaet INT DEFAULT 1, status TEXT DEFAULT 'offen');
INSERT INTO render_job (id, szene) VALUES (1, 'Intro'), (2, 'Boss'), (3, 'Credits');
