
# ============================================
# Project 02: Clinical Trial Survival Analysis
# Program: 01_data_preparation.R
# Purpose: Prepare overall survival analysis data
# ============================================

# 1. Load package
library(survival)

# 2. Load original dataset
colon <- survival::colon

# 3. Save raw dataset
saveRDS(colon, "data/colon_raw.rds")

# 4. Select treatment groups and overall survival endpoint
colon_os <- subset(
  colon,
  rx %in% c("Obs", "Lev+5FU") & etype == 2
)

# 5. Select analysis variables
analysis_data <- colon_os[, c(
  "id",
  "rx",
  "sex",
  "age",
  "time",
  "status"
)]

# 6. Format variables
analysis_data$rx <- factor(
  analysis_data$rx,
  levels = c("Obs", "Lev+5FU")
)

analysis_data$sex <- factor(
  analysis_data$sex,
  levels = c(0, 1),
  labels = c("Female", "Male")
)

# 7. Data quality checks

# Dataset dimensions
print(dim(analysis_data))

# Number of subjects by treatment
print(table(analysis_data$rx))

# Event status by treatment
print(table(analysis_data$rx, analysis_data$status))

# Missing values
print(colSums(is.na(analysis_data)))

# 8. Save analysis dataset
saveRDS(
  analysis_data,
  "data/colon_analysis.rds"
)

# 9. Final verification
stopifnot(
  nrow(analysis_data) == 619,
  length(unique(analysis_data$id)) == 619,
  all(analysis_data$time > 0),
  all(analysis_data$status %in% c(0, 1)),
  sum(is.na(analysis_data)) == 0
)

# 10. Completion message
cat("\nData preparation completed successfully.\n")
cat("Total subjects:", nrow(analysis_data), "\n")
cat("Analysis dataset saved in data/colon_analysis.rds\n")
