require('dotenv').config();
const axios = require('axios');
const csv = require('csv-parser');
const { Readable } = require('stream');
const pool = require('./db');

async function fetchAndStoreADP() {
  try {
    const res = await axios.get('https://fantasyfootballcalculator.com/adp/csv/ppr.csv?teams=10&position=all');
    const csvData = res.data;
    const players = [];

    const lines = csvData.split('\n');
    const dataStartIndex = lines.findIndex(line => line.startsWith('ADP,'));
    const cleanCsv = lines.slice(dataStartIndex).join('\n');

    await new Promise((resolve, reject) => {
      Readable.from(cleanCsv)
        .pipe(csv())
        .on('data', (row) => {
          const playerName = row['Name']?.trim();
          const adp = parseFloat(row['ADP']);
          if (playerName && !isNaN(adp)) {
            players.push({ name: playerName, adp });
          }
        })
        .on('end', resolve)
        .on('error', reject);
    });

    await pool.query('TRUNCATE adp_data');

    for (const player of players) {
      await pool.query(
        'INSERT INTO adp_data (player_name, adp) VALUES ($1, $2)',
        [player.name, player.adp]
      );
    }

    console.log(`✅ Successfully populated ADP for ${players.length} players.`);
  } catch (err) {
    console.error('❌ Error fetching/storing ADP:', err);
  }
}

fetchAndStoreADP();
