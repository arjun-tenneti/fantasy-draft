// backend/scripts/dbReset.js
// Resets and seeds the database from database/schema.sql and database/dump.sql
require('dotenv').config({ path: require('path').join(__dirname, '..', '.env') });
const fs = require('fs');
const path = require('path');
const { Client } = require('pg');

async function run() {
  const dbUrl = process.env.DATABASE_URL;
  if (!dbUrl) {
    console.error('DATABASE_URL is not set in backend/.env');
    process.exit(1);
  }

  const client = new Client({ connectionString: dbUrl });
  try {
    await client.connect();

    const schemaPath = path.join(__dirname, '..', '..', 'database', 'schema.sql');
    const dumpPath = path.join(__dirname, '..', '..', 'database', 'dump.sql');

    console.log('Applying schema:', schemaPath);
    const schemaSql = fs.readFileSync(schemaPath, 'utf8');
    await client.query(schemaSql);
    console.log('Schema applied.');

    if (fs.existsSync(dumpPath)) {
      console.log('Loading data dump:', dumpPath);
      let dumpSql = fs.readFileSync(dumpPath, 'utf8');
      
      // Extract only COPY statements and their data from the dump
      const lines = dumpSql.split('\n');
      let currentCopyStatement = '';
      let inCopyData = false;
      
      for (let i = 0; i < lines.length; i++) {
        const line = lines[i];
        
        if (line.startsWith('COPY ')) {
          // Start of a COPY statement
          currentCopyStatement = line;
          inCopyData = true;
          console.log('Processing:', line);
          
          // Collect all data lines until we hit \.
          const dataLines = [];
          i++; // Move to next line after COPY statement
          
          while (i < lines.length && lines[i] !== '\\.') {
            if (lines[i].trim() !== '') {
              dataLines.push(lines[i]);
            }
            i++;
          }
          
          // Execute the COPY statement with data
          if (dataLines.length > 0) {
            try {
              // Convert tab-separated data to INSERT statements
              const tableMatch = currentCopyStatement.match(/COPY (\S+)/);
              const columnsMatch = currentCopyStatement.match(/\(([^)]+)\)/);
              
              if (!tableMatch || !columnsMatch) {
                console.warn('Could not parse COPY statement:', currentCopyStatement);
                break;
              }
              
              const tableName = tableMatch[1];
              const columns = columnsMatch[1];
              
              for (const dataLine of dataLines) {
                const values = dataLine.split('\t').map(val => {
                  if (val === '\\N') return 'NULL';
                  return `'${val.replace(/'/g, "''")}'`; // Escape single quotes
                });
                
                const insertSql = `INSERT INTO ${tableName} (${columns}) VALUES (${values.join(', ')})`;
                await client.query(insertSql);
              }
              console.log(`Loaded ${dataLines.length} rows into ${tableName}`);
            } catch (err) {
              console.warn(`Failed to load data:`, err.message);
            }
          }
        }
      }
    } else {
      console.log('No dump.sql found; schema only.');
    }

    console.log('Database reset complete.');
  } catch (err) {
    console.error('DB reset failed:', err.message);
    process.exitCode = 1;
  } finally {
    await client.end();
  }
}

run();
