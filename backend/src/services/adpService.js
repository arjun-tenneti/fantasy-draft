const axios = require('axios');
const cheerio = require('cheerio');
require('dotenv').config();
const pool = require('./db');

async function fetchADPData() {
  try {
    const { data } = await axios.get('https://fantasyfootballcalculator.com/adp');
    const $ = cheerio.load(data);
    const players = [];

    $('table tbody tr').each((i, elem) => {
      const player = $(elem).find('td:nth-child(2)').text().trim();
      const position = $(elem).find('td:nth-child(3)').text().trim();
      const team = $(elem).find('td:nth-child(4)').text().trim();
      const adp = parseFloat($(elem).find('td:nth-child(1)').text().trim());
      if (player && adp) players.push({ player, position, team, adp });
    });

    return players;
  } catch (err) {
    console.error('Error fetching ADP data:', err);
    return [];
  }
}

async function saveADPData() {
  const players = await fetchADPData();
  for (const p of players) {
    try {
      await pool.query(
        `INSERT INTO adp_data (player_name, position, team, adp)
         VALUES ($1, $2, $3, $4)
         ON CONFLICT (player_name)
         DO UPDATE SET adp = EXCLUDED.adp, team = EXCLUDED.team, position = EXCLUDED.position`,
        [p.player, p.position, p.team, p.adp]
      );
    } catch (err) {
      console.error('Error saving player:', p.player, err);
    }
  }
  console.log(`Saved ${players.length} ADP records.`);
}

module.exports = { saveADPData };
