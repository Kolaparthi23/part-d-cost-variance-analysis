# Medicare Part D Cost-Variance Analysis

**SQL · Python · Power BI | Healthcare / PBM Analytics Portfolio Project**

## Business Question
**Which drug classes show unusual cost patterns, and what could a payer/PBM team investigate or act on?**

## Project Objective
This project analyzes a synthetic Medicare Part D-schema claims dataset to understand drug-cost patterns across therapeutic classes. The analysis goes beyond raw total cost by examining **cost per beneficiary, year-over-year growth, claims per beneficiary, and cost distribution**.

The goal is to demonstrate how a data analyst can move from a healthcare business question → KPI definition → SQL analysis → Python validation/visualization → business recommendation.

## Dataset
- **13,060 records**
- **8 drug classes**
- **2021–2022**
- Synthetic values designed for portfolio practice using a Medicare Part D-style schema
- Includes drug, prescriber, claims, beneficiary, day-supply, and cost fields

> The dataset is synthetic. It does not contain real patient information.

## Tools
| Tool | Purpose |
|---|---|
| **SQL** | Aggregation, conditional aggregation, CTEs, window functions, KPI calculations |
| **Python / pandas** | Data validation, transformation, EDA |
| **Matplotlib / Seaborn** | Cost comparison and distribution visualizations |
| **Power BI** | Interactive dashboard and KPI presentation |

## Analysis Performed
### 1. Cost analysis
- Average claim-level cost by drug class
- Total cost ranking
- High-cost claim counts
- Cost per beneficiary

### 2. Trend analysis
- 2021 vs 2022 total-cost growth
- 2021 vs 2022 cost-per-beneficiary growth

### 3. Utilization analysis
- Claims per beneficiary by drug class

### 4. Distribution analysis
- Cost distribution and outlier review

## Key Findings
- **Oncology** had the highest total cost (~$405.4M) and highest cost per beneficiary (~$1,575), followed by **Autoimmune** (~$338.0M and ~$1,308 per beneficiary).
- **Respiratory** had the fastest total-cost growth (**+10.67%**) and fastest cost-per-beneficiary growth (**+14.70%**) from 2021 to 2022, while beneficiaries declined by about 3.5%.
- **Autoimmune** had the largest total-cost decline (**-11.66%**) from 2021 to 2022.
- Claims per beneficiary were relatively stable across classes (~1.66–1.69), so utilization frequency alone does not explain the large cost differences.
- The highest observed claim-level cost was approximately **$1.97M**, supporting the need to look at distribution and outliers rather than averages alone.

## Business Recommendations
- **Oncology & Autoimmune:** prioritize formulary/tier and utilization-management review because of high cost per beneficiary.
- **Respiratory:** investigate rising cost per beneficiary, including potential drug-mix or pricing changes.
- **Outlier claims:** use high-cost claims as a screening population for deeper clinical, pricing, or data-quality review.

> These are analytical recommendations, not claims that any particular drug or provider is inappropriate. Actual payer action would require additional clinical, formulary, pricing, and provider-level context.

## Dashboard Preview
Add exported Power BI screenshots to `dashboard/screenshots/` and embed the strongest one here before publishing the repository.

## Repository Structure
```text
Medicare-Part-D-Cost-Variance-Analysis/
│
├── README.md
├── summary.md
│
├── data/
│   └── part_d_claims.csv
│
├── sql/
│   └── part_d_analysis.sql
│
├── python/
│   └── part_d_eda.ipynb
│
├── dashboard/
│   ├── part_d_dashboard.pbix
│   └── screenshots/
│
└── figures/
    ├── average_cost_by_drug_class.png
    ├── cost_distribution_by_drug_class.png
    └── yoy_cost_growth.png
```

## How to Reproduce
1. Load `data/part_d_claims.csv` into your SQL environment as `part_d_claims`.
2. Run the queries in `sql/part_d_analysis.sql`.
3. Open `python/part_d_eda.ipynb` for the Python EDA workflow.
4. Open `dashboard/part_d_dashboard.pbix` in Power BI Desktop.

## Scope Note
The dataset contains prescriber-level fields, but this portfolio version focuses on **drug-class and cost analysis**. Provider-level anomaly analysis is intentionally outside the current scope.

## About
Built as a portfolio project to demonstrate healthcare/PBM domain knowledge combined with SQL, Python, and Power BI analytics.
