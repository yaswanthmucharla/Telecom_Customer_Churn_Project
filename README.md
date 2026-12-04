# Telecom Customer Churn & Revenue Risk Analysis

## Problem Statement
High customer churn was causing significant revenue loss, requiring a structured root-cause analysis to identify why subscribers were leaving, pinpoint high-risk segments and plans, and quantify revenue exposure.

## Dataset Overview
- **Records Analyzed:** 7,043 customer records
- **Core Dimensions:** Customer demographics, contract terms, tenure, billing methods, promotional offers, service usage, and churn status

## Tools & Workflow
- **Excel:** Initial data inspection, handling missing/blank `TotalCharges` values, and creating tenure buckets for early-lifecycle tracking.
- **SQL (MySQL Workbench):** Imported cleaned data, wrote 10+ queries using aggregate functions, conditional grouping (`CASE WHEN`), and subqueries to calculate churn rates and revenue exposure.
- **Power BI:** Built an interactive report tracking churn metrics, tenure cohorts, billing/offer breakdowns, and high-risk customer segments with dynamic slicers.

## Key Findings
- **Contract & Onboarding Risk:** Churn is heavily concentrated in **Month-to-Month contracts (51.69%)** and **0–6 months tenure (77.17%)**.
- **Offers & Billing:** Elevated churn appeared in **Offer E (67.62%)** and among customers using **Mailed Check payments (41.40%)**.
- **Revenue Impact:** Quantified **$3.68M** in historical lifetime revenue across **1,869 churned users**, representing **~$139K/month** in recurring monthly revenue impact and **278 high-risk active customers** with **~$59.56K** in revenue exposure.
- **Dashboard Insights:** Built a Power BI view highlighting churn patterns across segments—including higher churn among senior citizens—paired with interactive filters for quick exploration.

