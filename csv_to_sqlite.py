import pandas as pd
import sqlite3

# Read CSV files
playdata = pd.read_csv('playdata.csv')
roster = pd.read_csv('roster.csv')

# Convert columns to numeric where possible (for both DataFrames)
for df in [playdata, roster]:
    for col in df.columns:
        df[col] = pd.to_numeric(df[col], errors='ignore')

# Create SQLite database and write tables
conn = sqlite3.connect('nfl_steelers.db')
playdata.to_sql('playdata', conn, if_exists='replace', index=False)
roster.to_sql('roster', conn, if_exists='replace', index=False)
conn.close()

print('Database nfl_steelers.db created with tables: playdata, roster')
