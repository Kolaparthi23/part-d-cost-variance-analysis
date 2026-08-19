# Project Summary: Medicare Part D Cost-Variance Analysis

## Business Problem
Payer and PBM teams need to understand which drug classes create the largest cost burden and whether high costs are driven by patient volume, utilization, or rising cost per beneficiary.

## Objective
Analyze a synthetic Medicare Part D-schema claims dataset to identify high-cost drug classes, normalize cost by beneficiary volume, measure year-over-year changes, and translate the findings into payer/PBM-oriented actions.

## Dataset
- 13,060 synthetic records
- 8 drug classes
- 2021–2022 data
- Fields include drug class, prescriber information, claims, beneficiaries, day supply, and total drug cost
- Values are synthetic and intended for portfolio practice

## Approach
1. **SQL analysis:** aggregations, conditional aggregation with `CASE WHEN`, CTEs, and window functions (`RANK`, `ROW_NUMBER`, and windowed `AVG`).
2. **Python EDA:** pandas-based validation and exploratory analysis with bar charts, box plots, and year-over-year comparisons.
3. **Power BI:** interactive dashboard for presenting cost KPIs and trends to a non-technical audience.

## Key Findings
- **Oncology** had the highest total cost (~$405.4M) and the highest cost per beneficiary (~$1,575), followed by **Autoimmune** (~$338.0M and ~$1,308 per beneficiary).
- **Respiratory** had the fastest total-cost growth from 2021 to 2022 (**+10.67%**) and the fastest growth in cost per beneficiary (**+14.70%**). Beneficiaries declined by about 3.5%, so the increase was not driven by higher patient volume.
- **Autoimmune** had the largest total-cost decline (**-11.66%**) from 2021 to 2022.
- Claims per beneficiary were relatively consistent across drug classes (approximately **1.66–1.69**), suggesting that large cost differences are more closely associated with cost per treatment than with refill frequency in this dataset.
- The maximum observed claim-level drug cost was approximately **$1.97M**, illustrating the importance of examining distribution and outliers in addition to averages.

## Business Recommendations
- **Oncology and Autoimmune:** prioritize formulary/tier review and targeted utilization-management review because of persistently high cost per beneficiary.
- **Respiratory:** investigate the drivers of rising cost per beneficiary, including potential changes in drug mix or pricing, before the trend compounds.
- **High-cost/outlier claims:** use outlier review as a screening step for deeper clinical, pricing, or data-quality investigation rather than assuming that an outlier is inappropriate utilization.

> **Scope note:** The source dataset contains prescriber-level fields, but this portfolio version focuses on drug-class and cost analysis. Provider-level anomaly analysis is intentionally outside the current scope.

## Tools
**SQL** · **Python (pandas, matplotlib, seaborn)** · **Power BI / DAX**

## Portfolio Takeaway
This project demonstrates an end-to-end analytics workflow: translate a payer/PBM business problem into measurable KPIs, calculate the metrics in SQL, validate and visualize the patterns in Python, and communicate the results through Power BI.
