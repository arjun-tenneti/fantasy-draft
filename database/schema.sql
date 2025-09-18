DROP TABLE IF EXISTS draft_picks;
DROP TABLE IF EXISTS players;
DROP TABLE IF EXISTS adp_data;

CREATE TABLE players (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  position TEXT NOT NULL,
  team TEXT NOT NULL,
  projected_points NUMERIC,
  sos_score NUMERIC,
  snap_share NUMERIC,
  injury_risk NUMERIC,
  consistency_score NUMERIC
);

CREATE TABLE draft_picks (
  id SERIAL PRIMARY KEY,
  player_id INTEGER REFERENCES players(id),
  pick_number INTEGER,
  round INTEGER,
  drafter TEXT
);

CREATE TABLE adp_data (
  player_name TEXT NOT NULL,
  position TEXT,
  team TEXT,
  adp REAL
);
