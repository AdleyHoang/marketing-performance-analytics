# 05_model_diagnostics.R
# Diagnostic review for the selected baseline model (model1).
# Requires 04_regression_models.R.

# 1. Build a diagnostic data frame
df_resid <- data.frame(
  Fitted = fitted(model1),
  Residuals = resid(model1),
  Standardized_Residuals = rstandard(model1),
  Leverage = hatvalues(model1),
  Cooks_Distance = cooks.distance(model1)
)

# 2. Residuals versus fitted values
p_residuals_fitted <- ggplot(df_resid, aes(x = Fitted, y = Residuals)) +
  geom_point(alpha = 0.6) +
  geom_hline(yintercept = 0, color = "red", linetype = "dashed") +
  labs(
    title = "Residuals vs Fitted Values",
    x = "Fitted Values",
    y = "Residuals"
  ) +
  theme_minimal()

# 3. Normal Q-Q plot
p_qq <- ggplot(df_resid, aes(sample = Standardized_Residuals)) +
  stat_qq(alpha = 0.6) +
  stat_qq_line(color = "red") +
  labs(title = "Normal Q-Q Plot of Standardized Residuals") +
  theme_minimal()

# 4. Residual distribution
p_residual_histogram <- ggplot(df_resid, aes(x = Residuals)) +
  geom_histogram(bins = 20, fill = "skyblue", color = "white") +
  labs(title = "Distribution of Model Residuals", x = "Residuals", y = "Count") +
  theme_minimal()

print(p_residuals_fitted)
print(p_qq)
print(p_residual_histogram)

ggsave("figures/08_residuals_vs_fitted.png", p_residuals_fitted,
       width = 8, height = 5)
ggsave("figures/09_qq_residuals.png", p_qq, width = 8, height = 5)
ggsave("figures/10_residual_distribution.png", p_residual_histogram,
       width = 8, height = 5)

# Additional influence diagnostics
summary(df_resid)
