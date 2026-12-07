[README.md](https://github.com/user-attachments/files/35945328/README.md)
# From Seller Lead to First Order

### An Olist Analytics Case Study | Marketing, Sales & Revenue Operations

**Author:** Prince Kumar V  
**Tools:** SQL (SQLite), DB Browser for SQLite, Power BI, DAX, Excel (exploratory analysis)  
**Project type:** Independent portfolio project using real-world public datasets

## Project overview

Acquiring a seller is only the beginning of marketplace growth. This case study investigates how marketing-qualified leads progress to won deals and whether those sellers subsequently receive marketplace orders.

The analysis connects Olist's public marketing funnel and Brazilian e-commerce datasets to evaluate acquisition performance, sales-cycle efficiency and observed post-deal order activity. It is designed to support marketing, sales and revenue operations decisions while keeping the underlying analysis reproducible.

https://sore-dragon-a42.notion.site/From-Seller-Lead-to-First-Order-Olist-Analytics-Case-Study-42e6843b2f988118857af33420eb34d4?pvs=143

## Executive summary

| Business metric | Result |
| --- | ---: |
| Marketing-qualified leads | 8,000 |
| Observed won deals | 842 |
| Observed lead-to-won conversion | 10.53% |
| Median sales cycle | 14 days |
| Unique won sellers | 842 |
| Sellers with an observed post-deal order | 380 |
| Observed post-deal order rate | 45.13% |
| Sellers without a qualifying observed order | 462 |
| Mean time to first observed post-deal order | 51.82 days |
| Median time to first observed post-deal order | 44 days |

**Key takeaway:** More than half of the won sellers (54.87%) had no qualifying order in the available records. This highlights an opportunity to investigate seller onboarding, listing activity and data coverage before concluding that additional lead generation is the best growth lever.

The absence of an observed order does not prove seller inactivity or failed onboarding.

## Business questions

1. Which marketing sources generate the most leads and observed won deals?
2. How do observed lead-to-won conversion rates differ across sources?
3. How long does it take to close a deal, and how do organic and paid search compare?
4. What proportion of won sellers can be linked to subsequent marketplace orders?
5. How long do those sellers wait for their first observed post-deal order?
6. Which improvements should marketing, sales and revenue operations teams investigate?

## Data sources and architecture

The project uses two public datasets released by Olist on Kaggle:

- [Marketing Funnel by Olist](https://www.kaggle.com/datasets/olistbr/marketing-funnel-olist)
- [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

| SQLite table | Original CSV | Rows | Grain |
| --- | --- | ---: | --- |
| `leads` | `olist_marketing_qualified_leads_dataset.csv` | 8,000 | Marketing-qualified lead |
| `deals` | `olist_closed_deals_dataset.csv` | 842 | Won deal |
| `order_items` | `olist_order_items_dataset.csv` | 112,650 | Order item |
| `orders` | `olist_orders_dataset.csv` | 99,441 | Order |

```text
leads ── mql_id ── deals ── seller_id ── order_items ── order_id ── orders
                         │
                         └── Seller-level analytical export → Power BI
```

The analysis uses LEFT JOINs to retain unmatched leads and won sellers, and seller-level aggregation to prevent duplicate counting when a seller has multiple order items. The diagram represents join keys, not a one-to-one relationship between every table.

## Analytical findings

### 1. Marketing analytics — Acquisition and conversion

Of 8,000 qualified leads, 842 matched a won deal and 7,158 did not have an observed won deal in the supplied records.

| Marketing source | Leads | Won deals | Observed conversion |
| --- | ---: | ---: | ---: |
| Organic search | 2,296 | 271 | 11.80% |
| Paid search | 1,586 | 195 | 12.30% |
| Social | 1,350 | 75 | 5.56% |
| Unknown | 1,099 | 179 | 16.29% |
| Direct traffic | 499 | 56 | 11.22% |
| Email | 493 | 15 | 3.04% |
| Referral | 284 | 24 | 8.45% |
| Other | 150 | 4 | 2.67% |
| Display | 118 | 6 | 5.08% |
| Other publicities | 65 | 3 | 4.62% |
| Missing source | 60 | 14 | 23.33% |
| **Total** | **8,000** | **842** | **10.53%** |

Organic search produced the largest volume of leads and won deals. Paid search converted slightly better, but the dataset does not establish its acquisition cost or return on investment. Missing and unknown attribution accounted for 1,159 leads; the high rate in the small missing-source group should not be treated as evidence of a superior channel.

### 2. Sales analytics — Deal-closing efficiency

Sales cycle is measured as the calendar-day difference between first contact and won date. One negative duration was excluded, leaving 841 valid matched records.

| Segment | Valid records | Mean (days) | Median (days) |
| --- | ---: | ---: | ---: |
| All sources | 841 | 48.50 | 14.00 |
| Organic search | 270 | 50.19 | 14.50 |
| Paid search | 195 | 56.60 | 15.00 |

Mean sales-cycle duration is substantially higher than the median, indicating a long upper tail. The median better describes a typical observed won deal. Paid and organic search have similar medians, although paid search has a higher mean. This is a descriptive comparison, not proof that a source causes slower closing.

### 3. Revenue operations — Observed seller participation

The earliest valid won timestamp was identified per seller. The first qualifying order is the earliest recorded purchase timestamp on or after that won timestamp.

| Seller outcome | Sellers | Share of won sellers |
| --- | ---: | ---: |
| Observed post-deal order | 380 | 45.13% |
| No qualifying observed order | 462 | 54.87% |
| **Total** | **842** | **100%** |

Among the 380 sellers with qualifying orders, the mean first-order wait was 51.82 calendar days, the median was 44 days, and the range was 3–221 days.

| Time to first observed order | Sellers | Share of qualifying sellers |
| --- | ---: | ---: |
| 0–30 days | 132 | 34.74% |
| 31–60 days | 117 | 30.79% |
| 61–90 days | 78 | 20.53% |
| 91+ days | 53 | 13.95% |
| **Total** | **380** | **100%** |

Percentages are rounded independently. Of the sellers with observed post-deal orders, 249 (65.53%) had their first qualifying order within 60 calendar days. This is conditional on observing an order; it is not a cohort-adjusted 60-day activation rate for all won sellers.

## Technical methodology

1. **Exploration:** Used Excel and Power BI to inspect order volume and order status patterns.
2. **Validation:** Checked table counts, identifiers, duplicate risks and matching coverage.
3. **Marketing analysis:** Joined leads to deals and calculated source-level observed conversion.
4. **Sales-cycle analysis:** Used date differences, CTEs and window functions to summarize valid durations and compare channels.
5. **Revenue operations:** Joined deals, order items and orders; standardized timestamps; aggregated to one row per won seller.
6. **Business intelligence:** Exported the seller-level dataset to Power BI and used DAX measures, KPI cards and duration buckets for the final report.

### Technical challenge: A misleading zero-result query

The initial post-deal order query returned zero qualifying sellers. Rather than interpreting that result as business failure, incremental JOIN diagnostics established that 380 sellers matched order records but SQLite could not parse the imported purchase timestamps.

The order timestamp text followed `DD-MM-YY H:MM` formatting. SQL text manipulation (`SUBSTR`, `TRIM`, `CASE`, concatenation and `DATETIME`) standardized these values while retaining native ISO timestamps through `COALESCE`. The corrected query recovered 380 qualifying sellers. The source tables were not overwritten.

This also exposed a reversed preliminary seller-match count. Reconciliation established 380 matched sellers and 462 unmatched sellers, not the reverse. The final median was calculated with ranked durations using SQLite window functions.

**Lesson:** A query that runs successfully is not necessarily producing a valid business result. Validate identifiers, data grain, time formats and denominators before reporting KPIs.

## Power BI reports

| Report | Purpose | Main content |
| --- | --- | --- |
| Marketing & Sales Intelligence | Evaluate acquisition and sales efficiency | Lead volume, won deals, conversion rates, source comparisons and sales-cycle measures |
| Revenue Operations Intelligence | Evaluate observed post-deal seller activity | Seller counts, order participation, average and median wait, duration distribution |

The reports were developed locally in Power BI Desktop. This README documents the analytical findings without dashboard images. The SQL queries and reproduction instructions allow readers to inspect the calculations independently.

## Repository organization

The core files for reproducing the analysis are the following numbered scripts (place the recovered scripts in `sql/`):

| SQL script | Purpose |
| --- | --- |
| `01_data_validation.sql` | Validate source tables and identifiers |
| `02_marketing_conversion.sql` | Calculate source-level observed conversion |
| `03_sales_cycle.sql` | Compute and summarize sales-cycle durations |
| `04_channel_comparison.sql` | Compare organic and paid search |
| `05_seller_order_matching.sql` | Check seller and order matching coverage |
| `06_first_order_analysis.sql` | Produce one row per won seller |
| `07_first_order_kpis.sql` | Reconcile RevOps KPIs, including the median |

The original SQLite database, DB Browser project and raw CSV files are retained locally. Intermediate Excel workbooks are not part of the distributed portfolio. See the data-source links above instead of assuming raw datasets are included here.

## How to reproduce the analysis

**Requirements:** DB Browser for SQLite (or a recent SQLite version supporting window functions), the four source CSVs and optionally Power BI Desktop.

1. Download the two original Olist datasets using the links above. Review their attribution, licensing and redistribution requirements.
2. Create a local SQLite database. Import the four CSVs as the table names listed under Data sources and architecture. Use comma delimiters and the first row as column headers; preserve identifiers and timestamp text. Avoid opening and resaving the CSVs in Excel, which may change timestamp formatting.
3. Run the seven numbered SQL scripts in order. For scripts with multiple statements, execute each statement separately if your SQLite interface displays only the last result.
4. Confirm the source counts and the KPI outputs against this README. The scripts accept SQLite-compatible timestamps or the specific legacy order timestamp format documented above.
5. Run `06_first_order_analysis.sql` and export its results as `Revops_Sellers.csv`. Expect 842 seller rows and five columns: `seller_id`, `won_at`, `first_order_at`, `days_to_first_order` and `seller_status`.
6. Import the export into Power BI as `RevOps`. Keep IDs as text, timestamps as Date/Time and duration as a whole number. Preserve blank durations for sellers without qualifying orders.
7. Create the report using the measures below, and validate the displayed values against `07_first_order_kpis.sql`.

```dax
Total Won Sellers = DISTINCTCOUNT('RevOps'[seller_id])

Post Deal Sellers = COUNT('RevOps'[days_to_first_order])

Sellers Without Orders = [Total Won Sellers] - [Post Deal Sellers]

Post Deal Order Rate = DIVIDE([Post Deal Sellers], [Total Won Sellers])

Average First Order Days = AVERAGE('RevOps'[days_to_first_order])

Median First Order Days = MEDIAN('RevOps'[days_to_first_order])
```

Create each measure separately. The count of nonblank durations is a seller count because the export contains exactly one row per seller. Format the rate as a percentage. Use seller status for a donut chart and the 0–30, 31–60, 61–90 and 91+ calendar-day buckets for a distribution chart; exclude blank durations from the distribution.

**Validation note:** The SQL results were rerun against the supplied local database. Its imported order timestamps have minute precision; a fresh original CSV import may retain seconds and should be checked for any differences in exact timestamp eligibility.

## Business recommendations

- **Marketing:** Improve missing/unknown source attribution. Investigate channel cost, lead quality and downstream order outcomes before reallocating budgets.
- **Sales:** Examine long-closing deals, segment sales-cycle durations and test improvements to qualification and follow-up.
- **Revenue operations:** Investigate the 462 sellers without qualifying observed orders, including listing availability, account status and onboarding friction.
- **Measurement:** Develop 30-, 60- and 90-day order-participation metrics using comparable seller cohorts with sufficient follow-up time.

These are proposed actions based on descriptive analysis, not measured business improvements or causal findings.

## Limitations and responsible interpretation

- The marketing and e-commerce datasets provide limited observation windows. Unmatched leads are not necessarily permanently lost, and sellers without qualifying orders are not necessarily inactive.
- All recorded order statuses are included. A purchase timestamp does not prove delivery, completed onboarding, seller profitability or realized revenue.
- The earliest observed post-deal order is not necessarily the seller's lifetime first order.
- Duration statistics cover only sellers with qualifying orders. They do not estimate the eventual time to order for all sellers.
- No channel spend or ROI analysis is supported by the source fields used here.
- Imported order timestamps may have lost seconds. The date normalization assumes day-month-two-digit-year formatting in the fallback branch and calendar years in the 2000s. Durations are calendar-day differences.
- The analysis is observational and does not establish causation.

## AI-assisted workflow and project ownership

This is an independent learning and portfolio project. AI was used for mentoring, SQL explanations, troubleshooting, reconstructing missing SQL scripts, report design guidance, validation and documentation. I performed the local data preparation, query execution, analytical review and Power BI dashboard development with assistance. The recovered final SQL scripts were tested against my supplied SQLite database. No synthetic data or invented business outcomes were used.
Author
Prince Kumar V  3rd year BBA — Faculty of Management, SRMIST, KATTANKULATHUR, CHENNAI,TAMIL NADU 
LinkedIN -- https://www.linkedin.com/in/prince-kumar-203360323/
GITHUB -- https://github.com/userprince17

## Attribution

Data credit: Olist, via the two Kaggle dataset listings linked above. Source data remain subject to their original terms. This educational case study is independent and is not affiliated with or commissioned by Olist.
