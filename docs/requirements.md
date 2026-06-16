# Requirements

## Functional Requirements

- The system shall display a dashboard with inventory KPIs, charts, and operational tables.
- The system shall allow users to create, read, update, and delete products.
- The system shall require each product to have a unique SKU.
- The system shall allow users to create, read, update, and delete suppliers.
- The system shall allow users to record stock IN, OUT, and ADJUSTMENT transactions.
- The system shall update product current stock after each transaction.
- The system shall prevent stock from becoming negative.
- The system shall identify low-stock products when current stock is less than or equal to reorder level.
- The system shall export CSV reports for inventory summary, low stock, supplier products, and stock movement.
- The system shall provide SQL scripts for database creation, sample data, and reporting queries.

## Non-Functional Requirements

- The application should be simple to run locally with Python and Flask.
- The database should use normalized SQLite tables and relational constraints.
- The interface should be responsive and portfolio-ready.
- The code should remain readable for academic and portfolio review.
- Generated database files should not be committed to GitHub.
- Reports should support practical inventory decision-making.
