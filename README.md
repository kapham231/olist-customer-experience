# Olist Customer Experience & Delivery Performance Analysis

## Project Overview

This project analyzes customer experience and delivery performance in a Brazilian e-commerce marketplace using historical order, delivery, and customer review data.

The analysis focuses on understanding delivery performance, identifying patterns in customer reviews, and exploring how delivery delays are associated with customer satisfaction.

The goal is to transform raw transactional data into meaningful business insights using PostgreSQL and Power BI, helping identify potential operational issues and areas for improvement.

## Business Questions

The analysis focuses on four key business questions:

1. **Delivery Performance:** How efficiently are orders delivered, and how does delivery performance change over time?
2. **Delivery Delays & Geography:** Which customer states experience higher late delivery rates, and how does delivery performance vary across regions?
3. **Customer Review Analysis:** How do customers evaluate their shopping experience, and where are low review scores more common?
4. **Delivery & Customer Experience:** How do customer reviews differ between late and on-time orders? Is there an observable relationship between delivery delays and customer satisfaction?

## Dataset

- **Dataset:** Brazilian E-Commerce Public Dataset by Olist
- **Source:** [Brazilian E-Commerce Public Dataset by Olist on Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
- **Data type:** E-commerce transactional and operational data
- **Coverage:** Historical Brazilian e-commerce orders and related records

The dataset contains multiple related tables covering:

- Orders and order status
- Order items and product information
- Customer and seller information
- Payment records
- Customer reviews
- Product categories

The analysis primarily uses order, delivery, customer, and review information to evaluate operational performance and customer experience.

*Note: Please refer to the original dataset source for its terms of use and redistribution conditions.*

## Tools & Technologies

- **PostgreSQL:** Data profiling, quality validation, joins, aggregation, data transformation, and analytical queries
- **Power BI:** Data modeling, KPI analysis, and interactive dashboard development
- **DAX:** Dynamic KPI calculations, filter context, and business metrics
- **Power Query:** Data type verification and minor data preparation

## Project Workflow

1. **Business Understanding** — Defined the analytical scope, business objectives, and key questions related to delivery performance and customer experience.
2. **Data Quality Assessment** — Inspected missing values, duplicates, data types, key constraints, and business rules across the source tables.
3. **Data Modeling & Grain** — Examined table relationships and data granularity to prevent duplicate counting and join fanout.
4. **SQL Data Preparation** — Used PostgreSQL to clean, transform, aggregate, and prepare analysis-ready tables while preserving the original raw data.
5. **SQL Validation & Analysis** — Validated transformed data and performed targeted analytical queries to examine delivery and review performance.
6. **Power BI Development** — Built the data model, created DAX measures, and developed interactive report pages.
7. **Business Insights** — Interpreted the findings, identified operational patterns, and proposed potential areas for further investigation.

## Data Preparation & Modeling

The raw dataset consists of multiple related tables with different levels of granularity.

To support reliable analysis, the data was examined and transformed into analysis-ready tables before being loaded into Power BI.

Key considerations:

- Preserved the original raw datasets.
- Identified the appropriate grain of each source table.
- Aggregated order-level information before joining tables with different granularities.
- Avoided join fanout when combining order items, payments, and reviews.
- Used `customer_unique_id` to identify distinct customers.
- Distinguished missing delivery information from valid on-time delivery records.

### Analysis-ready Tables

| Table | Grain | Purpose |
|---|---|---|
| `orders_analysis` | One row per order | Order, customer, delivery, and review metrics |
| `category_by_order` | One row per order and product category | Product category analysis at order-category level |

*The final table definitions and columns are documented based on the actual implemented data model.*

## SQL Analysis

The SQL scripts are organized by data preparation, validation, and analytical purpose:

| File | Purpose |
|---|---|
| `01_data_quality.sql` | Inspect missing values, duplicates, data types, and business rules |
| `02_create_analysis_tables.sql` | Transform and aggregate raw data into analysis-ready tables |
| `03_validation.sql` | Validate row counts, uniqueness, joins, and transformed metrics |
| `04_analytical_pratice.sql` | Explore some KPIs and statistics from analysis-ready table |
| `05_delivery_analysis.sql` | Analyze delivery time, late delivery rates, and geographical performance |
| `06_review_analysis.sql` | Analyze customer review scores and low review rates |
| `07_delivery_review_analysis.sql` | Compare customer reviews across delivery status and delay groups |

## Power BI Dashboard

The report is organized into three analytical pages:

### 1. Overview

Provides a high-level summary of order volume, delivery performance, and customer review metrics.

Key metrics and visuals include:

- Total Orders
- Total Customers
- Total Delivered Order
- Average Order Value
- Average Review Score
- Late Delivery Rate
- Monthly delivery and review trends
- Performance comparisons across customer states

![Overview](outputs/dashboard_screenshots/01_overview.png)

### 2. Delivery Performance

Examines order delivery efficiency and identifies geographical and temporal patterns in delivery delays.

Key metrics and visuals include:

- Late Orders
- Late Delivery Rate
- Average Late Days
- Average Delivery Days
- Monthly late delivery trends
- Late delivery rates by customer state
- Delivery time distribution

![Delivery Performance](outputs/dashboard_screenshots/02_delivery_performance.png)

### 3. Customer Experience

Analyzes customer review patterns and explores differences in review outcomes across delivery status and delay groups.

Key metrics and visuals include:

- Orders With Reviews
- Average Review Score
- Low Review Orders
- Low Review Rate
- Review score distribution
- Review trends over time
- Review performance by customer state

![Customer Experience](outputs/dashboard_screenshots/03_customer_experience.png)

## Key Business Insights

This section presents the main findings from the delivery and customer review analysis.

Each insight is documented using the following structure:

- **Observation:** What pattern or difference was identified?
- **Evidence:** Which metrics or comparisons support the finding?
- **Interpretation:** What does the result suggest about operational performance or customer experience?
- **Business Implication:** Why might this finding matter to the business?
- **Recommendation:** What could the business investigate or consider improving?

See [`docs/business_insights.md`](docs/business_insights.md) for detailed findings and recommendations.

## Limitations

- The analysis is based on historical marketplace data and may not reflect current operational conditions.
- Customer review records do not necessarily represent every order or every customer experience.
- Review scores aggregated at order level may differ from averages calculated directly from individual review records.
- Delivery performance metrics depend on the availability and validity of delivery timestamps.
- Observed differences between late and on-time orders do not establish that delivery delays directly cause lower customer satisfaction.
- Geographical comparisons should be interpreted alongside order volumes and sample sizes.
- Recommendations are exploratory and should be evaluated with additional operational context before implementation.
- Has not yet delved into an analysis of the customer experience for each individual product item. (will be added asap)

## Repository Structure

```text
olist-customer-experience/
├── data/
│   ├── raw/
│   └── processed/
├── sql/
│   ├── 01_data_quality.sql
│   ├── 02_data_profiling.sql
│   ├── 03_data_modeling.sql
│   ├── 04_data_preparation.sql
│   ├── 05_validation.sql
│   ├── 06_delivery_analysis.sql
│   ├── 07_review_analysis.sql
│   └── 08_delivery_review_analysis.sql
├── powerbi/
│   └── Olist_Analysis.pbix
├── screenshots/
│   └── 01_overview.png
│   └── 02_delivery_performance.png
│   └── 03_customer_experience.png
├── docs/
│   ├── transformation_notes.md
│   ├── modeling_notes.md
│   ├── data_quality_report.md
│   ├── dax_measures_dictionary.md
│   └── business_insights.md
└── README.md
```

## How to Explore This Project

1. Review the dashboard screenshots to understand the main analytical findings.
2. Explore the SQL scripts to follow the data preparation, validation, and analysis process.
3. Review the data modeling documentation to understand table relationships and granularity.
4. Open `powerbi/Olist_Analysis.pbix` in Power BI Desktop to interact with the report.
5. Read `docs/business_insights.md` for detailed findings, interpretations, and recommendations.