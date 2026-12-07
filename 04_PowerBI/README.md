# Power BI — Business Intelligence Dashboards

## Overview

The Power BI dashboards communicate analytical findings
across marketing, sales and revenue operations using
the public Olist datasets.

SQL was used for data preparation and validation,
while Power BI was used for KPI calculation,
visualization and business interpretation.

## Dashboard 1 — Marketing & Sales Intelligence

### Business Objectives

- Evaluate marketing lead acquisition.
- Compare conversion performance across channels.
- Understand sales-cycle efficiency.
- Identify opportunities for marketing optimization.

### Key Performance Indicators

| KPI | Result |
|---|---:|
| Marketing qualified leads | 8,000 |
| Observed won deals | 842 |
| Lead-to-won conversion | 10.53% |
| Median sales cycle | 14 days |

## Dashboard 2 — Revenue Operations Intelligence

### Business Objectives

- Evaluate observed seller order participation.
- Measure time to first observed post-deal order.
- Identify potential seller onboarding challenges.

### Key Performance Indicators

| KPI | Result |
|---|---:|
| Unique won sellers | 842 |
| Sellers with post-deal orders | 380 |
| Sellers without qualifying orders | 462 |
| Observed post-deal order rate | 45.13% |
| Average first-order duration | 51.82 days |
| Median first-order duration | 44 days |
| Minimum duration | 3 days |
| Maximum duration | 221 days |

## Technical Skills Demonstrated

- Power Query and data transformation
- DAX measures and calculated columns
- KPI development
- Data visualization
- Interactive filtering
- Business intelligence reporting
- Analytical validation

## Reproduction Guide

1. Download the original datasets using the
   [data documentation](../01_Data/README.md).
2. Execute the SQL scripts in [02_SQL](../02_SQL/).
3. Export the seller-level first-order analysis as CSV.
4. Import the required datasets into Power BI Desktop.
5. Create DAX measures for the documented KPIs.
6. Build and validate the report visuals.

## Analytical Limitations

Missing observed orders do not establish seller
inactivity or failed onboarding.

First-order duration statistics include only sellers
with qualifying observed post-deal orders.

## File Availability

The Power BI report files (.pbix) are available
in this directory.

Download and open them using Power BI Desktop
to explore the dashboards, data models,
DAX measures and interactive visualizations.

Dashboard previews are available in the
[Screenshots folder](../05_Screenshots/).

Original dataset credit belongs to Olist.


The original PBIX files are retained locally.
This repository provides the analytical methodology,
SQL scripts and KPI definitions for reference.

AI assisted with SQL debugging, DAX guidance,
dashboard planning and technical documentation.
