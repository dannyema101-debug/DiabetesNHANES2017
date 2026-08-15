# Diabetes Risk Factor Analysis (NHANES 2017–2018)
**Author:** Daniel Martinez  
**Methods:** Multivariable Logistic Regression, Data Wrangling, Descriptive Epidemiology  
**Tools:** R (`tidyverse`, `haven`, `gtsummary`)

---

## 1. Objective
To examine the independent associations between Body Mass Index (BMI), Age, and Sex with doctor-diagnosed diabetes mellitus in a representative US adult population sample.

---

## 2. Methods
* **Data Source:** CDC National Health and Nutrition Examination Survey (NHANES 2017–2018 cycle).
* **Data Linkage:** Merged Questionnaire (`DIQ_J`), Demographics (`DEMO_J`), and Examination (`BMX_J`) data via unique respondent ID (`SEQN`).
* **Study Sample:** Filtered for respondents with explicit diabetes status (`DIQ010` in 1, 2) and complete physical measurements ($N = 7,828$).
* **Statistical Analysis:** 
  * Baseline characteristics were evaluated using chi-square tests for categorical variables and t-tests for continuous metrics.
  * Binomial logistic regression was performed using `glm(Diabetes ~ BMI + Age + Gender, family = binomial)`.
  * Odds ratios were exponentiated ($e^\beta$) and reported with 95% confidence intervals.

---

## 3. Key Findings

| Variable | Baseline / Mean | Adjusted Odds Ratio (aOR) | 95% CI | p-value |
| :--- | :--- | :--- | :--- | :--- |
| **Gender (Male vs. Female)** | 48.7% Male | **1.49** | 1.28 – 1.73 | < 0.001 |
| **BMI ($kg/m^2$)** | Mean: 29.3 | **1.08** | 1.07 – 1.09 | < 0.001 |
| **Age (Years)** | Mean: 34.3 | **1.06** | 1.05 – 1.07 | < 0.001 |

* **Sex Differences:** Holding BMI and Age constant, men had **49% higher odds** of having diagnosed diabetes compared to women ($\text{aOR} = 1.49, p < 0.001$).
* **Body Mass Index:** Each 1-unit increase in BMI was associated with an **8% increase in diabetes odds** ($\text{aOR} = 1.08, p < 0.001$).
* **Age:** Each 1-year increase in age was associated with a **6% increase in diabetes odds** ($\text{aOR} = 1.06, p < 0.001$).

---

## 4. Strengths & Future Directions
* **Strengths:** Clean data harmonization across multiple SAS transport files (`.XPT`), standardized biostatistical workflow, adjusted confounding between demographic and physiological risk factors.
* **Next Steps:** Incorporate NHANES survey sampling weights (`svyglm`) to account for complex multi-stage design and clustering.

