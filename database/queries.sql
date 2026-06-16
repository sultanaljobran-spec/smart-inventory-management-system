-- Inventory summary by category
SELECT
    c.category_name,
    COUNT(p.product_id) AS product_count,
    SUM(p.current_stock) AS total_units,
    ROUND(SUM(p.current_stock * p.unit_price), 2) AS retail_stock_value,
    ROUND(SUM(p.current_stock * p.cost_price), 2) AS cost_stock_value
FROM categories c
LEFT JOIN products p ON p.category_id = c.category_id
GROUP BY c.category_id, c.category_name
ORDER BY retail_stock_value DESC;

-- Low stock alert
SELECT
    p.sku,
    p.product_name,
    c.category_name,
    s.supplier_name,
    p.current_stock,
    p.reorder_level
FROM products p
JOIN categories c ON c.category_id = p.category_id
JOIN suppliers s ON s.supplier_id = p.supplier_id
WHERE p.current_stock <= p.reorder_level
ORDER BY (p.current_stock - p.reorder_level), p.product_name;

-- Supplier product count
SELECT
    s.supplier_name,
    s.city,
    s.status,
    COUNT(p.product_id) AS product_count
FROM suppliers s
LEFT JOIN products p ON p.supplier_id = s.supplier_id
GROUP BY s.supplier_id, s.supplier_name, s.city, s.status
ORDER BY product_count DESC, s.supplier_name;

-- Monthly stock movement
SELECT
    strftime('%Y-%m', transaction_date) AS month,
    SUM(CASE WHEN transaction_type = 'IN' THEN quantity ELSE 0 END) AS stock_in,
    SUM(CASE WHEN transaction_type = 'OUT' THEN quantity ELSE 0 END) AS stock_out,
    SUM(CASE WHEN transaction_type = 'ADJUSTMENT' THEN quantity ELSE 0 END) AS adjustments
FROM stock_transactions
GROUP BY strftime('%Y-%m', transaction_date)
ORDER BY month;

-- Top products by retail value
SELECT
    p.sku,
    p.product_name,
    p.current_stock,
    p.unit_price,
    ROUND(p.current_stock * p.unit_price, 2) AS stock_value
FROM products p
ORDER BY stock_value DESC
LIMIT 10;
