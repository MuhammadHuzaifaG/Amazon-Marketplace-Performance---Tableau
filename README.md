# Amazon-Marketplace-Performance

## [Live Dashboard](https://public.tableau.com/app/profile/muhammadhuzaifa/viz/AmazonMarketplacePerformanceSALEVOTD/Dashboard1) | [Presentation](https://docs.google.com/presentation/d/e/2PACX-1vQeJNIvFvyPQPUL1753CMgh_oQ5PEcdM3DJ0KUDQt-h4dqtC8piOw7iXpOb0EL_gTrPf1Wh_3wKGo13/pub?start=true&loop=false&delayms=3000) | [SQL](https://github.com/MuhammadHuzaifaG/Amazon-Marketplace-Performance---Tableau/blob/main/AmazonProductAnalysis.sql)
# Amazon Marketplace Performance Analysis

## Project Overview

This portfolio project analyzes Amazon marketplace sales and product-level marketplace data using SQL and Tableau.

The Tableau dashboard focuses on sales transactions, quantity sold, courier status, fulfillment, geographic distribution, customer type, and product performance. The SQL script provides exploratory analysis and cleaning logic for an Amazon product catalog containing prices, discounts, ratings, review counts, categories, and product links.

The project explores 7,190 unique SKUs, 116.6K units sold, and ₹78.59M in gross sales across the Tableau sales dataset.

## Dashboard Preview

<img width="1103" height="565" alt="Amazon Marketplace Performance dashboard" src="https://github.com/user-attachments/assets/860e8199-6476-4258-8bb1-a12478b14846" />

**Live Dashboard:** [Tableau Public](https://public.tableau.com/app/profile/muhammadhuzaifa/viz/AmazonMarketplacePerformanceSALEVOTD/Dashboard1)

**Presentation:** [Project Presentation](https://docs.google.com/presentation/d/e/2PACX-1vQeJNIvFvyPQPUL1753CMgh_oQ5PEDV0_n0n9o2l8e1OZ1ZgRPSMcmO2x9d4eTqPj5xQnS/view)

## Project Objectives

- Measure marketplace sales, quantity sold, and product performance.
- Identify the strongest sales periods and categories.
- Compare B2B and customer sales.
- Evaluate fulfillment and courier performance.
- Identify high-demand states and high-volume SKUs.
- Analyze the relationship between product pricing, discounts, ratings, and review activity.
- Create an interactive Tableau dashboard for operational decision-making.

## Repository Contents

| File | Description |
|---|---|
| `Amazon Marketplace Performance #SALE #VOTD.twbx` | Tableau packaged workbook containing the dashboard, worksheets, and embedded data extract |
| `AmazonProductAnalysis.sql` | SQL script for table setup, cleaning, exploratory data analysis, and category or product analysis |
| `amazon.csv` | Amazon product catalog used for product, category, pricing, discount, rating, and review analysis |
| `README.md` | Project documentation |

## Data Sources

The project contains two different analytical datasets:

### Tableau Sales Dataset

The packaged Tableau workbook contains an Amazon sales report with fields including:

- Order ID
- Order date
- Order status
- Fulfillment method
- Sales channel
- Ship service level
- Style
- SKU
- Product category
- Product size
- ASIN
- Courier status
- Quantity
- Currency
- Amount
- Shipping city, state, country, and postal code
- Promotion IDs
- B2B indicator
- Fulfilled-by method

The dashboard uses this dataset to calculate transaction quantities and sales values.

### Amazon Product Dataset

`amazon.csv` contains 1,465 rows and 16 columns with Amazon product information:

- Product ID and name
- Main and subcategories
- Discounted and actual price
- Discount percentage
- Rating
- Rating count
- Review title and content
- Product images and links
- Customer and review identifiers

The product dataset contains 1,351 unique product IDs and nine main category groups.

## Key Dashboard Metrics

| Metric | Value |
|---|---:|
| Unique SKUs | 7,190 |
| Units Sold | 116.6K |
| Gross Revenue | ₹78.59M |
| Amazon.in Sales Channel Concentration | 99.86% |
| Peak Weekly Category Sales | ₹3.93M |
| Courier Shipments | 109.9K |

## Critical Business Questions Answered

### Sales Performance

- What is the total revenue generated during the reporting period?
- How many units were sold?
- How many unique products contributed to sales?
- How does weekly sales performance change over time?
- Which weeks generate the highest revenue?
- Which product categories produce the highest revenue?

### Product and SKU Performance

- Which SKUs have the highest quantity sold?
- Which SKUs generate the highest sales value?
- Which products should be prioritized for inventory or promotions?
- Which categories represent the strongest commercial opportunity?
- How are sales distributed across product sizes?

### Channel and Customer Analysis

- Which sales channel generates the majority of demand?
- How concentrated is revenue across sales channels?
- What is the difference between B2B and customer sales?
- Which customer segment requires separate marketing or fulfillment strategies?

### Fulfillment and Delivery

- Which fulfillment method is used most frequently?
- How many shipments were completed successfully?
- How does courier status vary across orders?
- Are fulfillment volumes aligned with marketplace demand?
- Which courier states indicate shipping or delivery exceptions?

### Geographic Demand

- Which states generate the highest sales quantity?
- Where is marketplace demand geographically concentrated?
- Which cities or states should receive priority inventory allocation?
- How does category demand change by shipping location?

### Pricing and Product Evaluation

- What is the average actual price and discounted price?
- How does discounting affect product positioning?
- Which discount ranges contain the largest number of products?
- Which categories offer the deepest average discounts?
- Which products have strong ratings and high review counts?
- Do highly discounted products receive better or worse customer ratings?

### Data Quality and Duplicate Analysis

- How many product records repeat the same product ID?
- Are duplicate product records identical or do they represent additional reviews or transactions?
- Are price, rating, and rating-count fields stored in formats that require cleaning?
- Which product IDs do not contain enough valid data for reliable analysis?

## Tableau Dashboard Design

The Tableau workbook includes the following worksheets:

- Amount by Week and Category
- B2B vs Customer Sales
- Currency
- Fulfillment Method Analysis
- Quantity by Courier Status
- Quantity by Sales Channel
- Quantity by Geographical Area
- Quantity by Week
- Top 10 States by Quantity
- Total Amount
- Total Products
- Total Quantity
- Total Sales by Size
- Top 10 SKUs by Quantity Sold

The dashboard is organized around:

- Revenue KPIs
- Quantity KPIs
- Unique SKU KPIs
- Weekly trend lines
- Sales-channel breakdown
- State-level geographic analysis
- Courier-status analysis
- Category and size filters
- B2B and customer comparisons
- Fulfillment analysis
- Top-SKU rankings

## Interactive Filters

The dashboard includes filters for:

- Week
- Ship state
- Product category
- Product size
- Order attributes available in the underlying Tableau extract

These filters allow users to identify changes in demand, sales, and fulfillment by time, location, category, and product segment.

## SQL Analysis Process

The SQL script follows an exploratory and descriptive analytics workflow.

### Database and Table Setup

The script creates an Amazon database and a raw table for product-level records.

The raw table stores:

- Product metadata
- Actual and discounted prices
- Discount percentage
- Ratings and rating counts
- Review details
- Customer details
- Product and image links

### Data Import

The intended import process uses the SQL bulk-import functionality to load `amazon.csv` into the raw table.

### Duplicate Detection

Duplicate product IDs are identified using grouped record counts.

```sql
SELECT
    product_id,
    COUNT(*) AS row_occurrences
FROM amazon_raw
GROUP BY product_id
HAVING COUNT(*) > 1
ORDER BY row_occurrences DESC;
```

This identifies repeated SKUs that may require deduplication or distinct review aggregation.

### Data Cleaning

The cleaning section demonstrates:

- Trimming text values
- Validating rating values
- Converting valid ratings to decimal format
- Removing thousands separators from rating counts
- Filtering records without product IDs
- Selecting review and product information
- Applying row-number logic to prioritize duplicate products

The script also contains concepts for extracting main and subcategories, calculating savings, and calculating discount percentages.

### Category Performance

The intended category analysis evaluates:

- Product count
- Average actual price
- Average discounted price
- Average discount percentage
- Average rating
- Total rating count

Results can be filtered to categories containing at least five products and ordered by customer engagement.

### Top Product Analysis

The top-product logic uses rating, rating count, and ranking functions to identify strong products within each category.

This analysis is suitable for identifying:

- Category leaders
- High-confidence products with sufficient review volume
- Customer-preferred products
- Products that may be suitable for promotions or inventory expansion

### Discount Segmentation

The script divides products into discount tiers:

- Low: less than 20%
- Moderate: 20% to less than 40%
- High: 40% to less than 60%
- Aggressive: 60% or higher

Discount segmentation helps identify whether pricing strategy is concentrated in a particular range.

### Price Segmentation

The script includes a price-tier structure for:

- Low-priced products
- Mid-range products
- Flag or high-value products
- Alert or premium products

The intended output includes product count and total rating count by price tier.

## Product-Level Findings

Based on `amazon.csv`:

- Electronics is the largest category, followed by Computers and Accessories and Home and Kitchen.
- The dataset has 1,351 unique product IDs across 1,465 rows.
- The average valid rating is approximately 4.1.
- The dataset contains approximately 26.77M reported rating interactions.
- The average actual price is approximately ₹5,445.
- The average discounted price is approximately ₹3,125.

## SQL Script Technical Notes

The current SQL script is intended as a data-analysis draft and contains mixed SQL Server and MySQL syntax.

Before running it as a complete script, the following areas should be standardized:

- Use one database engine consistently.
- Replace `LIMIT` with the engine-specific equivalent.
- Standardize bulk-import syntax.
- Review the table-key and index creation statements.
- Replace misspelled column and alias names.
- Remove extra or missing punctuation in queries.
- Correct window-function syntax.
- Validate discount and price calculations.
- Clean currency symbols and thousands separators before numerical conversion.
- Add type-safe decimal columns for monetary values.
- Normalize categories using a consistent category table.
- Add duplicate-key handling before assigning a primary key.
- Validate that all product IDs are unique in the final cleaned table.

These corrections should be applied before using the script as a production ETL or reporting pipeline.

## Dashboard Insights

- Sales-channel concentration is extremely high, with Amazon.in accounting for 99.86% of observed volume.
- Peak weekly category sales reached ₹3.93M.
- Courier shipment volume reached 109.9K units.
- Weekly sales trend analysis helps identify seasonal or campaign-driven performance changes.
- Geographic quantity analysis enables state-level inventory planning.
- SKU ranking identifies the products carrying the greatest operational importance.
- Fulfillment and courier views support monitoring of logistics performance.
- Category and size filters allow targeted analysis of commercial and operational behavior.

## Recommended Business Actions

- Protect inventory for leading SKUs and high-demand states.
- Investigate the limited channel distribution and assess opportunities for additional sales-channel diversification.
- Align stock replenishment with weekly demand patterns.
- Review low-performing or underrepresented categories before expanding assortment.
- Prioritize fulfillment capacity in high-demand shipping regions.
- Compare average ratings and review volume before finalizing promotional priorities.
- Review discounts by category and price tier to avoid unnecessary margin reduction.
- Improve data pipelines so product, order, and review datasets use consistent product identifiers.
- Monitor courier exceptions and shipment status as part of a recurring operations report.

## Tools and Technologies

- Tableau Desktop
- Tableau Public
- SQL
- Amazon marketplace data
- Data cleaning
- Exploratory data analysis
- Data visualization
- Sales and fulfillment analysis
- Product segmentation
- Geographic analysis
- Tableau packaged workbooks
- Git and GitHub

## Data Caveat

The Tableau dashboard and the repository product CSV do not appear to originate from an identical dataset.

The Tableau workbook contains Amazon transaction data with order dates, quantities, shipping locations, fulfillment fields, courier status, sales channels, and revenue. The SQL script and `amazon.csv` contain product catalog and review data with prices, discounts, ratings, and review counts.

The README and business analysis should therefore treat the transaction metrics and product metrics as separate analytical views unless a common product or SKU key is added during data integration.

## Skills Demonstrated

- Translating business questions into analytical views
- Working with SQL for cleaning and exploratory analysis
- Designing Tableau dashboards
- Building KPIs and category rankings
- Filtering and cross-visualization analysis
- Combining commercial, logistics, and geographic perspectives
- Communicating analytical findings for business stakeholders
- Documenting portfolio projects for technical and non-technical audiences
