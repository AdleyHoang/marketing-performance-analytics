# 01_data_setup.R
# Marketing Performance & ROI Analytics
# Run from the repository root after loading the source dataset into R.

# Required input:
# Marketing_Analytics_Dataset_by_Slidescope
#
# Required packages:
# ggplot2 - visualisation
# car     - variance inflation factor (VIF)

required_packages <- c("ggplot2", "car")
missing_packages <- required_packages[
  !vapply(required_packages, requireNamespace, logical(1), quietly = TRUE)
]

if (length(missing_packages) > 0) {
  stop(
    "Install the following packages before running the project: ",
    paste(missing_packages, collapse = ", ")
  )
}

library(ggplot2)
library(car)

if (!exists("Marketing_Analytics_Dataset_by_Slidescope")) {
  stop(
    "The dataset object 'Marketing_Analytics_Dataset_by_Slidescope' ",
    "was not found. Import the source dataset before running this script."
  )
}

df <- Marketing_Analytics_Dataset_by_Slidescope

required_columns <- c(
  "Date", "Product", "Marketing_Channel", "Spend", "Revenue",
  "ROI", "CPC", "CTR", "Impressions", "Clicks", "Conversions"
)

missing_columns <- setdiff(required_columns, names(df))

if (length(missing_columns) > 0) {
  stop(
    "The dataset is missing required columns: ",
    paste(missing_columns, collapse = ", ")
  )
}

# Treat product and channel as categorical variables in subsequent models.
df$Product <- as.factor(df$Product)
df$Marketing_Channel <- as.factor(df$Marketing_Channel)

# Create an output directory for figures when scripts are run from the repo root.
if (!dir.exists("figures")) {
  dir.create("figures", recursive = TRUE)
}

cat("Dataset loaded:", nrow(df), "rows and", ncol(df), "columns.\n")
