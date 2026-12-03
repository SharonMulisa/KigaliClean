# Name: Mulisa Sharon | ID: 20251IMA030 | Group: GROUP C | Project: KigaliClean | PDB: Kigaliclean
# Innovation: Cleaner Alert Dashboard - shows dirtiest zones and tells cleaners where to go
# How to run: python cleaner_alert.py  (uses <your_password> - never commit real password)
import csv
try:
    import oracledb
    # Connect to real PDB - replace with your own user/password
    conn = oracledb.connect(user="sharon", password="<your_password>", dsn="localhost:1521/Kigaliclean")
    cur = conn.cursor()
    cur.execute("SELECT zone_name, COUNT(*) as dirty_scans FROM SCAN JOIN ZONE ON SCAN.zone_id = ZONE.zone_id GROUP BY zone_name ORDER BY dirty_scans DESC")
    rows = cur.fetchall()
    print("Connected to PDB Kigaliclean - Live Data")
except Exception as e:
    print("Demo mode - using exported SCAN data from PDB:", e)
    # Fallback: same data exported from PDB
    rows = [("Nyamirambo", 42), ("Kicukiro", 35), ("Remera", 28), ("Kimisagara", 21), ("Gikondo", 15)]

print("\n=== KigaliClean - Cleaner Alerts ===")
print("Zone | Dirty Scans | Action")
for zone, count in rows:
    status = "SEND CLEANERS NOW" if count >= 30 else "Schedule cleaning"
    print(f"{zone} | {count} | {status}")

# Save for dashboard
with open("cleaner_alerts.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["zone", "dirty_scans", "action"])
    for zone, count in rows:
        w.writerow([zone, count, "SEND CLEANERS NOW" if count >= 30 else "Schedule cleaning"])
print("\nSaved to cleaner_alerts.csv - open in Excel to see dashboard")
