# 03_exploratory_analysis.R
# Descriptive analysis of ROI across campaign variables, products, and channels.
# Requires 01_data_setup.R and 02_data_quality.R.

# 1. ROI distribution by marketing channel
p_roi_by_channel <- ggplot(df, aes(x = Marketing_Channel, y = ROI)) +
  geom_boxplot(fill = "skyblue", outlier.colour = "red") +
  labs(
    title = "ROI Distribution by Marketing Channel",
    x = "Marketing Channel",
    y = "Return on Investment (ROI)"
  ) +
  theme_minimal()

# 2. ROI distribution by product
p_roi_by_product <- ggplot(df, aes(x = Product, y = ROI)) +
  geom_boxplot(fill = "lightblue", outlier.colour = "red") +
  labs(
    title = "ROI Distribution by Product",
    x = "Product",
    y = "Return on Investment (ROI)"
  ) +
  theme_minimal()

# 3. Spend and ROI relationship
p_spend_roi <- ggplot(df, aes(x = Spend, y = ROI)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "loess", se = FALSE, color = "black") +
  labs(
    title = "Marketing Spend vs ROI",
    x = "Marketing Spend",
    y = "Return on Investment (ROI)"
  ) +
  theme_minimal()

# 4. Revenue and ROI relationship
p_revenue_roi <- ggplot(df, aes(x = Revenue, y = ROI)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "loess", se = FALSE, color = "darkblue") +
  labs(
    title = "Revenue vs ROI",
    x = "Revenue",
    y = "Return on Investment (ROI)"
  ) +
  theme_minimal()

# 5. CPC and ROI relationship, using the CPC-filtered data
p_cpc_roi <- ggplot(df_clean, aes(x = CPC, y = ROI)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "lm", se = TRUE, color = "orange") +
  facet_wrap(~ Marketing_Channel) +
  labs(
    title = "CPC and ROI Across Marketing Channels",
    x = "Cost Per Click (CPC)",
    y = "ROI"
  ) +
  theme_minimal()

# 6. CTR and ROI relationship across products
p_ctr_roi <- ggplot(df, aes(x = CTR, y = ROI)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "loess", se = FALSE, color = "darkgreen") +
  facet_wrap(~ Product) +
  labs(
    title = "ROI vs CTR Across Products",
    x = "Click-Through Rate (CTR)",
    y = "ROI"
  ) +
  theme_minimal()

# 7. Product-channel comparison
p_roi_product_channel <- ggplot(
  df, aes(x = Product, y = ROI, fill = Product)
) +
  geom_boxplot(alpha = 0.7) +
  facet_wrap(~ Marketing_Channel) +
  labs(
    title = "ROI by Product Within Each Marketing Channel",
    x = "Product",
    y = "ROI"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

# Display plots
print(p_roi_by_channel)
print(p_roi_by_product)
print(p_spend_roi)
print(p_revenue_roi)
print(p_cpc_roi)
print(p_ctr_roi)
print(p_roi_product_channel)

# Correlation analysis: pairwise complete observations are used.
correlation_results <- data.frame(
  relationship = c("Spend and ROI", "Revenue and ROI", "CPC and ROI",
                   "CTR and ROI", "Clicks and ROI", "Impressions and ROI"),
  correlation = c(
    cor(df$Spend, df$ROI, use = "complete.obs"),
    cor(df$Revenue, df$ROI, use = "complete.obs"),
    cor(df$CPC, df$ROI, use = "complete.obs"),
    cor(df$CTR, df$ROI, use = "complete.obs"),
    cor(df$Clicks, df$ROI, use = "complete.obs"),
    cor(df$Impressions, df$ROI, use = "complete.obs")
  )
)

print(correlation_results)

# Save selected figures to the repository's figures/ directory.
ggsave("figures/01_roi_by_channel.png", p_roi_by_channel, width = 8, height = 5)
ggsave("figures/02_roi_by_product.png", p_roi_by_product, width = 8, height = 5)
ggsave("figures/03_spend_vs_roi.png", p_spend_roi, width = 8, height = 5)
ggsave("figures/04_revenue_vs_roi.png", p_revenue_roi, width = 8, height = 5)
ggsave("figures/05_cpc_vs_roi_by_channel.png", p_cpc_roi, width = 10, height = 6)
ggsave("figures/06_ctr_vs_roi_by_product.png", p_ctr_roi, width = 10, height = 6)
ggsave("figures/07_roi_by_product_channel.png", p_roi_product_channel,
       width = 10, height = 6)
