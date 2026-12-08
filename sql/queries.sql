-- QUERY 1: Overall Mobile Money Adoption by Region
-- Business Question: Which regions have the highest mobile money adoption?
SELECT 
    region, 
    ROUND(AVG(mobile_money) * 100, 2) AS adoption_rate_percentage,
    COUNT(*) AS total_respondents
FROM findex_clean
GROUP BY region
ORDER BY adoption_rate_percentage DESC;

-- QUERY 2: Gender Gap in Adoption
-- Business Question: How does mobile money adoption differ between men and women?
SELECT 
    economy,
    ROUND(AVG(CASE WHEN female = 1 THEN mobile_money END) * 100, 2) AS female_adoption_pct,
    ROUND(AVG(CASE WHEN female = 0 THEN mobile_money END) * 100, 2) AS male_adoption_pct,
    ROUND((AVG(CASE WHEN female = 0 THEN mobile_money END) - AVG(CASE WHEN female = 1 THEN mobile_money END)) * 100, 2) AS gender_gap_pct
FROM findex_clean
GROUP BY economy
HAVING female_adoption_pct IS NOT NULL AND male_adoption_pct IS NOT NULL;

-- QUERY 3: High Adoption Countries (Using HAVING)
-- Business Question: Which countries have an adoption rate higher than 50%?
SELECT 
    economy, 
    ROUND(AVG(mobile_money) * 100, 2) AS adoption_rate
FROM findex_clean
GROUP BY economy
HAVING AVG(mobile_money) > 0.50
ORDER BY adoption_rate DESC;

-- QUERY 4: Year-over-Year Growth (Using Window Function)
-- Business Question: What is the year-over-year growth in mobile money adoption globally?
WITH YearlyAdoption AS (
    SELECT 
        year, 
        AVG(mobile_money) * 100 AS global_adoption
    FROM findex_clean
    GROUP BY year
)
SELECT 
    year, 
    ROUND(global_adoption, 2) AS adoption_rate,
    ROUND(LAG(global_adoption) OVER (ORDER BY year), 2) AS previous_year_adoption,
    ROUND(global_adoption - LAG(global_adoption) OVER (ORDER BY year), 2) AS yoy_growth
FROM YearlyAdoption;

-- QUERY 5: Age Segmentation
-- Business Question: Which age group is most likely to use mobile money?
SELECT 
    CASE 
        WHEN age BETWEEN 15 AND 24 THEN 'Youth (15-24)'
        WHEN age BETWEEN 25 AND 54 THEN 'Adults (25-54)'
        ELSE 'Seniors (55+)'
    END AS age_group,
    ROUND(AVG(mobile_money) * 100, 2) AS adoption_rate,
    COUNT(*) AS total_users
FROM findex_clean
GROUP BY age_group
ORDER BY adoption_rate DESC;
