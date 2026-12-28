
# ============================================================
# Project 02: Clinical Trial Survival Analysis
# Program: 02_survival_analysis.R
# Purpose: Overall Survival Analysis
# Dataset: Colon Cancer Clinical Trial
# ============================================================

# 1. Load package and check directories

library(survival)

if (!dir.exists("output")) {
  dir.create("output")
}

if (!file.exists("data/colon_analysis.rds")) {
  stop("Please run 01_data_preparation.R first.")
}


# 2. Load and verify analysis dataset

analysis_data <- readRDS("data/colon_analysis.rds")

stopifnot(
  nrow(analysis_data) == 619,
  length(unique(analysis_data$id)) == 619,
  !anyNA(analysis_data),
  all(analysis_data$time > 0),
  all(analysis_data$status %in% c(0, 1))
)

cat("Analysis dataset loaded successfully.\n")
cat("Total subjects:", nrow(analysis_data), "\n")


# 3. Kaplan-Meier Survival Analysis

km_fit <- survfit(
  Surv(time, status) ~ rx,
  data = analysis_data,
  conf.type = "log-log"
)

print(km_fit)

# Export KM summary
km_table <- as.data.frame(summary(km_fit)$table)

km_table$Treatment <- rownames(km_table)
rownames(km_table) <- NULL

write.csv(
  km_table,
  "output/km_summary.csv",
  row.names = FALSE
)

# Plot survival curves
pdf(
  "output/KM_overall_survival.pdf",
  width = 8,
  height = 6
)

plot(
  km_fit,
  col = c("#247F8A", "#C27A48"),
  lty = 1,
  lwd = 2,
  xlab = "Time (days)",
  ylab = "Overall Survival Probability",
  main = "Kaplan-Meier Overall Survival Curves",
  conf.int = FALSE,
  mark.time = TRUE
)

legend(
  "topright",
  legend = c("Observation", "Levamisole + 5-FU"),
  col = c("#247F8A", "#C27A48"),
  lty = 1,
  lwd = 2
)

dev.off()


# 4. Log-rank Test

logrank_test <- survdiff(
  Surv(time, status) ~ rx,
  data = analysis_data
)

logrank_p <- pchisq(
  logrank_test$chisq,
  df = 1,
  lower.tail = FALSE
)

logrank_result <- data.frame(
  Chi_square = logrank_test$chisq,
  DF = 1,
  P_value = logrank_p
)

print(logrank_result)

write.csv(
  logrank_result,
  "output/logrank_test.csv",
  row.names = FALSE
)


# 5. Cox Proportional Hazards Regression

# 5.1 Unadjusted Cox model

cox_unadjusted <- coxph(
  Surv(time, status) ~ rx,
  data = analysis_data
)

cat("\nUnadjusted Cox Regression:\n")
print(summary(cox_unadjusted))


# 5.2 Adjusted Cox model

cox_adjusted <- coxph(
  Surv(time, status) ~ rx + age + sex,
  data = analysis_data
)

cat("\nAdjusted Cox Regression:\n")
print(summary(cox_adjusted))


# 5.3 Export Cox regression results

# Adjusted model
adjusted_summary <- summary(cox_adjusted)

adjusted_results <- data.frame(
  Variable = rownames(adjusted_summary$coefficients),
  HR = adjusted_summary$conf.int[, "exp(coef)"],
  Lower_95CI = adjusted_summary$conf.int[, "lower .95"],
  Upper_95CI = adjusted_summary$conf.int[, "upper .95"],
  P_value = adjusted_summary$coefficients[, "Pr(>|z|)"]
)

write.csv(
  adjusted_results,
  "output/cox_adjusted.csv",
  row.names = FALSE
)

# Unadjusted model
unadjusted_summary <- summary(cox_unadjusted)

unadjusted_results <- data.frame(
  Variable = rownames(unadjusted_summary$coefficients),
  HR = unadjusted_summary$conf.int[, "exp(coef)"],
  Lower_95CI = unadjusted_summary$conf.int[, "lower .95"],
  Upper_95CI = unadjusted_summary$conf.int[, "upper .95"],
  P_value = unadjusted_summary$coefficients[, "Pr(>|z|)"]
)

write.csv(
  unadjusted_results,
  "output/cox_unadjusted.csv",
  row.names = FALSE
)


# 6. Proportional Hazards Assumption Test

ph_test <- cox.zph(cox_adjusted)

cat("\nProportional Hazards Test:\n")
print(ph_test)

# Export PH test results
ph_results <- as.data.frame(ph_test$table)

ph_results$Variable <- rownames(ph_results)
rownames(ph_results) <- NULL

write.csv(
  ph_results,
  "output/ph_assumption_test.csv",
  row.names = FALSE
)

# Plot PH diagnostics
pdf(
  "output/cox_ph_diagnostics.pdf",
  width = 8,
  height = 6
)

plot(ph_test)

dev.off()


# 7. Final Summary

cat("\n")
cat("============================================\n")
cat("Clinical Trial Survival Analysis Completed\n")
cat("============================================\n")

cat("Total subjects:", nrow(analysis_data), "\n")

cat(
  "Log-rank P-value:",
  format.pval(logrank_p, digits = 4),
  "\n"
)

cat("\nAll analysis results saved in output/ directory.\n")
