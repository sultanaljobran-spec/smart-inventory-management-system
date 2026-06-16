# Entity Relationship Diagram

```text
categories (1) ----< products >---- (1) suppliers
                       |
                       | (1)
                       v
               stock_transactions (many)

suppliers (1) ----< purchase_orders (many) ----< purchase_order_items (many) >---- (1) products

users
```

## Entity Relationships

- One category can contain many products.
- One product belongs to one category.
- One supplier can provide many products.
- One product has one primary supplier.
- One product can have many stock transactions.
- One supplier can have many purchase orders.
- One purchase order can have many purchase order items.
- One purchase order item references one product.
- Users represent system roles for ownership and future access control.
