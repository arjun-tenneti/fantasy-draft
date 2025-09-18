// src/db.js
require('dotenv').config();
const { Pool } = require('pg');

if (!process.env.DATABASE_URL) {
  console.error('Missing DATABASE_URL');
}

// Determine SSL configuration based on environment
let ssl = false;
let isLocal = false;

try {
  const u = new URL(process.env.DATABASE_URL);
  isLocal = u.hostname === 'localhost' || u.hostname === '127.0.0.1';
  
  if (isLocal) {
    ssl = false;  // Local PostgreSQL doesn't need SSL
    console.log('Using local PostgreSQL database');
  } else if (u.hostname.endsWith('.railway.internal')) {
    ssl = false;  // Railway internal connections don't need SSL
  } else {
    ssl = { rejectUnauthorized: false };  // External connections need SSL
  }
  
  console.log('DB host:', u.hostname, 'SSL:', !!ssl);
} catch (e) {
  // If DATABASE_URL isn't a standard URL, assume it needs SSL
  ssl = { rejectUnauthorized: false };
  console.log('Could not parse DATABASE_URL, using SSL');
}

const pool = new Pool({
  connectionString: process.env.DATABASE_URL,
  ssl: ssl,
  keepAlive: true,
  max: isLocal ? 10 : 3,  // More connections for local development
  idleTimeoutMillis: 30000,
  connectionTimeoutMillis: 10000,
});

pool.on('error', (err) => console.error('PG pool error:', err.message));

// Health check
pool.query('SELECT 1').then(() => console.log('Database connection successful'))
  .catch(e => console.error('Database connection failed:', e.message));

module.exports = pool;
