# Data Dictionary

## Database Overview

Database engine: SQLite

| Table | Records | Purpose |
|---|---:|---|
| leads | 8,000 | Marketing lead acquisition |
| deals | 842 | Won seller deals |
| orders | 99,441 | Customer order information |
| order_items | 112,650 | Order-item and seller information |

## Key Analytical Columns

### leads

| Column | Description |
|---|---|
| mql_id | Marketing-qualified lead identifier |
| first_contact_date | Initial lead contact date |
| landing_page_id | Landing page identifier |
| origin | Marketing acquisition channel |

### deals

| Column | Description |
|---|---|
| mql_id | Associated marketing lead identifier |
| seller_id | Seller identifier |
| won_date | Deal closure timestamp |
| business_segment | Seller business segment |

### orders

| Column | Description |
|---|---|
| order_id | Unique order identifier |
| customer_id | Customer identifier |
| order_status | Recorded order status |
| order_purchase_timestamp | Purchase timestamp |

### order_items

| Column | Description |
|---|---|
| order_id | Associated order identifier |
| order_item_id | Item sequence within an order |
| product_id | Product identifier |
| seller_id | Seller identifier |
| price | Item price |
| freight_value | Freight charge |

## Table Relationships

- leads.mql_id → deals.mql_id
- deals.seller_id → order_items.seller_id
- order_items.order_id → orders.order_id

## Derived Revenue Operations Dataset

| Column | Description |
|---|---|
| seller_id | Unique won seller identifier |
| won_at | Earliest valid won timestamp |
| first_order_at | Earliest qualifying post-deal purchase |
| days_to_first_order | Calendar days to first qualifying order |
| seller_status | Classification by observed order availability |

The derived dataset contains 842 unique won sellers.

## Scope

This dictionary documents the primary analytical
fields rather than every original dataset column.

Refer to the original Olist datasets for the
complete source schema.
