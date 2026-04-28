// backend/db.js — compatible PostgreSQL (production) + SQLite (local)
const knex = require('knex');
const { DATABASE_URL } = require('./config');

const isSqlite = DATABASE_URL && DATABASE_URL.startsWith('sqlite:');
const sqliteFile = isSqlite ? DATABASE_URL.replace(/^sqlite:/, '') : null;

const db = knex(
  isSqlite
    ? {
        client: 'sqlite3',
        connection: { filename: sqliteFile },
        useNullAsDefault: true,
      }
    : {
        client: 'pg',
        connection: {
          connectionString: DATABASE_URL,
          ssl: process.env.NODE_ENV === 'production'
            ? { rejectUnauthorized: false }
            : false,
        },
        pool: { min: 2, max: 10 },
      }
);

module.exports = db;
