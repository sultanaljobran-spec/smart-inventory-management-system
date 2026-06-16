import sqlite3
from pathlib import Path


BASE_DIR = Path(__file__).resolve().parents[1]
DB_PATH = BASE_DIR / "database" / "inventory.db"


QUERIES = {
    "Inventory Summary by Category": """
        SELECT c.category_name, COUNT(p.product_id) AS product_count,
               COALESCE(SUM(p.current_stock), 0) AS total_units,
               ROUND(COALESCE(SUM(p.current_stock * p.unit_price), 0), 2) AS retail_stock_value
        FROM categories c
        LEFT JOIN products p ON p.category_id = c.category_id
        GROUP BY c.category_id
        ORDER BY retail_stock_value DESC
    """,
    "Low Stock Alert": """
        SELECT p.sku, p.product_name, p.current_stock, p.reorder_level
        FROM products p
        WHERE p.current_stock <= p.reorder_level
        ORDER BY p.current_stock
    """,
    "Monthly Stock Movement": """
        SELECT strftime('%Y-%m', transaction_date) AS month,
               SUM(CASE WHEN transaction_type = 'IN' THEN quantity ELSE 0 END) AS stock_in,
               ABS(SUM(CASE WHEN transaction_type = 'OUT' THEN quantity ELSE 0 END)) AS stock_out,
               SUM(CASE WHEN transaction_type = 'ADJUSTMENT' THEN quantity ELSE 0 END) AS adjustments
        FROM stock_transactions
        GROUP BY strftime('%Y-%m', transaction_date)
        ORDER BY month
    """,
}


def print_rows(title, rows):
    print(f"\n{title}")
    print("-" * len(title))
    if not rows:
        print("No rows found.")
        return
    headers = rows[0].keys()
    print(" | ".join(headers))
    for row in rows:
        print(" | ".join(str(row[key]) for key in headers))


def main():
    if not DB_PATH.exists():
        raise SystemExit("Database not found. Run: python scripts/create_database.py")

    with sqlite3.connect(DB_PATH) as conn:
        conn.row_factory = sqlite3.Row
        for title, query in QUERIES.items():
            print_rows(title, conn.execute(query).fetchall())


if __name__ == "__main__":
    main()
