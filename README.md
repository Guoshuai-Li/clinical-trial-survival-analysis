# Clinical Trial Survival Analysis

## 1. Project Overview

This project demonstrates a clinical trial survival analysis workflow using R and publicly available clinical trial data.

The analysis compares overall survival (OS) between the Observation group and the Levamisole plus 5-Fluorouracil (5-FU) group using the colon cancer clinical trial dataset from the R `survival` package.

## 2. Study Objectives

- Estimate overall survival using the Kaplan-Meier method.
- Compare survival distributions using the Log-rank test.
- Estimate hazard ratios using Cox proportional hazards regression.
- Assess the proportional hazards assumption.

## 3. Statistical Methods

- Kaplan-Meier estimation
- Log-rank test
- Unadjusted Cox proportional hazards regression
- Adjusted Cox proportional hazards regression
- Schoenfeld residual-based proportional hazards assessment

## 4. Study Population

A total of 619 subjects were included.

| Treatment Group | Subjects |
|---|---:|
| Observation | 315 |
| Levamisole + 5-FU | 304 |
| Total | 619 |

## 5. Key Findings

The Log-rank test indicated a statistically significant difference in overall survival between the selected treatment groups (P = 0.0016).

The adjusted Cox model estimated a hazard ratio of 0.687 for Levamisole plus 5-FU versus Observation (95% CI: 0.544–0.867, P = 0.0016).

The global Schoenfeld residual-based test did not identify statistically significant evidence of a proportional hazards assumption violation (P = 0.259).

## 6. Repository Structure

```text
clinical-trial-survival-analysis/
├── data/
├── programs/
│   ├── 01_data_preparation.R
│   └── 02_survival_analysis.R
├── output/
│   ├── km_summary.csv
│   ├── logrank_test.csv
│   ├── cox_unadjusted.csv
│   ├── cox_adjusted.csv
│   ├── ph_assumption_test.csv
│   ├── KM_overall_survival.pdf
│   └── cox_ph_diagnostics.pdf
├── report/
│   └── figures/
├── README.md
└── clinical-trial-survival-analysis.Rproj
```

## 7. Reproducibility

**Software:** R 4.4.1

**Main package:** survival 3.6-4

Run the scripts in the following order:

1. `programs/01_data_preparation.R`
2. `programs/02_survival_analysis.R`

The first script retrieves and prepares the dataset. The second script performs the survival analyses and exports the results.

## 8. Data Source

The dataset is available through the R `survival` package.

```r
library(survival)
colon <- survival::colon
```

The analysis is a secondary analysis of selected treatment groups from the original clinical trial dataset.

## 9. Disclaimer

This is an independent educational project based on publicly available clinical trial data. It does not represent work performed for a CRO, pharmaceutical sponsor, or clinical trial sponsor.