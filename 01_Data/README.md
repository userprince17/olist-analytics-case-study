# Dataset Documentation

## Overview

This project uses publicly available Olist datasets
to investigate marketing acquisition, sales
conversion and seller order activity.

## Original Data Sources

- [Olist Brazilian E-Commerce Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
- [Olist Marketing Funnel Dataset](https://www.kaggle.com/datasets/olistbr/marketing-funnel-olist)

## Required Files

| CSV File | SQLite Table | Records |
|---|---|---:|
| olist_marketing_qualified_leads_dataset.csv | leads | 8,000 |
| olist_closed_deals_dataset.csv | deals | 842 |
| olist_orders_dataset.csv | orders | 99,441 |
| olist_order_items_dataset.csv | order_items | 112,650 |

## Data Relationships

- leads.mql_id → deals.mql_id
- deals.seller_id → order_items.seller_id
- order_items.order_id → orders.order_id

## Reproduction Instructions

1. Download the original datasets from Kaggle.
2. Extract the required CSV files.
3. Create a SQLite database using DB Browser.
4. Import the four CSV files using the table names above.
5. Execute the numbered SQL scripts in the
   [02_SQL](../02_SQL/) directory.
6. Export the seller-level results from the
   first-order analysis for visualization in Power BI.

## Data Availability and Attribution

Raw datasets and the complete SQLite database
are intentionally excluded from this repository.

Obtain the original data from the sources above
and follow their applicable licensing conditions.

All dataset credit belongs to Olist and the
original dataset contributors.

This is an independent educational portfolio project.
