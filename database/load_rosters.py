import pandas as pd
import psycopg2

df = pd.read_csv("players.csv")
print(f"Loaded {len(df)} rows from players.csv")

conn = psycopg2.connect("postgresql://postgres:thebestaj@localhost:5432/fantasy_draft")
cur = conn.cursor()

cur.execute("TRUNCATE draft_picks, players RESTART IDENTITY CASCADE;")
print("Truncated players and draft_picks tables.")

for idx, row in df.iterrows():
    print(f"Inserting: {row['name']}")
    cur.execute(
        """
        INSERT INTO players
        (name, position, team, projected_points, sos_score, snap_share, injury_risk, consistency_score)
        VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
        """,
        (
            row['name'], row['position'], row['team'],
            row['projected_points'], row['sos_score'], row['snap_share'],
            row['injury_risk'], row['consistency_score']
        )
    )

conn.commit()
cur.close()
conn.close()

print("✅ AI-ready player dataset loaded successfully.")
