const express = require('express');
const cors = require('cors');
require('dotenv').config();
const pool = require('./db');
const { getSmartRecommendation } = require('./services/recommendationService');

const app = express();
const PORT = process.env.PORT || 5000;

// Allow both localhost development and production origins
const allowedOrigins = [
  'http://localhost:3000',          // React development server
  'http://127.0.0.1:3000',         // Alternative localhost
  'https://frontend-tawny-nine-64.vercel.app'  // Keep for potential future deployment
];

app.use(cors({
  origin: function (origin, callback) {
    // Allow requests with no origin (like mobile apps or curl requests)
    if (!origin) return callback(null, true);
    if (allowedOrigins.indexOf(origin) !== -1) {
      callback(null, true);
    } else {
      callback(new Error('Not allowed by CORS'));
    }
  },
  methods: ['GET','POST','PUT','PATCH','DELETE','OPTIONS'],
  allowedHeaders: ['Content-Type', 'Authorization'],
  credentials: true,
  optionsSuccessStatus: 204
}));

// Ensure OPTIONS gets handled for all routes
app.options('*', cors());

app.use(express.json());

// --- routes (unchanged except optional POST alias for reset) ---

app.get('/available-players', async (req, res) => {
  try {
    const result = await pool.query(`
      SELECT * FROM players WHERE id NOT IN (SELECT player_id FROM draft_picks)
    `);
    res.json(result.rows);
  } catch (err) {
    console.error(err);
    res.status(500).send('Server error');
  }
});

app.get('/my-team', async (req, res) => {
  const drafter = req.query.drafter || 'You';
  try {
    const result = await pool.query(`
      SELECT players.*
      FROM draft_picks
      JOIN players ON draft_picks.player_id = players.id
      WHERE drafter = $1
      ORDER BY pick_number
    `, [drafter]);
    res.json(result.rows);
  } catch (err) {
    console.error(err);
    res.status(500).send('Server error');
  }
});

app.get('/draft-board', async (req, res) => {
  try {
    const result = await pool.query(`
      SELECT draft_picks.round, draft_picks.pick_number, draft_picks.drafter, players.*
      FROM draft_picks
      JOIN players ON draft_picks.player_id = players.id
      ORDER BY draft_picks.pick_number
    `);
    res.json(result.rows);
  } catch (err) {
    console.error(err);
    res.status(500).send('Server error');
  }
});

app.post('/draft-picks', async (req, res) => {
  const { player_id, pick_number, round, drafter } = req.body;
  try {
    await pool.query(
      'INSERT INTO draft_picks (player_id, pick_number, round, drafter) VALUES ($1, $2, $3, $4)',
      [player_id, pick_number, round, drafter]
    );
    res.status(201).json({ message: 'Draft pick saved' });
  } catch (err) {
    console.error(err);
    res.status(500).send('Server error');
  }
});

// Reset draft (keep DELETE; optionally add POST alias for convenience)
app.delete('/reset-draft', async (req, res) => {
  try {
    await pool.query('DELETE FROM draft_picks');
    res.status(200).json({ message: 'Draft reset' });
  } catch (err) {
    console.error(err);
    res.status(500).send('Server error');
  }
});
// Optional POST alias so the frontend can call POST without changing CORS behavior
app.post('/reset-draft', async (req, res) => {
  try {
    await pool.query('DELETE FROM draft_picks');
    res.status(200).json({ message: 'Draft reset' });
  } catch (err) {
    console.error(err);
    res.status(500).send('Server error');
  }
});

app.get('/recommendation', async (req, res) => {
  try {
    const recommendation = await getSmartRecommendation();
    res.json(recommendation || { message: 'No players available' });
  } catch (err) {
    console.error(err);
    res.status(500).send('Server error');
  }
});

app.listen(PORT, () => console.log(`Server running on port ${PORT}`));
