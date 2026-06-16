# Data Dictionary

## categories

| Field | Description |
| --- | --- |
| category_id | Primary key for each product category. |
| category_name | Unique name of the category. |
| description | Optional description of the category. |

## suppliers

| Field | Description |
| --- | --- |
| supplier_id | Primary key for each supplier. |
| supplier_name | Supplier business name. |
| contact_person | Main supplier contact. |
| email | Supplier email address. |
| phone | Supplier phone number. |
| city | Supplier city. |
| status | Active or Inactive supplier status. |

## products

| Field | Description |
| --- | --- |
| product_id | Primary key for each product. |
| sku | Unique stock keeping unit. |
| product_name | Product display name. |
| category_id | Foreign key to categories. |
| supplier_id | Foreign key to suppliers. |
| unit_price | Selling or retail price. |
| cost_price | Internal purchase cost. |
| reorder_level | Minimum desired stock threshold. |
| current_stock | Current on-hand stock quantity. |
| status | Active or Inactive product status. |

## stock_transactions

| Field | Description |
| --- | --- |
| transaction_id | Primary key for each stock transaction. |
| product_id | Foreign key to products. |
| transaction_type | IN, OUT, or ADJUSTMENT. |
| quantity | Signed quantity recorded for the transaction. |
| transaction_date | Date and time of the movement. |
| reference_note | Optional business note or reference. |
| created_by | User or staff member who recorded the movement. |

## purchase_orders

| Field | Description |
| --- | --- |
| po_id | Primary key for each purchase order. |
| supplier_id | Foreign key to suppliers. |
| order_date | Date the purchase order was created. |
| expected_date | Expected delivery date. |
| status | Draft, Ordered, Received, or Cancelled. |

## purchase_order_items

| Field | Description |
| --- | --- |
| po_item_id | Primary key for each purchase order line. |
| po_id | Foreign key to purchase_orders. |
| product_id | Foreign key to products. |
| quantity | Quantity ordered. |
| unit_cost | Cost per unit for the order line. |

## users

| Field | Description |
| --- | --- |
| user_id | Primary key for each user. |
| full_name | Full name of the system user. |
| role | Admin, Inventory Manager, or Staff. |
