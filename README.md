# PesaPap / Global Findex Capstone Project

**Student Name:** Hose Ohenga
**Track:** Track A – Fintech and Mobile Money
**Dataset:** World Bank Global Findex Database

## 1. Project Brief (Phase 1: Ask)

**Stakeholder:** The Head of Growth at a digital micro-finance start-up in East Africa.
**Business Question:** How can we increase mobile money adoption and digital transaction frequency among our target demographic?
**Decision:** The stakeholder needs to decide which customer segments (by gender, age, and income level) to target for their next marketing campaign and product feature rollout.
**Success Criteria:** We will consider the analysis successful if it identifies at least two distinct high-potential customer segments and provides statistically backed reasons for their low or high adoption rates.

**Analytical Questions:**
1. What is the overall mobile money adoption rate across different regions?
2. How does mobile money adoption differ between men and women?
3. Which age group has the highest frequency of digital transactions?
4. Is there a correlation between income level (or education) and mobile money adoption?
5. Which countries have seen the highest year-over-year growth in digital payments?

## 2. Ethics and Privacy Statement (Phase 2: Prepare)

**Personal/Sensitive Fields:** The dataset contains demographic information such as age, gender, education level, and income quintile. 
**Data Protection:** While the data is already anonymized by the World Bank, I will ensure no individual can be identified in this analysis. I will not attempt to re-identify any respondents. All analysis will be done on aggregated data (e.g., calculating the average across a country or region) rather than looking at specific individuals. This complies with the Kenya Data Protection Act 2019 and general ethical data practices.

## 📊 Final Deliverables
*   **Looker Studio Dashboard:** [https://datastudio.google.com/reporting/08d716eb-cb31-4777-a51b-ba11dfae276c]
*   **Presentation Slides:** [slides.pdf](./slides.pdf)
*   **Executive Summary:** [reports/executive_summary.md](./reports/executive_summary.md)
*   **Stakeholder Data (Excel/CSV):** [reports/stakeholder_summary.csv](./reports/stakeholder_summary.csv)
*   **Jupyter Notebooks:** 
    *   [01_cleaning.ipynb](./notebooks/01_cleaning.ipynb)
    *   [02_eda.ipynb](./notebooks/02_eda.ipynb)
    *   [03_analysis.ipynb](./notebooks/03_analysis.ipynb)
    *   ## 5. Headline Recommendation
Based on the data, there is a statistically significant gender gap in mobile money adoption. I recommend the stakeholder launch targeted onboarding campaigns specifically for women in developing economies, and introduce gamified micro-savings features to capture the high-adoption youth demographic (ages 15-24).
