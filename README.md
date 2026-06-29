# Smart Inventory Management System

Project Type: Information Systems Portfolio Project

Technologies: SQL | SQLite | Python | Flask | Chart.js | Database Design | CRUD | Inventory Analytics

## Project Overview

Smart Inventory Management System is a database-backed business application for managing inventory operations in a small business environment. The project demonstrates how an information system can support day-to-day workflows such as product maintenance, supplier management, stock transaction processing, low-stock monitoring, SQL reporting, and operational dashboard views.

This project is designed for entry-level IT Applications, Systems Analysis, Database Systems, and Technical Reporting roles. It shows practical skills in CRUD application development, relational database design, business rules, SQL-backed reporting, and user-facing analytics.

## Business Problem

Small businesses often track inventory with disconnected spreadsheets, which makes it difficult to know what is in stock, which products need reordering, and how suppliers contribute to inventory value. This system centralizes inventory data in a normalized SQLite database and provides dashboards and reports for faster operational decisions.

## Features

- Product CRUD with SKU uniqueness, category assignment, supplier assignment, prices, reorder levels, and stock status.
- Supplier CRUD with contact details, city, status, and product count.
- Stock transactions for IN, OUT, and ADJUSTMENT movements.
- Automatic current stock updates after each stock transaction.
- Negative inventory prevention.
- Low-stock alerts based on reorder levels.
- CSV and Excel report exports for inventory, low stock, suppliers, and stock movement.
- SQL analysis scripts for command-line reporting.

## Relevance to IT Applications

This project represents a practical business application rather than only a visual dashboard. It connects user workflows, database records, business rules, and reporting outputs in one working system.

- Business application workflow: users can manage master data, record stock activity, review alerts, and export reports.
- Products and supplier management: products are connected to categories and primary suppliers through relational database keys.
- Stock transaction processing: IN, OUT, and ADJUSTMENT records update current inventory levels.
- Low-stock alerts: products at or below reorder level are highlighted for operational follow-up.
- SQL-backed reporting: reports are generated from SQL queries over normalized tables.
- Operational dashboard views: KPI cards, charts, and tables summarize current inventory status.
- CSV/Excel export for business users: reports can be downloaded for spreadsheet analysis, sharing, or documentation.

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

## Database Design

The system uses a normalized SQLite database to support inventory workflows.

- `categories` organizes products into reporting groups.
- `suppliers` stores vendor contact and status information.
- `products` stores SKU, pricing, reorder level, current stock, category, and supplier data.
- `stock_transactions` records inventory movement and supports stock history reporting.
- `purchase_orders` and `purchase_order_items` model planned purchasing workflows.
- `users` represents application roles for future access control.

Together, these tables support product setup, supplier tracking, stock movement processing, low-stock monitoring, purchase planning, and operational reporting.

## Systems Analysis Notes

### Sample Functional Requirements

- The system shall allow users to add, edit, search, and delete product records.
- The system shall allow users to manage supplier records and supplier status.
- The system shall record stock IN, OUT, and ADJUSTMENT transactions.
- The system shall automatically update product current stock after a transaction.
- The system shall display low-stock products when current stock is less than or equal to reorder level.
- The system shall provide dashboard KPIs, charts, and operational tables.
- The system shall export reports in CSV and Excel formats.

### Sample Non-Functional Requirements

- The application should be easy to run locally using Python, Flask, and SQLite.
- The database should enforce key business rules such as unique SKUs and non-negative stock.
- The user interface should be clear, responsive, and suitable for business users.
- Reports should be readable, downloadable, and useful for operational decision-making.
- The project should remain clean and GitHub-ready, excluding generated database files.

### User Roles or User Types

- Admin: manages system data and reviews reports.
- Inventory Manager: monitors stock levels, records transactions, and reviews low-stock alerts.
- Staff: views product data and records routine stock movement activity.

### Main Business Rules

- Product SKU must be unique.
- Product stock cannot be negative.
- Low-stock items are products where `current_stock <= reorder_level`.
- Stock IN increases inventory.
- Stock OUT decreases inventory.
- ADJUSTMENT can increase or decrease inventory.
- Each product belongs to one category.
- Each product has one primary supplier.
- Purchase orders can include many products.

## ERD

See [docs/erd.md](docs/erd.md) for the text-based ERD and relationship details.

## How to Run

1. Create a virtual environment.

```bash
python -m venv venv
```

2. Activate the virtual environment.

Windows:

```bash
venv\Scripts\activate
```

macOS/Linux:

```bash
source venv/bin/activate
```

3. Install requirements.

```bash
pip install -r requirements.txt
```

4. Create the local SQLite database.

```bash
python scripts/create_database.py
```

5. Run the Flask application.

```bash
python app.py
```

6. Open the dashboard.

```text
http://127.0.0.1:5000/dashboard
```

## Basic Verification

After setup, use these checks to confirm the system is working:

- Run `python scripts/create_database.py` and confirm `database/inventory.db` is created locally.
- Open `/dashboard` and confirm KPI cards, charts, and tables load.
- Open `/products` and confirm product CRUD actions work.
- Open `/transactions` and record a stock IN or OUT transaction, then confirm the product current stock changes.
- Confirm low-stock products appear when current stock is less than or equal to reorder level.
- Open `/reports` and confirm CSV and Excel downloads work.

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
