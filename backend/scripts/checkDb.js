require('dotenv').config({ path: require('path').join(__dirname, '..', '.env') });
const pool = require('../src/db');

async function checkDb() {
  try {
    const playersResult = await pool.query('SELECT COUNT(*) FROM players');
    console.log('Players count:', playersResult.rows[0].count);
    
    const sampleResult = await pool.query('SELECT * FROM players LIMIT 3');
    console.log('Sample players:', sampleResult.rows);
    
    const adpResult = await pool.query('SELECT COUNT(*) FROM adp_data');
    console.log('ADP data count:', adpResult.rows[0].count);
  } catch (err) {
    console.error('Error:', err.message);
  } finally {
    await pool.end();
  }
}

checkDb();
