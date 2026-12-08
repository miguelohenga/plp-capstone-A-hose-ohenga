-- QUERY 1: Top 15 Countries by Mobile Money Adoption
SELECT 
    economycode, 
    ROUND(AVG(fin17a) * 100, 2) AS adoption_rate_percentage,
    COUNT(*) AS total_respondents
FROM findex_clean
GROUP BY economycode
ORDER BY adoption_rate_percentage DESC
LIMIT 15;

-- QUERY 2: Gender Gap in Adoption by Country
SELECT 
    economycode,
    ROUND(AVG(CASE WHEN female = 1 THEN fin17a END) * 100, 2) AS female_adoption_pct,
    ROUND(AVG(CASE WHEN female = 0 THEN fin17a END) * 100, 2) AS male_adoption_pct
FROM findex_clean
GROUP BY economycode
HAVING female_adoption_pct IS NOT NULL AND male_adoption_pct IS NOT NULL;

-- QUERY 3: Countries with High Adoption (Using HAVING)
SELECT 
    economycode, 
    ROUND(AVG(fin17a) * 100, 2) AS adoption_rate
FROM findex_clean
GROUP BY economycode
HAVING AVG(fin17a) > 50.0
ORDER BY adoption_rate DESC;

-- QUERY 4: Year-over-Year Growth (Using Window Function)
WITH YearlyAdoption AS (
    SELECT 
        year, 
        AVG(fin17a) * 100 AS global_adoption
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
SELECT 
    CASE 
        WHEN age BETWEEN 15 AND 24 THEN 'Youth (15-24)'
        WHEN age BETWEEN 25 AND 54 THEN 'Adults (25-54)'
        ELSE 'Seniors (55+)'
    END AS age_group,
    ROUND(AVG(fin17a) * 100, 2) AS adoption_rate,
    COUNT(*) AS total_users
FROM findex_clean
GROUP BY age_group
ORDER BY adoption_rate DESC;
