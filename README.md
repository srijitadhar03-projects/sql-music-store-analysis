# Digital Music Store — SQL Sales Analysis

## Overview
Analysis of a digital music store's sales, customers, and product performance using SQL (SQLite). The project answers eight business questions a real sales or analytics team would ask — covering revenue, markets, customer value, product trends, and growth.

**Dataset:** Chinook sample database (2021–2025)
**Tools:** DB Browser for SQLite · SQL (joins, CTEs, window functions)

## Business questions answered
1. Overall revenue, orders, and customer base
2. Top revenue markets by country
3. Highest lifetime-value customers
4. Year-over-year revenue trend
5. Best-selling product genres
6. Top-earning artists
7. Year-over-year growth % (using the LAG window function)
8. Top customer per country (using the RANK window function)

## Key insights

**The USA is the dominant market**, driving ~22% of total revenue (₹523 of ₹2,329), with the top 5 countries accounting for the majority of sales.

![Top markets by country](Q2_top_markets_by_country.png)

**Rock is the anchor product category**, generating ~35% of all revenue — far ahead of Latin and Metal. Inventory and promotions should reflect this concentration.

![Top genres by revenue](Q5_top_genres.png)

**Revenue is flat and mature.** Across 2021–2025 sales stayed roughly level, with year-over-year growth swinging between +7.1% and −5.6% and no clear upward trend — meaning growth depends on customer acquisition and upselling rather than organic lift.

![Year-over-year growth](Q7_yoy_growth.png)

**Value comes from retention, not big spenders.** The top customers each placed around 7 orders, so lifetime value is built on repeat purchases rather than large one-off sales.

![Top customer per country](Q8_top_customer_per_country.png)

## Techniques used
- Multi-table joins across customers, invoices, line items, tracks, albums, artists, and genres
- Aggregation with GROUP BY, SUM, COUNT, AVG
- Date-based trend analysis with strftime
- CTEs (WITH clauses) for readable, layered queries
- Window functions — LAG for year-over-year growth and RANK for customer segmentation

## Files
- `music_store_analysis.sql` — all queries
- `Q1`–`Q8` `.png` — query result screenshots
