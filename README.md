# Fantasy Draft Assistant - Local Setup

This project was previously deployed with a split setup (Vercel frontend + Railway backend). It has now been configured to run entirely on your local machine.

## What changed
- Frontend API calls in `frontend/src/App.js` now target `http://localhost:5000` by default. You can override with `REACT_APP_API_URL`.
- Backend CORS in `backend/src/index.js` now allows `http://localhost:3000` during development.
- Database configuration in `backend/src/db.js` auto-detects local PostgreSQL and disables SSL when using `localhost`.
- Added `backend/scripts/dbReset.js` and convenient `npm` scripts for database reset and development.
- Added a root `package.json` with scripts to run frontend and backend together.

## Prerequisites
- Node.js 18+ (16+ should work, 18 LTS recommended)
- npm 8+
- PostgreSQL 14+ running locally

## Database setup
1. Create a local database (from a terminal or pgAdmin):
   ```sql
   CREATE DATABASE fantasy_draft;
   ```
2. Ensure your backend `.env` points to that database. See `backend/.env`:
   ```env
   DATABASE_URL=postgresql://postgres:thebestaj@localhost:5432/fantasy_draft
   PORT=5000
   ```
   Adjust username/password/port as needed for your local PostgreSQL.
3. Reset and seed the database using the provided scripts:
   - From repo root:
     ```bash
     npm run db:reset
     ```
   This applies `database/schema.sql` and then loads `database/dump.sql` if present.

## Install dependencies
From repo root, run:
```bash
npm run install-all
```
This installs dependencies in root, `backend/`, and `frontend/`.

## Run locally
- Development (runs both backend on 5000 and frontend on 3000):
  ```bash
  npm run dev
  ```
- Run only backend:
  ```bash
  npm run backend
  ```
- Run only frontend:
  ```bash
  npm run frontend
  ```

Open the app at:
- Frontend: http://localhost:3000
- Backend API: http://localhost:5000

## Environment variables
- Frontend: You can create `frontend/.env` and set:
  ```env
  REACT_APP_API_URL=http://localhost:5000
  ```
  If not set, the frontend defaults to `http://localhost:5000`.

- Backend: Configure `backend/.env` as shown above.

## Optional cleanup
These files are no longer required for local-only development and can be removed if you prefer:
- `frontend/vercel.json`
- `frontend/.vercel/`

(They were left in place in case you want to redeploy later.)

## Common issues
- CORS error from the browser: Ensure you are accessing the frontend at `http://localhost:3000` and backend is running at `http://localhost:5000`.
- DB connection error: Verify `backend/.env` `DATABASE_URL` is correct and that PostgreSQL is running. Try `npm run db:reset`.
- Port in use: Stop any other processes using 3000/5000 or change `PORT` in `backend/.env` and `REACT_APP_API_URL` accordingly.

## Project structure
- Frontend (React): `frontend/`
- Backend (Express + PostgreSQL): `backend/`
- Database SQL: `database/` (contains `schema.sql` and optional `dump.sql`)

## Scripts reference
- Root:
  - `npm run dev` — run frontend & backend together
  - `npm run backend` — run backend only
  - `npm run frontend` — run frontend only
  - `npm run db:reset` — reset/seed database via backend script
  - `npm run install-all` — install deps in root, backend, frontend
- Backend:
  - `npm start` — run backend
  - `npm run dev` — run backend with nodemon
  - `npm run db:reset` — reset/seed database

Enjoy drafting!
