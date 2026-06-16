# SQL Queries Explained

## Inventory Summary by Category

This query joins categories to products and aggregates product count, total units, retail stock value, and cost stock value. It helps managers understand which categories represent the largest inventory investment.

## Low Stock Alert

This query selects products where `current_stock <= reorder_level`. It supports purchasing decisions by showing which items should be reviewed for replenishment.

## Supplier Product Count

This query left joins suppliers to products and counts how many products each supplier provides. It helps identify supplier dependency and coverage.

## Monthly Stock Movement

This query groups transactions by month and separates stock IN, stock OUT, and ADJUSTMENT quantities. It helps identify demand and replenishment patterns over time.

## Top Products by Retail Value

This query calculates `current_stock * unit_price` for each product and sorts by the highest stock value. It supports inventory value monitoring and prioritization.
