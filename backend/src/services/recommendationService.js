const pool = require('../db');

const NUM_TEAMS = 12;
const YOUR_TEAM = 'You';

const rosterTargets = {
  QB: 1,
  RB: 2,
  WR: 2,
  TE: 1,
  FLEX: 1,
  K: 1,
  DEF: 1
};

async function getSmartRecommendation() {
  const totalPicksResult = await pool.query('SELECT COUNT(*) FROM draft_picks');
  const pickCount = parseInt(totalPicksResult.rows[0].count);
  const round = Math.floor(pickCount / NUM_TEAMS) + 1;

  const teamCompResult = await pool.query(`
    SELECT players.position, COUNT(*) AS count
    FROM draft_picks
    JOIN players ON draft_picks.player_id = players.id
    WHERE drafter = $1
    GROUP BY players.position
  `, [YOUR_TEAM]);

  const teamComp = {};
  teamCompResult.rows.forEach(row => {
    teamComp[row.position] = parseInt(row.count);
  });

  const availPlayers = await pool.query(`
      SELECT p.*, a.adp
      FROM players p
      LEFT JOIN adp_data a ON LOWER(p.name) = LOWER(a.player_name)
      WHERE p.id NOT IN (SELECT player_id FROM draft_picks)
  `);

  let bestNonQB = null;
  let bestQB = null;

  availPlayers.rows.forEach(player => {
    let score =
      player.projected_points * 0.4 +
      player.snap_share * 50 -
      player.injury_risk * 20 +
      player.sos_score * 10 -
      player.consistency_score * 10;

    if (player.adp && player.adp > 0) {
      score += 100 / player.adp;
    }

    const draftedCount = teamComp[player.position] || 0;
    const targetCount = rosterTargets[player.position] || 99;

    if (draftedCount < targetCount) {
      score += 40;
    } else if (['RB', 'WR', 'TE'].includes(player.position) && (teamComp['FLEX'] || 0) < 1) {
      score += 20;
    }

    if (player.position === 'RB' && round <= 2) score += 50;
    if (player.position === 'WR' && round <= 4) score += 30;
    if (player.position === 'QB' && round <= 6) score -= 30;
    if (player.position === 'K' && round <= 12) score -= 50;
    if ((player.position === 'DEF' || player.position === 'D/ST') && round <= 12) score -= 50;

    if (player.position !== 'QB') {
      if (!bestNonQB || score > bestNonQB.score) {
        bestNonQB = { ...player, score };
      }
    } else {
      if (!bestQB || score > bestQB.score) {
        bestQB = { ...player, score };
      }
    }
  });

  let recommendation = null;
  if (round < 5) {
    recommendation = bestNonQB;
  } else {
    const strongRoster = (teamComp['RB'] || 0) >= 2 && (teamComp['WR'] || 0) >= 2;
    const margin = bestQB && bestNonQB ? bestQB.score - bestNonQB.score : -Infinity;

    recommendation = (strongRoster && margin > 20) ? bestQB : bestNonQB;
  }

  return recommendation || null;
}

module.exports = { getSmartRecommendation };
