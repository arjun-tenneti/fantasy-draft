import pandas as pd
import psycopg2

# Load projection data from CSV
df = pd.read_csv("projections.csv")

# Connect to PostgreSQL
conn = psycopg2.connect(
    "postgresql://postgres:thebestaj@localhost:5432/fantasy_draft"
)
cur = conn.cursor()

# Loop through CSV rows and update players
for _, row in df.iterrows():
    cur.execute(
        "UPDATE players SET projected_points = %s WHERE name = %s",
        (row['projected_points'], row['name'])
    )

conn.commit()
cur.close()
conn.close()

print("✅ Projected points updated from CSV successfully.")
