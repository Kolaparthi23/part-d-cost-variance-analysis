/*
============================================================
Medicare Part D Cost-Variance Analysis
SQL portfolio project
Dataset: synthetic Medicare Part D-schema claims data (13,060 rows)
============================================================

Scope:
- Compare drug classes by cost
- Normalize cost by beneficiary volume
- Measure year-over-year cost growth
- Examine utilization intensity
- Demonstrate CTEs and window functions
*/

-- 1. Average claim-level drug cost by drug class
SELECT
    Drug_Class,
    AVG(Tot_Drug_Cst) AS avg_cost_per_claim
FROM part_d_claims
GROUP BY Drug_Class
ORDER BY avg_cost_per_claim DESC;

-- 2. Count high-cost claims (> $10,000) by drug class
WITH high_cost_claims AS (
    SELECT Drug_Class
    FROM part_d_claims
    WHERE Tot_Drug_Cst > 10000
)
SELECT
    Drug_Class,
    COUNT(*) AS high_cost_claim_count
FROM high_cost_claims
GROUP BY Drug_Class
ORDER BY high_cost_claim_count DESC;

-- 3. Rank drug classes by total drug cost
SELECT
    Drug_Class,
    SUM(Tot_Drug_Cst) AS total_cost,
    RANK() OVER (ORDER BY SUM(Tot_Drug_Cst) DESC) AS cost_rank
FROM part_d_claims
GROUP BY Drug_Class
ORDER BY cost_rank;

-- 4. Rank individual claims within each drug class by cost
SELECT
    Drug_Class,
    Tot_Drug_Cst,
    ROW_NUMBER() OVER (
        PARTITION BY Drug_Class
        ORDER BY Tot_Drug_Cst DESC
    ) AS rank_within_class
FROM part_d_claims;

-- 5. Compare each claim with its drug class's average cost
SELECT
    Drug_Class,
    Tot_Drug_Cst,
    AVG(Tot_Drug_Cst) OVER (
        PARTITION BY Drug_Class
    ) AS class_avg_cost
FROM part_d_claims;

-- 6. Cost per beneficiary by drug class
SELECT
    Drug_Class,
    SUM(Tot_Drug_Cst) * 1.0 / SUM(Tot_Benes) AS cost_per_beneficiary
FROM part_d_claims
GROUP BY Drug_Class
ORDER BY cost_per_beneficiary DESC;

-- 7. Year-over-year total cost growth by drug class
SELECT
    Drug_Class,
    SUM(CASE WHEN Year = 2021 THEN Tot_Drug_Cst END) AS cost_2021,
    SUM(CASE WHEN Year = 2022 THEN Tot_Drug_Cst END) AS cost_2022,
    ROUND(
        (
            SUM(CASE WHEN Year = 2022 THEN Tot_Drug_Cst END)
            - SUM(CASE WHEN Year = 2021 THEN Tot_Drug_Cst END)
        ) * 100.0
        / SUM(CASE WHEN Year = 2021 THEN Tot_Drug_Cst END),
        2
    ) AS pct_growth
FROM part_d_claims
GROUP BY Drug_Class
ORDER BY pct_growth DESC;

-- 8. Year-over-year growth in cost per beneficiary
WITH cost_per_beneficiary AS (
    SELECT
        Drug_Class,
        SUM(CASE WHEN Year = 2021 THEN Tot_Drug_Cst END) * 1.0
            / SUM(CASE WHEN Year = 2021 THEN Tot_Benes END) AS cost_per_bene_2021,
        SUM(CASE WHEN Year = 2022 THEN Tot_Drug_Cst END) * 1.0
            / SUM(CASE WHEN Year = 2022 THEN Tot_Benes END) AS cost_per_bene_2022
    FROM part_d_claims
    GROUP BY Drug_Class
)
SELECT
    Drug_Class,
    cost_per_bene_2021,
    cost_per_bene_2022,
    ROUND(
        (cost_per_bene_2022 - cost_per_bene_2021) * 100.0
        / cost_per_bene_2021,
        2
    ) AS pct_growth
FROM cost_per_beneficiary
ORDER BY pct_growth DESC;

-- 9. Claims per beneficiary by drug class
SELECT
    Drug_Class,
    SUM(Tot_Clms) * 1.0 / SUM(Tot_Benes) AS claims_per_beneficiary
FROM part_d_claims
GROUP BY Drug_Class
ORDER BY claims_per_beneficiary DESC;

-- 10. Basic data validation checks
SELECT COUNT(*) AS row_count
FROM part_d_claims;

SELECT
    MIN(Year) AS min_year,
    MAX(Year) AS max_year,
    COUNT(DISTINCT Drug_Class) AS drug_class_count
FROM part_d_claims;
