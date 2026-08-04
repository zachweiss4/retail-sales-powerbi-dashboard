# Retail Sales Power BI Dashboard

![Power BI](https://img.shields.io/badge/Power%20BI-PBIP-F2C811?logo=powerbi&logoColor=black)
![SQL](https://img.shields.io/badge/SQL-SQLite-336791)
![Python](https://img.shields.io/badge/Python-Data%20Prep-3776AB)

![Retail Sales Power BI dashboard](screenshots/dashboard.png)

## 30-second reviewer summary

| Portfolio checkpoint | How this project answers it |
|---|---|
| Business problem | Find where a retail business is growing revenue but losing profit through discounting, product mix, and fulfillment patterns. |
| Final data product | Two-page Power BI dashboard with executive KPIs, slicers, trends, category analysis, and profitability drilldowns. |
| Main tools | SQL, SQLite, Python, Power BI, DAX, PBIP/PBIR/TMDL source control. |
| What to look at first | The KPI strip, profit by sub-category, and discount-band margin analysis. |
| Main recommendation | Protect margin by reviewing aggressive discounting and fixing loss-making sub-categories such as Tables, Bookcases, and Supplies. |

## Project context

This dashboard is a business analytics project built around a common retail problem: leadership wants to know where sales are growing, where profit is leaking, and which product or customer segments deserve attention.

I treated this like a small executive reporting build for a retail company. The goal was not just to show revenue, but to connect revenue to profitability, discounting, region, product category, and fulfillment. A sales dashboard is easy to make noisy, so I designed this one around a simple question:

> If I were managing this retail business, where would I look first to improve performance?

The answer is a dashboard that starts with executive KPIs and then gives enough detail to investigate the "why" behind them.

## What this project demonstrates

- SQL analysis on a public retail order dataset
- Data cleaning and modeling for Power BI
- DAX measures for revenue, profit, margin, orders, units, discounts, and shipping performance
- A source-controlled Power BI Project (`.pbip`) instead of a single binary-only `.pbix`
- Dashboard design with slicers, KPI cards, trend visuals, and drilldown-style analysis pages

## Business questions answered

This dashboard is built to answer questions a retail manager or analyst would actually care about:

1. How much revenue and profit did the business generate?
2. Which regions and customer segments are driving sales?
3. Which categories and sub-categories create the most profit?
4. Where are discounts damaging margin?
5. Are fulfillment times different by shipping mode or region?
6. Which products look strong on sales but weak on profitability?

## Headline results

The dataset contains 9,994 retail order lines and 5,009 distinct orders.

Key metrics from the finished model:

| Metric | Result |
|---|---:|
| Total sales | $2,297,201 |
| Total profit | $286,397 |
| Profit margin | 12.5% |
| Orders | 5,009 |

Notable findings:

- The West region is the largest region by revenue.
- Tables are a major profit problem even though they generate meaningful sales.
- Discounting is one of the clearest margin-leakage areas.
- The most useful view is not revenue alone; it is revenue next to profit and margin.

## Actionable recommendations

This is the part I would emphasize in an interview because it turns the dashboard from a technical project into a business project.

1. Review the discount strategy before increasing promotional volume.
   - Orders with no discount produced about $320,987 in profit at a 29.5% margin.
   - Discounts above 30% produced about $125,007 in losses at a -48.2% margin.
   - The recommendation is to set stricter approval rules for deep discounts and track margin by discount band.

2. Investigate loss-making sub-categories.
   - Tables generated about $206,966 in sales but lost about $17,726.
   - Bookcases and Supplies were also negative-profit sub-categories.
   - The recommendation is to review pricing, supplier costs, and whether these products are being used as loss leaders.

3. Use region performance to prioritize where to scale.
   - West is the largest region by revenue and profit.
   - East is also strong, while Central has weaker profitability relative to its sales volume.
   - The recommendation is to compare sales strategy and product mix across regions instead of treating all regions the same.

4. Make margin a first-class KPI.
   - A dashboard that only reports sales would hide the biggest issue.
   - The recommendation is to track profit margin next to revenue in every executive review.

## How this fits the portfolio guidance from the video

The video warns against projects that look like generic tutorials or only show tools. I adjusted this project so the README makes the business case clear.

- It starts with a real business problem: revenue growth versus profitability.
- It includes a final working data product: a Power BI dashboard.
- It includes SQL, data modeling, and DAX, but those are presented as the method, not the final outcome.
- It includes recommendations a retail stakeholder could act on.
- It uses a clear structure so someone skimming the repo can quickly understand the goal, tools, data, results, and next steps.

The one caveat is that Sample Superstore is a common practice dataset. To avoid making this feel like a copied tutorial, the project is framed around margin leakage, discount policy, and product profitability rather than just "make a sales dashboard."

## Dashboard walkthrough

The report has two pages.

### Page 1: Executive Overview

This page is designed for a fast read. It answers: "How is the business doing overall?"

It includes:

- KPI cards for revenue, profit, margin, and orders
- Monthly revenue trend
- Profit by sub-category
- Sales mix by customer segment
- Regional revenue and profit comparison
- Year and region slicers

This page is the one I would show first in an interview or portfolio review because it tells the business story quickly.

### Page 2: Analysis Detail

This page is built for deeper investigation.

It includes:

- Units sold
- Average order value
- Average discount
- Average shipping days
- Category and shipping mode slicers
- Additional cuts by product category, shipping behavior, and customer/order performance

The point of the second page is to move from "what happened?" to "where should we investigate?"

## Data source

The project uses a public Sample Superstore dataset mirror:

`https://huggingface.co/s-a-n-08/superstoredataset1/resolve/main/Sample%20-%20Superstore.csv`

The data is commonly used for BI practice projects because it includes realistic order-level retail fields such as:

- Order date
- Ship date
- Region
- Segment
- Category and sub-category
- Sales
- Quantity
- Discount
- Profit

This project is for educational and portfolio use.

## How the data was prepared

The raw CSV was loaded and standardized with Python, then stored in SQLite for repeatable analysis.

The pipeline is:

```text
Public Superstore CSV
        -> Python cleaning and type conversion
        -> SQLite database
        -> Power BI-ready CSV extracts
        -> Power BI semantic model and dashboard
```

Important modeling choices:

- Dates were normalized into a separate Date table.
- Sales and profit calculations are stored as DAX measures.
- The Power BI report is saved as a PBIP project so the model and report layout can be tracked in GitHub.

## SQL included

The `sql/` folder includes queries for:

- Executive KPIs
- Monthly revenue and profit trend
- Year-over-year sales growth
- Category and sub-category profitability
- Discount-band margin analysis
- Regional scorecard
- Products destroying the most value

Example business logic from the project:

```sql
SELECT
  ROUND(SUM(sales), 2) AS revenue,
  ROUND(SUM(profit), 2) AS profit,
  ROUND(100.0 * SUM(profit) / NULLIF(SUM(sales), 0), 2) AS margin_pct,
  COUNT(DISTINCT order_id) AS orders
FROM sales;
```

## Repository structure

```text
data/
  processed/              Power BI-ready CSV extracts
  retail_sales.db         SQLite analytical database
  data_dictionary.csv     Field definitions

docs/
  DATA_SOURCES.md         Dataset notes
  POWER_BI_BUILD.md       Power BI build notes
  QA.md                   Validation notes

powerbi/
  RetailSalesDashboard.pbip
  RetailSalesDashboard.Report/
  RetailSalesDashboard.SemanticModel/

sql/
  00_schema.sql
  01_business_analysis.sql

src/
  load_retail_data.py
  configure_powerbi_paths.py
```

## How to open the dashboard

1. Download or clone this repository.
2. Open Power BI Desktop.
3. Open:

   `powerbi/RetailSalesDashboard.pbip`

4. In Power BI Desktop, select **Home > Refresh**.

## Why PBIP is used

This project uses Power BI Project format (`.pbip`) because it is better for GitHub than a single `.pbix` file.

With PBIP, the report layout and semantic model are stored as readable project files. That means the project can be version-controlled, reviewed, and updated more cleanly. A `.pbix` file is easier to share manually, but it behaves like one large binary file in Git.

## What I would improve next

If I continued developing this dashboard, I would add:

- A product-level profitability page
- A discount recommendation view
- A map or territory performance page
- Customer cohort or repeat-purchase analysis
- A tooltip page for product/category detail

## Main takeaway

This dashboard shows the core business analytics workflow: take raw sales data, structure it with SQL/Python, build measures in Power BI, and turn the output into a decision-focused dashboard. The main story is that revenue alone is not enough; profitability, discount behavior, and product mix tell the real story.
