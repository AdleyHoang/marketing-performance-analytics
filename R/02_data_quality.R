# 02_data_quality.R
# Inspect data completeness, duplicates, distributions, and outliers.
# Requires objects created in 01_data_setup.R.

# 1. Structure and descriptive overview
str(df)
summary(df)
colSums(is.na(df))

# 2. Duplicate checks
full_row_duplicates <- sum(duplicated(df))
campaign_key_duplicates <- sum(
  duplicated(df[, c("Date", "Product", "Marketing_Channel")])
)

cat("Full-row duplicate records:", full_row_duplicates, "\n")
cat("Duplicate Date/Product/Marketing_Channel combinations:",
    campaign_key_duplicates, "\n")

# 3. IQR-based outlier summaries for selected metrics
iqr_outlier_summary <- function(x, variable_name) {
  q1 <- quantile(x, 0.25, na.rm = TRUE)
  q3 <- quantile(x, 0.75, na.rm = TRUE)
  iqr_value <- q3 - q1
  lower_bound <- q1 - 1.5 * iqr_value
  upper_bound <- q3 + 1.5 * iqr_value
  outlier_rows <- which(x < lower_bound | x > upper_bound)

  data.frame(
    variable = variable_name,
    q1 = as.numeric(q1),
    q3 = as.numeric(q3),
    iqr = as.numeric(iqr_value),
    lower_bound = as.numeric(lower_bound),
    upper_bound = as.numeric(upper_bound),
    outlier_rows = length(outlier_rows)
  )
}

outlier_summary <- rbind(
  iqr_outlier_summary(df$CPC, "CPC"),
  iqr_outlier_summary(df$CTR, "CTR"),
  iqr_outlier_summary(df$ROI, "ROI")
)

print(outlier_summary)

# 4. Visual review of distributions
p_roi_boxplot <- ggplot(df, aes(y = ROI)) +
  geom_boxplot(fill = "salmon") +
  labs(
    title = "ROI Distribution and Potential Outliers",
    y = "Return on Investment (ROI)",
    x = NULL
  ) +
  coord_flip() +
  theme_minimal()

p_cpc_boxplot <- ggplot(df, aes(y = CPC)) +
  geom_boxplot(fill = "skyblue") +
  labs(
    title = "CPC Distribution and Potential Outliers",
    y = "Cost Per Click (CPC)",
    x = NULL
  ) +
  coord_flip() +
  theme_minimal()

p_cpc_histogram <- ggplot(df, aes(x = CPC)) +
  geom_histogram(bins = 30, fill = "skyblue", color = "white") +
  labs(title = "Distribution of Cost Per Click", x = "CPC", y = "Count") +
  theme_minimal()

print(p_roi_boxplot)
print(p_cpc_boxplot)
print(p_cpc_histogram)

# 5. Analysis dataset used for selected CPC visualisations.
# This follows the submitted analysis rule: retain observations with CPC <= 30.
# The main ROI regression models in 04_regression_models.R use df, not df_clean.
df_clean <- df[!is.na(df$CPC) & df$CPC <= 30, ]

cat("Rows in original dataset:", nrow(df), "\n")
cat("Rows retained after CPC <= 30 filter:", nrow(df_clean), "\n")
cat("Rows excluded by CPC filter:", nrow(df) - nrow(df_clean), "\n")
