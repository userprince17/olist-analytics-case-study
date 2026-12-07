# Analytical Methodology

## 1. Business Problem

Understand the journey from marketing-qualified
seller leads to won deals and first observed orders
within the Olist marketplace.

The analysis focuses on three business functions:

- Marketing Analytics
- Sales Analytics
- Revenue Operations

## 2. Data Collection

Two publicly available Olist datasets were obtained
from Kaggle:

- Brazilian E-Commerce Dataset
- Marketing Funnel Dataset

Four relevant tables were selected for analysis:
leads, deals, orders and order_items.

## 3. Data Validation

Before conducting business analysis, SQL was used
to validate:

- Record counts
- Unique identifiers
- Missing values
- Table relationships
- Date formats
- Invalid duration values

## 4. Marketing Analysis

Marketing-qualified leads were matched with won
deals using mql_id.

Conversion Rate = Won Deals / Total Leads × 100

Marketing channels were compared using lead volume,
won deals and observed conversion rates.

## 5. Sales Analysis

Sales-cycle duration was calculated as the number
of calendar days between first contact and deal closure.

One negative duration was excluded from the
sales-cycle statistics.

Both mean and median durations were evaluated
to account for unusually long sales cycles.

## 6. Revenue Operations Analysis

Won sellers were connected to order activity
through seller_id and order_id.

The earliest qualifying observed purchase timestamp
at or after the seller's won timestamp was selected.

First-order duration was calculated in calendar days.

Sellers were grouped according to observed
post-deal order availability.

## 7. Technical Problem Solving

Inconsistent timestamp formatting initially
prevented SQLite from interpreting order dates.

SQL string manipulation and date conversion
functions were used to standardize timestamps
without overwriting the original source values.

The corrected logic was validated before
calculating first-order KPIs.

## 8. Visualization

Two Power BI reports were developed:

- Marketing and Sales Intelligence
- Revenue Operations Intelligence

The reports communicate business KPIs,
conversion performance, sales-cycle duration
and observed seller order activity.

## 9. Key Validated Results

| Metric | Result |
|---|---:|
| Marketing-qualified leads | 8,000 |
| Observed won deals | 842 |
| Lead-to-won conversion | 10.53% |
| Valid sales-cycle records | 841 |
| Average sales cycle | 48.50 days |
| Median sales cycle | 14 days |
| Sellers with qualifying orders | 380 |
| Sellers without qualifying orders | 462 |
| Observed post-deal order rate | 45.13% |
| Average first-order duration | 51.82 days |
| Median first-order duration | 44 days |

## 10. AI-Assisted Workflow

Generative AI was used as a learning and technical
assistant for SQL development, debugging,
DAX guidance and documentation.

The project author executed queries, validated
results and developed the Power BI reports.
