import csv
import sqlite3
from pathlib import Path


BASE_DIR = Path(__file__).resolve().parents[1]
DB_PATH = BASE_DIR / "database" / "inventory.db"
OUTPUT_DIR = BASE_DIR / "output"


REPORTS = {
    "inventory_summary_report.csv": """
        SELECT c.category_name, COUNT(p.product_id) AS product_count,
               COALESCE(SUM(p.current_stock), 0) AS total_units,
               ROUND(COALESCE(SUM(p.current_stock * p.unit_price), 0), 2) AS retail_stock_value,
               ROUND(COALESCE(SUM(p.current_stock * p.cost_price), 0), 2) AS cost_stock_value
        FROM categories c
        LEFT JOIN products p ON p.category_id = c.category_id
        GROUP BY c.category_id
        ORDER BY retail_stock_value DESC
    """,
    "low_stock_report.csv": """
        SELECT p.sku, p.product_name, c.category_name, s.supplier_name,
               p.current_stock, p.reorder_level
        FROM products p
        JOIN categories c ON c.category_id = p.category_id
        JOIN suppliers s ON s.supplier_id = p.supplier_id
        WHERE p.current_stock <= p.reorder_level
        ORDER BY p.current_stock ASC
    """,
    "supplier_product_report.csv": """
        SELECT s.supplier_name, s.contact_person, s.email, s.city, s.status,
               COUNT(p.product_id) AS product_count
        FROM suppliers s
        LEFT JOIN products p ON p.supplier_id = s.supplier_id
        GROUP BY s.supplier_id
        ORDER BY product_count DESC
    """,
    "stock_movement_report.csv": """
        SELECT strftime('%Y-%m', transaction_date) AS month,
               SUM(CASE WHEN transaction_type = 'IN' THEN quantity ELSE 0 END) AS stock_in,
               ABS(SUM(CASE WHEN transaction_type = 'OUT' THEN quantity ELSE 0 END)) AS stock_out,
               SUM(CASE WHEN transaction_type = 'ADJUSTMENT' THEN quantity ELSE 0 END) AS adjustments
        FROM stock_transactions
        GROUP BY strftime('%Y-%m', transaction_date)
        ORDER BY month
    """,
}


def write_report(path, rows):
    with path.open("w", newline="", encoding="utf-8") as file:
        if rows:
            writer = csv.DictWriter(file, fieldnames=rows[0].keys())
            writer.writeheader()
            writer.writerows([dict(row) for row in rows])


def main():
    if not DB_PATH.exists():
        raise SystemExit("Database not found. Run: python scripts/create_database.py")

    OUTPUT_DIR.mkdir(exist_ok=True)
    with sqlite3.connect(DB_PATH) as conn:
        conn.row_factory = sqlite3.Row
        for filename, query in REPORTS.items():
            path = OUTPUT_DIR / filename
            write_report(path, conn.execute(query).fetchall())
            print(f"Exported {path}")


if __name__ == "__main__":
    main()
