# Retail Sales Dashboard

![Power BI](https://img.shields.io/badge/Power%20BI-PBIP-F2C811?logo=powerbi&logoColor=black) ![SQL](https://img.shields.io/badge/SQL-SQLite-336791) ![Python](https://img.shields.io/badge/Python-3.11-3776AB)

![Retail Sales Power BI dashboard](screenshots/dashboard.png)

A portfolio-ready retail analytics project built with SQL and a native, source-controlled Power BI project. It analyzes 9,994 public Superstore order lines across revenue, margin, category, customer, geography, discounts, and fulfillment.

## Headline findings

- Revenue: **$2,297,201**; profit: **$286,397** across **5,009 orders**.
- **West** is the largest region by revenue at **$725,458**.
- **Tables** is the weakest sub-category by profit (**$-17,726**), a clear pricing/assortment review candidate.
- Discount-band SQL isolates where margin turns negative and supports targeted promotion guardrails.

## Open the dashboard

1. Install Power BI Desktop (June 2026 or newer).
2. Run `python src/configure_powerbi_paths.py` if the repository was moved.
3. Open `powerbi/RetailSalesDashboard.pbip`.
4. Select **Home > Refresh**.

The report contains two pages: **Executive Overview** and **Analysis Detail**.

## Repository map

```text
data/processed/        Power BI-ready CSV extracts
data/retail_sales.db   SQLite analytical database
powerbi/               Native PBIP + PBIR + TMDL source
sql/                   Schema and business analysis queries
src/                   Reproducible data/path scripts
docs/                  Data source and Power BI notes
```

## Business questions

1. Which categories, products, and regions create or destroy profit?
2. How are revenue and profit trending year over year?
3. At what discount levels does margin deteriorate?
4. Which shipping modes and markets have the longest lead times?
5. Where should merchandising and promotion strategy change?

## Data source

Public Sample Superstore dataset mirror: `https://huggingface.co/s-a-n-08/superstoredataset1/resolve/main/Sample%20-%20Superstore.csv`. This project is for portfolio/educational use.
