-- migrations.sql — Compatible PostgreSQL ET SQLite
-- PostgreSQL utilise SERIAL au lieu de INTEGER AUTOINCREMENT

-- Table utilisateurs
CREATE TABLE IF NOT EXISTS users (
  id            SERIAL PRIMARY KEY,
  name          TEXT,
  email         TEXT UNIQUE NOT NULL,
  password_hash TEXT NOT NULL,
  phone         TEXT,
  created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Table annonces
CREATE TABLE IF NOT EXISTS ads (
  id          SERIAL PRIMARY KEY,
  user_id     INTEGER REFERENCES users(id) ON DELETE CASCADE,
  title       TEXT NOT NULL,
  description TEXT,
  category    TEXT,
  price       INTEGER DEFAULT 0,
  location    TEXT,
  photos      TEXT,
  reported    INTEGER DEFAULT 0,
  created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Table paiements
CREATE TABLE IF NOT EXISTS payments (
  id             SERIAL PRIMARY KEY,
  ad_id          INTEGER REFERENCES ads(id) ON DELETE SET NULL,
  user_id        INTEGER REFERENCES users(id) ON DELETE SET NULL,
  phone          TEXT,
  amount         INTEGER,
  provider       TEXT,
  status         TEXT DEFAULT 'PENDING',
  transaction_id TEXT UNIQUE,
  created_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
