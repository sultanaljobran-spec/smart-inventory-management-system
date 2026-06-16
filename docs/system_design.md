# System Design

## Architecture

The system uses a simple Flask web architecture:

```text
Browser
  |
Flask routes and API endpoints
  |
sqlite3 database connection
  |
SQLite database
```

## System Modules

- Dashboard module: KPIs, charts, filter bar, low-stock alerts, recent transactions, and top-value products.
- Product module: product CRUD, search, pricing, reorder levels, supplier assignment, and category assignment.
- Supplier module: supplier CRUD, contact details, status tracking, and product count.
- Transaction module: stock movement entry and automatic stock updates.
- Reports module: CSV exports for inventory operations.
- Script module: database setup, SQL query execution, and file-based report exports.

## Pages

- `/dashboard`: Visual inventory analytics and operational monitoring.
- `/products`: Product management and search.
- `/suppliers`: Supplier management.
- `/transactions`: Stock movement recording and transaction history.
- `/reports`: CSV report links.

## User Workflow

1. User creates the database with `scripts/create_database.py`.
2. User opens the dashboard to review inventory status.
3. User adds or updates supplier and product master data.
4. User records stock transactions as products are received, issued, or adjusted.
5. System updates current stock and prevents negative inventory.
6. User reviews low-stock alerts and exports reports for decision-making.
