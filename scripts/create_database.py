import sqlite3
from pathlib import Path


BASE_DIR = Path(__file__).resolve().parents[1]
DB_PATH = BASE_DIR / "database" / "inventory.db"
SCHEMA_PATH = BASE_DIR / "database" / "schema.sql"
SAMPLE_DATA_PATH = BASE_DIR / "database" / "sample_data.sql"


def main():
    DB_PATH.parent.mkdir(parents=True, exist_ok=True)
    if DB_PATH.exists():
        DB_PATH.unlink()

    with sqlite3.connect(DB_PATH) as conn:
        conn.execute("PRAGMA foreign_keys = ON")
        conn.executescript(SCHEMA_PATH.read_text(encoding="utf-8"))
        conn.executescript(SAMPLE_DATA_PATH.read_text(encoding="utf-8"))

    print(f"Database created: {DB_PATH}")


if __name__ == "__main__":
    main()
