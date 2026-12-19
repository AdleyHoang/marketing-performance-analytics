# 04_regression_models.R
# Compare linear regression specifications for ROI.
# Models use the full dataset df, consistent with the reported model comparison.

# Model 1: baseline numerical predictors
model1 <- lm(ROI ~ Spend + Revenue, data = df)
summary(model1)

# Model 2: add marketing channel
model2 <- lm(ROI ~ Spend + Revenue + Marketing_Channel, data = df)
summary(model2)

# Model 3: add product
model3 <- lm(ROI ~ Spend + Revenue + Product, data = df)
summary(model3)

# Model 4: add CPC
model4 <- lm(ROI ~ Spend + Revenue + CPC, data = df)
summary(model4)

# Compare model fit statistics
model_comparison <- data.frame(
  model = c("Model 1", "Model 2", "Model 3", "Model 4"),
  specification = c(
    "ROI ~ Spend + Revenue",
    "ROI ~ Spend + Revenue + Marketing_Channel",
    "ROI ~ Spend + Revenue + Product",
    "ROI ~ Spend + Revenue + CPC"
  ),
  r_squared = sapply(list(model1, model2, model3, model4),
                    function(model) summary(model)$r.squared),
  adjusted_r_squared = sapply(list(model1, model2, model3, model4),
                              function(model) summary(model)$adj.r.squared),
  residual_standard_error = sapply(list(model1, model2, model3, model4),
                                    function(model) summary(model)$sigma)
)

print(model_comparison)

# Multicollinearity check for the two-predictor baseline model
vif_model1 <- car::vif(model1)
print(vif_model1)
