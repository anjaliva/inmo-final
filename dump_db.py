import sqlite3

conn = sqlite3.connect('inmo.db')
tables = conn.execute("SELECT name FROM sqlite_master WHERE type='table'").fetchall()

print("Database Contents:\n")

for table in tables:
    t = table[0]
    print(f"--- Table: {t} ---")
    cols = [c[1] for c in conn.execute(f"PRAGMA table_info({t})").fetchall()]
    print(" | ".join(cols))
    print("-" * 40)
    for r in conn.execute(f"SELECT * FROM {t}").fetchall():
        print(" | ".join(map(str, r)))
    print()

conn.close()
