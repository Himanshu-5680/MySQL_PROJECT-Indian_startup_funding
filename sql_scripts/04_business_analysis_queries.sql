-- ============================================================================
-- Level 1: Basic Filtering & Aggregation (Phase 4 — Module 1 + Module 3 Basics)
-- ============================================================================

-- 1. How many total unique startups exist in the database, and across how
-- many distinct Indian cities are they distributed?

SELECT COUNT(DISTINCT (startup_name)) AS Unique_startups
FROM startups;
-- 2349.

SELECT COUNT(DISTINCT city) AS Served_Indian_cities
FROM startups
WHERE city NOT IN (
    'USA', 'New York', 'US', 'Houston', 'California', 'NY', 'Boston', 'UK',
    'London', 'SFO', 'Seattle', 'Singapore', 'Nairobi', 'Cambridge',
    'Santa Monica', 'Burnsville', 'San Francisco', 'N/A'
)
  AND city NOT LIKE '%New York%'
  AND city NOT LIKE '%Singapore%';
-- 84 indian cities.


-- 2. (ORDER BY, LIMIT): What are the top 10 largest single funding deals (amount_usd ) in Indian
-- startup history?

SELECT deal_id, amount_usd
FROM funding_deals
WHERE amount_usd IS NOT NULL
ORDER BY amount_usd DESC
LIMIT 10;


-- 3. List all startups whose sub_vertical contains 'Artificial Intelligence' ,
-- 'Machine Learning' , or 'Data'.

SELECT startup_name, sub_vertical
FROM startups
WHERE sub_vertical LIKE '%Artificial Intelligence%'
   OR sub_vertical LIKE '%Machine Learning%'
   OR sub_vertical LIKE '%Data%';


-- 4. (Ranges — BETWEEN & IN): Retrieve all funding deals where amount_usd is between
-- 1000000 ($1M) and 5000000 ($5M) and the round is either 'Seed Funding' or 'Angel
-- Funding' .

SELECT *
FROM funding_deals
WHERE amount_usd BETWEEN 1000000 AND 5000000
  AND investment_type IN ('Seed Funding', 'Angel Funding');


-- 5. Which are the top 10 Indian cities with the highest number of
-- registered startups?

SELECT city, count(startup_id) AS No_of_startups
FROM startups
WHERE city != 'nan'
GROUP BY city
ORDER BY COUNT(startup_id) DESC
LIMIT 10;


-- 6. For each investment_type (e.g., Private Equity, Seed
-- Funding, Series A), calculate total deals , total capital invested , and average deal
-- size .

SELECT
    investment_type,
    count(deal_id) AS Total_deals,
    SUM(amount_usd) as Total_capital_invested,
    AVG(amount_usd) AS Avg_deal_size
FROM funding_deals
GROUP BY investment_type;


-- 7. List only those investors (investors_name ) who have participated in
-- at least 10 or more funding deals (exclude 'Undisclosed' )

SELECT investors_name
FROM funding_deals
WHERE investors_name NOT IN (
    'Undisclosed', 'Undisclosed Investors', 'Undisclosed Investor', 'N/A'
)
GROUP BY investors_name
HAVING count(deal_id) >= 10;
