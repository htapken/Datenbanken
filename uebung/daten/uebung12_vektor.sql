-- Übungsblatt 11, Teil 2: Vektorsuche (pgvector; Image pgvector/pgvector:pg16 verwenden)
CREATE EXTENSION IF NOT EXISTS vector;
CREATE TABLE sprite (id SERIAL PRIMARY KEY, name TEXT, stil TEXT, embedding vector(3));
INSERT INTO sprite (name, stil, embedding) VALUES
 ('Ritter',     'fantasy', '[0.9, 0.1, 0.2]'),
 ('Drache',     'fantasy', '[0.8, 0.3, 0.1]'),
 ('Burg',       'fantasy', '[0.7, 0.2, 0.4]'),
 ('Raumschiff', 'scifi',   '[0.1, 0.9, 0.7]'),
 ('Roboter',    'scifi',   '[0.2, 0.8, 0.6]');
