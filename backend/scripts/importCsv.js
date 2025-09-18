require('dotenv').config({ path: require('path').join(__dirname, '..', '.env') });
const fs = require('fs');
const path = require('path');
const csv = require('csv-parser');
const pool = require('../src/db');

async function importPlayersFromCsv() {
  const csvPath = path.join(__dirname, '..', '..', 'database', 'players.csv');
  
  if (!fs.existsSync(csvPath)) {
    console.error('CSV file not found at:', csvPath);
    process.exit(1);
  }

  try {
    // Clear existing players first
    console.log('Clearing existing players...');
    await pool.query('DELETE FROM draft_picks'); // Clear picks first due to foreign key
    await pool.query('DELETE FROM players');
    console.log('Existing players cleared.');

    const players = [];
    
    // Read CSV file
    console.log('Reading CSV file:', csvPath);
    
    return new Promise((resolve, reject) => {
      fs.createReadStream(csvPath)
        .pipe(csv())
        .on('data', (row) => {
          // Convert CSV row to match our database schema
          const player = {
            name: row.name,
            position: row.position,
            team: row.team,
            projected_points: parseFloat(row.projected_points) || 0,
            sos_score: parseFloat(row.sos_score) || 0,
            snap_share: parseFloat(row.snap_share) || 0,
            injury_risk: parseFloat(row.injury_risk) || 0,
            consistency_score: parseFloat(row.consistency_score) || 0
          };
          players.push(player);
        })
        .on('end', async () => {
          try {
            console.log(`Parsed ${players.length} players from CSV`);
            
            // Insert players into database
            let insertedCount = 0;
            for (const player of players) {
              try {
                await pool.query(
                  'INSERT INTO players (name, position, team, projected_points, sos_score, snap_share, injury_risk, consistency_score) VALUES ($1, $2, $3, $4, $5, $6, $7, $8)',
                  [player.name, player.position, player.team, player.projected_points, player.sos_score, player.snap_share, player.injury_risk, player.consistency_score]
                );
                insertedCount++;
              } catch (err) {
                console.warn(`Failed to insert player ${player.name}:`, err.message);
              }
            }
            
            console.log(`Successfully imported ${insertedCount} players!`);
            
            // Show summary by position
            const summary = await pool.query(`
              SELECT position, COUNT(*) as count 
              FROM players 
              GROUP BY position 
              ORDER BY position
            `);
            
            console.log('\nPlayers by position:');
            summary.rows.forEach(row => {
              console.log(`  ${row.position}: ${row.count}`);
            });
            
            const total = await pool.query('SELECT COUNT(*) FROM players');
            console.log(`\nTotal players: ${total.rows[0].count}`);
            
            await pool.end();
            resolve();
          } catch (err) {
            await pool.end();
            reject(err);
          }
        })
        .on('error', async (err) => {
          await pool.end();
          reject(err);
        });
    });
    
  } catch (err) {
    console.error('Import failed:', err.message);
    await pool.end();
  }
}

importPlayersFromCsv();
