# Business Rules

- Product SKU must be unique.
- Product stock cannot be negative.
- Low-stock products are products where `current_stock <= reorder_level`.
- Stock IN transactions increase inventory.
- Stock OUT transactions decrease inventory.
- ADJUSTMENT transactions may increase or decrease inventory.
- Purchase orders can include many products.
- Each purchase order item belongs to one purchase order.
- Each product belongs to one category.
- Each product has one primary supplier.
- Supplier records cannot be deleted while related products exist.
- Product records cannot be deleted while related transactions or purchase order items exist.
- Reports should support operational decisions such as reorder planning, supplier review, and inventory valuation.
