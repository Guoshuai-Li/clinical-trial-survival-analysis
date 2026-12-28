# Statistical Analysis Report

## Clinical Trial Survival Analysis: Overall Survival Comparison Using Kaplan-Meier and Cox Regression

**Project:** Project 02 – Clinical Trial Survival Analysis  
**Statistical Software:** R 4.4.1  
**Primary Package:** survival 3.6-4  
**Dataset:** colon (survival package)

---

## 1. Abstract

### Background

Survival analysis is widely used in clinical trials to evaluate time-to-event outcomes. This project demonstrates the application of classical survival analysis methods using a publicly available colon cancer clinical trial dataset.

### Objective

To compare overall survival (OS) between the Observation group and the Levamisole plus 5-Fluorouracil (5-FU) group.

### Methods

A secondary analysis was conducted using the colon dataset from the R survival package. A total of 619 subjects from two selected treatment groups were included.

Kaplan-Meier estimation was used to estimate overall survival distributions. The log-rank test was performed to compare survival curves. Unadjusted and adjusted Cox proportional hazards models were fitted, with age and sex included as adjustment covariates. The proportional hazards assumption was assessed using Schoenfeld residual-based tests.

### Results

The log-rank test indicated a statistically significant difference in overall survival between the two treatment groups (P = 0.0016).

In the adjusted Cox model, the hazard ratio for the Levamisole plus 5-FU group compared with the Observation group was 0.687 (95% CI: 0.544–0.867, P = 0.0016).

The global proportional hazards test was not statistically significant (P = 0.259).

### Conclusion

The analyses demonstrated a statistically significant association between treatment group and overall survival in the selected comparison. The estimated association remained consistent after adjustment for age and sex.

---

## 2. Background and Study Objectives

Time-to-event analysis is an important component of clinical trial statistics, particularly in oncology studies where overall survival is a clinically relevant endpoint.

Unlike conventional binary outcome analysis, survival analysis incorporates both event occurrence and event timing while accounting for censored observations.

The objectives of this project were:

1. To estimate overall survival using the Kaplan-Meier method.
2. To compare survival distributions between treatment groups using the log-rank test.
3. To estimate hazard ratios using Cox proportional hazards regression.
4. To assess the proportional hazards assumption.

---

## 3. Data Source and Study Population

### 3.1 Data Source

The analysis used the colon dataset included in the R survival package.

The dataset contains clinical trial information from patients with Stage B/C colon cancer.

The original dataset includes three treatment groups:

- Observation (Obs)
- Levamisole (Lev)
- Levamisole plus 5-FU (Lev+5FU)

### 3.2 Study Population

This secondary analysis selected two treatment groups:

- Observation
- Levamisole plus 5-FU

The Levamisole-only group was excluded from the selected comparison.

The original dataset contains two endpoint records per patient, corresponding to recurrence and death. Only records associated with death (etype = 2) were retained for the overall survival analysis.

A total of 619 unique subjects were included.

| Treatment Group | Number of Subjects |
|---|---:|
| Observation | 315 |
| Levamisole + 5-FU | 304 |
| Total | 619 |

### 3.3 Endpoint Definition

Overall survival (OS) was defined using the recorded time-to-death or censoring information.

- Time variable: `time` (days)
- Event indicator: `status`
  - 1 = Death
  - 0 = Censored

---

## 4. Statistical Methods

All analyses were conducted using R version 4.4.1 and the survival package.

A two-sided significance level of 0.05 was used.

### 4.1 Kaplan-Meier Estimation

The Kaplan-Meier method was used to estimate the overall survival function for each treatment group.

Median overall survival and corresponding 95% confidence intervals were reported where estimable.

### 4.2 Log-rank Test

The log-rank test was used to compare the overall survival distributions between the two treatment groups.

### 4.3 Cox Proportional Hazards Regression

Two Cox regression models were fitted.

**Unadjusted model:**

Treatment group was included as the only explanatory variable.

**Adjusted model:**

Treatment group, age and sex were included as explanatory variables.

Hazard ratios (HRs), 95% confidence intervals and p-values were reported.

Observation was used as the reference treatment group.

### 4.4 Proportional Hazards Assumption

The proportional hazards assumption was evaluated using Schoenfeld residual-based tests implemented through the `cox.zph()` function.

Both individual covariate tests and the global test were examined.

---

## 5. Results

### 5.1 Kaplan-Meier Analysis

A total of 619 subjects were included, with 315 in the Observation group and 304 in the Levamisole plus 5-FU group.

| Treatment Group | N | Deaths | Median OS (days) | 95% CI |
|---|---:|---:|---:|---|
| Observation | 315 | 168 | 2083 | 1548–2552 |
| Levamisole + 5-FU | 304 | 123 | NR | 2725–NR |

NR: Not Reached.

The median overall survival was 2083 days in the Observation group.

The median overall survival in the Levamisole plus 5-FU group was not reached during the observed follow-up period.

**Figure 1. Kaplan-Meier Overall Survival Curves**

![Kaplan-Meier Overall Survival Curves](figures/KM_overall_survival.png)

### 5.2 Log-rank Test

The log-rank test demonstrated a statistically significant difference in overall survival between the two treatment groups.

| Statistic | Result |
|---|---:|
| Chi-square | 9.966 |
| Degrees of freedom | 1 |
| P-value | 0.001595 |

### 5.3 Unadjusted Cox Regression

The unadjusted Cox model indicated a lower estimated hazard of death in the Levamisole plus 5-FU group compared with the Observation group.

| Comparison | HR | 95% CI | P-value |
|---|---:|---|---:|
| Levamisole + 5-FU vs Observation | 0.689 | 0.546–0.869 | 0.001699 |

### 5.4 Adjusted Cox Regression

After adjustment for age and sex, the estimated treatment association remained similar.

| Variable | HR | 95% CI | P-value |
|---|---:|---|---:|
| Levamisole + 5-FU vs Observation | 0.687 | 0.544–0.867 | 0.001576 |
| Age (per year) | 0.999 | 0.989–1.009 | 0.837680 |
| Male vs Female | 0.879 | 0.698–1.106 | 0.271539 |

The adjusted treatment HR was similar to the unadjusted estimate, suggesting that adjustment for age and sex had little impact on the estimated treatment association in this analysis.

### 5.5 Proportional Hazards Assumption

The proportional hazards assumption was assessed using Schoenfeld residual-based tests.

| Variable | Chi-square | P-value |
|---|---:|---:|
| Treatment | 1.129 | 0.288 |
| Age | 0.129 | 0.720 |
| Sex | 2.873 | 0.090 |
| Global | 4.018 | 0.259 |

The global test was not statistically significant (P = 0.259).

No statistically significant evidence of violation of the proportional hazards assumption was identified.

The diagnostic plots are available in `output/cox_ph_diagnostics.pdf`.

---

## 6. Discussion

The Kaplan-Meier analysis and log-rank test indicated a statistically significant difference in overall survival between the Observation and Levamisole plus 5-FU groups.

The Cox regression results further quantified this association. The adjusted HR was 0.687, with a 95% confidence interval of 0.544–0.867.

The estimated treatment association remained similar after adjustment for age and sex.

The Schoenfeld residual-based global test did not provide evidence of a violation of the proportional hazards assumption.

Together, these findings demonstrate the complementary roles of non-parametric survival estimation, hypothesis testing and regression modelling in clinical trial survival analysis.

---

## 7. Limitations

Several limitations should be considered.

1. **Secondary analysis:** This project represents a secondary analysis of an existing clinical trial dataset rather than a prospectively designed study.

2. **Selected treatment comparison:** Only the Observation and Levamisole plus 5-FU groups were included. The Levamisole-only group was excluded.

3. **Limited covariate adjustment:** The adjusted Cox model included age and sex only. Other potential prognostic factors were not incorporated.

4. **Model assumptions:** A non-significant proportional hazards test does not prove that the assumption is strictly satisfied.

5. **Censoring:** The validity of conventional survival analysis depends on an appropriate non-informative censoring assumption.

6. **Generalizability:** The findings should be interpreted within the scope of this selected secondary comparison and should not be generalized without considering the original study design and population.

---

## 8. Conclusion

This project demonstrated a standard clinical trial survival analysis workflow using R.

The analysis incorporated Kaplan-Meier estimation, log-rank testing, unadjusted and adjusted Cox proportional hazards regression, and proportional hazards assumption assessment.

A statistically significant association between treatment group and overall survival was observed in the selected comparison.

The project illustrates the application of classical biostatistical methods to clinical trial time-to-event data, including data preparation, statistical modelling, diagnostic assessment and result interpretation.

---

## 9. Reproducibility and Software Environment

**Statistical software:** R 4.4.1

**Main package:** survival 3.6-4

**Analysis programs:**

- `programs/01_data_preparation.R`
- `programs/02_survival_analysis.R`

**Input data:**

- `data/colon_raw.rds`
- `data/colon_analysis.rds`

**Analysis outputs:**

- `output/km_summary.csv`
- `output/logrank_test.csv`
- `output/cox_unadjusted.csv`
- `output/cox_adjusted.csv`
- `output/ph_assumption_test.csv`
- `output/KM_overall_survival.pdf`
- `output/cox_ph_diagnostics.pdf`

All analysis outputs were generated using R scripts to support reproducibility.