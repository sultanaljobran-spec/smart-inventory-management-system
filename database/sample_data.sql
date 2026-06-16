INSERT INTO categories (category_name, description) VALUES
('Electronics', 'Consumer electronics and connected devices'),
('Office Supplies', 'Daily office stationery and supplies'),
('Furniture', 'Office and retail furniture'),
('Safety Equipment', 'Workplace safety and protective gear'),
('Storage', 'Shelving, bins, and warehouse storage items');

INSERT INTO suppliers (supplier_name, contact_person, email, phone, city, status) VALUES
('Riyadh Tech Distributors', 'Fahad Almutairi', 'orders@riyadhtech.example', '+966-11-555-0101', 'Riyadh', 'Active'),
('Gulf Office Wholesale', 'Maha Alqahtani', 'sales@gulfoffice.example', '+966-13-555-0188', 'Dammam', 'Active'),
('Modern Workspace Co.', 'Noura Alsalem', 'supply@modernworkspace.example', '+966-12-555-0120', 'Jeddah', 'Active'),
('SecureStep Safety', 'Omar Alharbi', 'hello@securestep.example', '+966-11-555-0144', 'Riyadh', 'Active'),
('Warehouse Pro Supply', 'Lina Alzahrani', 'support@warehousepro.example', '+966-14-555-0133', 'Madinah', 'Inactive');

INSERT INTO users (full_name, role) VALUES
('Sultan Aljobran', 'Admin'),
('Abeer Alrashid', 'Inventory Manager'),
('Khalid Hassan', 'Staff');

INSERT INTO products (sku, product_name, category_id, supplier_id, unit_price, cost_price, reorder_level, current_stock, status) VALUES
('ELEC-1001', 'Barcode Scanner X200', 1, 1, 520.00, 385.00, 8, 18, 'Active'),
('ELEC-1002', 'Thermal Receipt Printer', 1, 1, 760.00, 590.00, 5, 6, 'Active'),
('ELEC-1003', 'Wireless Router AC1200', 1, 1, 240.00, 165.00, 10, 28, 'Active'),
('OFF-2001', 'A4 Copy Paper Carton', 2, 2, 95.00, 68.00, 20, 14, 'Active'),
('OFF-2002', 'Blue Ballpoint Pen Box', 2, 2, 22.00, 12.50, 30, 72, 'Active'),
('OFF-2003', 'Desk Organizer Tray', 2, 2, 38.00, 21.00, 12, 9, 'Active'),
('FUR-3001', 'Ergonomic Office Chair', 3, 3, 690.00, 470.00, 6, 11, 'Active'),
('FUR-3002', 'Adjustable Standing Desk', 3, 3, 1380.00, 980.00, 4, 5, 'Active'),
('SAF-4001', 'Reflective Safety Vest', 4, 4, 35.00, 18.00, 25, 46, 'Active'),
('SAF-4002', 'First Aid Kit Medium', 4, 4, 110.00, 73.00, 10, 8, 'Active'),
('STO-5001', 'Stackable Storage Bin', 5, 5, 64.00, 39.00, 18, 31, 'Active'),
('STO-5002', 'Industrial Steel Shelf', 5, 5, 460.00, 315.00, 7, 4, 'Active');

INSERT INTO stock_transactions (product_id, transaction_type, quantity, transaction_date, reference_note, created_by) VALUES
(1, 'IN', 12, '2026-01-04 09:15:00', 'Opening purchase receipt', 'Abeer Alrashid'),
(4, 'OUT', 8, '2026-01-10 13:30:00', 'Office replenishment request', 'Khalid Hassan'),
(7, 'IN', 4, '2026-02-05 11:20:00', 'Supplier delivery PO-1001', 'Abeer Alrashid'),
(10, 'OUT', 3, '2026-02-18 15:05:00', 'Branch safety kit issue', 'Khalid Hassan'),
(2, 'IN', 6, '2026-03-02 10:00:00', 'Printer restock', 'Abeer Alrashid'),
(12, 'OUT', 2, '2026-03-20 16:40:00', 'Warehouse expansion project', 'Sultan Aljobran'),
(5, 'IN', 50, '2026-04-06 08:45:00', 'Monthly stationery purchase', 'Khalid Hassan'),
(8, 'ADJUSTMENT', -1, '2026-04-16 14:10:00', 'Inventory count variance', 'Abeer Alrashid'),
(3, 'OUT', 7, '2026-05-09 12:25:00', 'Network upgrade issue', 'Khalid Hassan'),
(11, 'IN', 20, '2026-05-17 09:50:00', 'Storage bin delivery', 'Abeer Alrashid'),
(6, 'OUT', 6, '2026-06-03 10:35:00', 'Front desk setup', 'Khalid Hassan'),
(1, 'OUT', 2, '2026-06-14 15:20:00', 'Scanner replacement request', 'Sultan Aljobran');

INSERT INTO purchase_orders (supplier_id, order_date, expected_date, status) VALUES
(3, '2026-05-28', '2026-06-20', 'Ordered'),
(2, '2026-06-02', '2026-06-18', 'Ordered'),
(4, '2026-06-10', '2026-06-24', 'Draft');

INSERT INTO purchase_order_items (po_id, product_id, quantity, unit_cost) VALUES
(1, 7, 8, 470.00),
(1, 8, 4, 980.00),
(2, 4, 30, 68.00),
(2, 6, 15, 21.00),
(3, 10, 12, 73.00);
