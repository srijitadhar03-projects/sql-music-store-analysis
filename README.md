# sql-music-store-analysis
# Digital Music Store — SQL Sales Analysis

## Overview
Analysis of a digital music store's sales, customers, and product
performance using SQL (SQLite). Dataset: Chinook sample database
(2021–2025).

## Tools
DB Browser for SQLite, SQL (joins, CTEs, window functions).

## Business questions answered
1. Overall revenue, orders, and customer base
2. Top revenue markets by country
3. Highest lifetime-value customers
4. Year-over-year revenue trend
5. Best-selling product genres
6. Top-earning artists
7. Year-over-year growth % (LAG window function)
8. Top customer per country (RANK window function)

## Key insights
- USA drives ~22% of revenue; top 5 countries = majority of sales.
- Rock is the anchor genre at ~35% of revenue.
- Revenue is flat/mature (2021–2025), so growth depends on
  acquisition and upselling rather than organic lift.

## Files
- `music_store_analysis.sql` — all queries
- `/screenshots` — query results
