-- PixelWerk Studio: Schema (PostgreSQL 16)
-- Ausführen: psql -U postgres -d pixelwerk -f pw_schema.sql
DROP TABLE IF EXISTS meilenstein, arbeitet_an, abt_standort, projekt, mitarbeiter, abteilung CASCADE;

CREATE TABLE abteilung (
  abtnr        INTEGER      PRIMARY KEY,
  aname        VARCHAR(40)  NOT NULL UNIQUE,
  leiter       INTEGER,
  leitung_seit DATE
);

CREATE TABLE mitarbeiter (
  mnr          INTEGER      PRIMARY KEY,
  vname        VARCHAR(40)  NOT NULL,
  nname        VARCHAR(40)  NOT NULL,
  geschlecht   CHAR(1)      CHECK (geschlecht IN ('W','M','D')),
  gehalt       NUMERIC(9,2) CHECK (gehalt >= 0),
  abt          INTEGER      REFERENCES abteilung(abtnr),
  vorgesetzter INTEGER      REFERENCES mitarbeiter(mnr),
  gebdatum     DATE,
  ort          VARCHAR(40)
);

ALTER TABLE abteilung
  ADD CONSTRAINT fk_leiter FOREIGN KEY (leiter) REFERENCES mitarbeiter(mnr);

CREATE TABLE abt_standort (
  abtnr    INTEGER REFERENCES abteilung(abtnr),
  standort VARCHAR(40),
  PRIMARY KEY (abtnr, standort)
);

CREATE TABLE projekt (
  pnr        INTEGER       PRIMARY KEY,
  ptitel     VARCHAR(60)   NOT NULL UNIQUE,
  pstandort  VARCHAR(40),
  kontr_abt  INTEGER       NOT NULL REFERENCES abteilung(abtnr),
  budget     NUMERIC(12,2) CHECK (budget > 0)
);

CREATE TABLE arbeitet_an (
  mnr     INTEGER REFERENCES mitarbeiter(mnr),
  pnr     INTEGER REFERENCES projekt(pnr),
  stunden INTEGER CHECK (stunden BETWEEN 0 AND 60),
  PRIMARY KEY (mnr, pnr)
);

CREATE TABLE meilenstein (
  pnr         INTEGER REFERENCES projekt(pnr) ON DELETE CASCADE,
  msnr        INTEGER,
  bezeichnung VARCHAR(40),
  faellig     DATE,
  PRIMARY KEY (pnr, msnr)
);
