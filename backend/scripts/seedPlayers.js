require('dotenv').config({ path: require('path').join(__dirname, '..', '.env') });
const pool = require('../src/db');

const samplePlayers = [
  // QBs
  { name: 'Josh Allen', position: 'QB', team: 'BUF', projected_points: 425, sos_score: 0.98, snap_share: 0.2, injury_risk: 0.6, consistency_score: 0.7 },
  { name: 'Lamar Jackson', position: 'QB', team: 'BAL', projected_points: 410, sos_score: 0.95, snap_share: 0.2, injury_risk: 0.5, consistency_score: 0.8 },
  { name: 'Jalen Hurts', position: 'QB', team: 'PHI', projected_points: 395, sos_score: 0.92, snap_share: 0.2, injury_risk: 0.4, consistency_score: 0.7 },
  
  // RBs
  { name: 'Christian McCaffrey', position: 'RB', team: 'SF', projected_points: 320, sos_score: 0.88, snap_share: 0.8, injury_risk: 0.6, consistency_score: 0.9 },
  { name: 'Saquon Barkley', position: 'RB', team: 'PHI', projected_points: 310, sos_score: 0.85, snap_share: 0.75, injury_risk: 0.5, consistency_score: 0.8 },
  { name: 'Bijan Robinson', position: 'RB', team: 'ATL', projected_points: 290, sos_score: 0.82, snap_share: 0.7, injury_risk: 0.3, consistency_score: 0.7 },
  { name: 'Derrick Henry', position: 'RB', team: 'BAL', projected_points: 285, sos_score: 0.80, snap_share: 0.65, injury_risk: 0.4, consistency_score: 0.8 },
  
  // WRs
  { name: 'Tyreek Hill', position: 'WR', team: 'MIA', projected_points: 280, sos_score: 0.90, snap_share: 0.85, injury_risk: 0.3, consistency_score: 0.8 },
  { name: 'CeeDee Lamb', position: 'WR', team: 'DAL', projected_points: 275, sos_score: 0.88, snap_share: 0.9, injury_risk: 0.2, consistency_score: 0.9 },
  { name: 'Ja\'Marr Chase', position: 'WR', team: 'CIN', projected_points: 270, sos_score: 0.87, snap_share: 0.85, injury_risk: 0.3, consistency_score: 0.8 },
  { name: 'Justin Jefferson', position: 'WR', team: 'MIN', projected_points: 265, sos_score: 0.86, snap_share: 0.9, injury_risk: 0.2, consistency_score: 0.9 },
  
  // TEs
  { name: 'Travis Kelce', position: 'TE', team: 'KC', projected_points: 220, sos_score: 0.85, snap_share: 0.8, injury_risk: 0.3, consistency_score: 0.9 },
  { name: 'Mark Andrews', position: 'TE', team: 'BAL', projected_points: 200, sos_score: 0.80, snap_share: 0.75, injury_risk: 0.4, consistency_score: 0.7 },
  { name: 'George Kittle', position: 'TE', team: 'SF', projected_points: 190, sos_score: 0.78, snap_share: 0.7, injury_risk: 0.5, consistency_score: 0.6 },
  
  // K
  { name: 'Justin Tucker', position: 'K', team: 'BAL', projected_points: 140, sos_score: 0.75, snap_share: 0.1, injury_risk: 0.1, consistency_score: 0.9 },
  { name: 'Harrison Butker', position: 'K', team: 'KC', projected_points: 135, sos_score: 0.73, snap_share: 0.1, injury_risk: 0.1, consistency_score: 0.8 },
  
  // DEF
  { name: 'San Francisco 49ers', position: 'DEF', team: 'SF', projected_points: 130, sos_score: 0.80, snap_share: 1.0, injury_risk: 0.2, consistency_score: 0.7 },
  { name: 'Pittsburgh Steelers', position: 'DEF', team: 'PIT', projected_points: 125, sos_score: 0.78, snap_share: 1.0, injury_risk: 0.2, consistency_score: 0.6 }
];

async function seedPlayers() {
  try {
    console.log('Seeding players...');
    
    for (const player of samplePlayers) {
      await pool.query(
        'INSERT INTO players (name, position, team, projected_points, sos_score, snap_share, injury_risk, consistency_score) VALUES ($1, $2, $3, $4, $5, $6, $7, $8)',
        [player.name, player.position, player.team, player.projected_points, player.sos_score, player.snap_share, player.injury_risk, player.consistency_score]
      );
    }
    
    console.log(`Seeded ${samplePlayers.length} players successfully!`);
    
    const result = await pool.query('SELECT COUNT(*) FROM players');
    console.log('Total players in database:', result.rows[0].count);
    
  } catch (err) {
    console.error('Error seeding players:', err.message);
  } finally {
    await pool.end();
  }
}

seedPlayers();
