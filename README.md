# Smart Inventory Management System

Project Type: Information Systems Portfolio Project

Technologies: SQL | SQLite | Python | Flask | Chart.js | Database Design | CRUD | Inventory Analytics

## Project Overview

Smart Inventory Management System is a web-based inventory application for a small business. It helps users manage products, suppliers, stock movements, low-stock alerts, and operational inventory reports from one clean Flask dashboard.

## Business Problem

Small businesses often track inventory with disconnected spreadsheets, which makes it difficult to know what is in stock, which products need reordering, and how suppliers contribute to inventory value. This system centralizes inventory data in a normalized SQLite database and provides dashboards and reports for faster operational decisions.

## Features

- Product CRUD with SKU uniqueness, category assignment, supplier assignment, prices, reorder levels, and stock status.
- Supplier CRUD with contact details, city, status, and product count.
- Stock transactions for IN, OUT, and ADJUSTMENT movements.
- Automatic current stock updates after each stock transaction.
- Negative inventory prevention.
- Low-stock alerts based on reorder levels.
- CSV report exports for inventory, low stock, suppliers, and stock movement.
- SQL analysis scripts for command-line reporting.

## Export Formats

- CSV
- Excel (.xlsx)

## Dashboard

The `/dashboard` page includes:

- KPI cards for total products, suppliers, stock value, low-stock items, and stock movements.
- Chart.js visualizations for stock by category, inventory value by category, top products by value, monthly stock in vs stock out, and supplier product count.
- Filter bar for category, supplier, and transaction type.
- Low-stock, recent transactions, and top-value product tables.

## Screenshots

### Dashboard Overview
![Dashboard Overview](screenshots/dashboard-overview.png)

### Products Management
![Products Management](screenshots/products-management.png)

### Suppliers Directory
![Suppliers Directory](screenshots/suppliers-directory.png)

### Stock Transactions
![Stock Transactions](screenshots/stock-transactions.png)

### Reports Center
![Reports Center](screenshots/reports-center.png)

## Technologies

- Python
- Flask
- SQLite
- SQL
- HTML
- CSS
- JavaScript
- Chart.js

## Database Entities

- `categories`
- `suppliers`
- `products`
- `stock_transactions`
- `purchase_orders`
- `purchase_order_items`
- `users`

## ERD

See [docs/erd.md](docs/erd.md) for the text-based ERD and relationship details.

## How to Run

1. Create and activate a virtual environment.

```bash
python -m venv venv
venv\Scripts\activate
```

2. Install dependencies.

```bash
pip install -r requirements.txt
```

3. Create the local SQLite database.

```bash
python scripts/create_database.py
```

4. Start the Flask application.

```bash
python app.py
```

5. Open the dashboard.

```text
http://127.0.0.1:5000/dashboard
```

## Project Structure

```text
smart-inventory-management-system/
|-- app.py
|-- requirements.txt
|-- README.md
|-- .gitignore
|-- database/
|   |-- schema.sql
|   |-- sample_data.sql
|   |-- queries.sql
|-- scripts/
|   |-- create_database.py
|   |-- run_queries.py
|   |-- export_reports.py
|-- templates/
|   |-- base.html
|   |-- dashboard.html
|   |-- products.html
|   |-- suppliers.html
|   |-- transactions.html
|   |-- reports.html
|-- static/
|   |-- style.css
|   |-- dashboard.js
|-- docs/
|   |-- requirements.md
|   |-- business_rules.md
|   |-- erd.md
|   |-- data_dictionary.md
|   |-- system_design.md
|   |-- sql_queries_explained.md
|-- output/
|   |-- .gitkeep
|-- screenshots/
|   |-- .gitkeep
```

## Future Improvements

- Add authentication and role-based permissions.
- Add purchase order receiving workflow that automatically creates stock IN transactions.
- Add barcode scanning support.
- Add audit logs for inventory changes.
- Add PDF report exports.
- Add deployment configuration for a cloud platform.

## Author

Sultan Aljobran

GitHub:
https://github.com/sultanaljobran-spec
