df <- Marketing_Analytics_Dataset_by_Slidescope

summary(df$ROI)

boxplot(df$ROI)
sd(df$ROI)
install.packages("ggplot2")
library(ggplot2)

ggplot(df, aes(x=ROI, y=Conversions)) + geom_jitter() + geom_smoot

cor(df$ROI, df$Spend)

#Preprocessing

str(df)

colSums(is.na(df))

unique(df)

duplicated(df)

df[duplicated(df), ]     
sum(duplicated(df))     

duplicated(df[, c("Date", "Product", "Marketing_Channel")])

lapply(df[, sapply(df, is.numeric)], function(x) boxplot.stats(x)$out)


#Outliers

Q1 <- quantile(df$CPC, 0.25, na.rm = TRUE)
Q3 <- quantile(df$CPC, 0.75, na.rm = TRUE)
IQR <- Q3 - Q1
lower <- Q1 - 1.5 * IQR
upper <- Q3 + 1.5 * IQR
sum(df$CPC < lower | df$CPC > upper, na.rm = TRUE)
summary(df$CPC)  
IQR
lower
upper  


ggplot(df, aes(y = ROI)) +
  geom_boxplot(fill = "salmon") +
  labs(
    title = "Boxplot of ROI",
    y = "Return on Investment (ROI)",
    x = NULL
  ) +
  coord_flip() +
  theme(
    plot.title = element_text(hjust = 0.5, face = "bold"))


Q1a <- quantile(df$CTR, 0.25, na.rm = TRUE)
Q3a <- quantile(df$CTR, 0.75, na.rm = TRUE)
IQRa <- Q3a - Q1a
lower1 <- Q1a - 1.5 * IQRa
upper1 <- Q3a + 1.5 * IQRa
sum(df$CTR < lower1 | df$CTR > upper1, na.rm = TRUE)
summary(df$CTR)
IQRa
lower1
upper1

Q1b <- quantile(df$ROI, 0.25, na.rm = TRUE)
Q3b <- quantile(df$ROI, 0.75, na.rm = TRUE)
IQRb <- Q3b - Q1b
lower2 <- Q1b - 1.5 * IQRb
upper2 <- Q3b + 1.5 * IQRb
sum(df$ROI < lower2 | df$ROI > upper2, na.rm = TRUE) 
summary(df$ROI)  
IQRb
lower2
upper2

ggplot(df, aes(y = CPC)) +
  geom_boxplot(fill = "skyblue") +
  labs(
    title = "Boxplot of CPC",
    y = "Cost Per Click",
    x = NULL
  ) +
  coord_flip() +
  theme(
    plot.title = element_text(hjust = 0.5, face = "bold")
  )
        


hist(df$CPC, breaks = 30, main = "Histogram of CPC", xlab = "CPC")

df_clean <- df[df$CPC <= 30, ]




cpc_outliers <- boxplot.stats(df$CPC)$out
cpc_rows <- which(df$CPC %in% cpc_outliers)
print(paste("CPC - Total Outliers:", length(cpc_outliers)))
print(paste("CPC - Rows Affected:", length(cpc_rows)))

ctr_outliers <- boxplot.stats(df$CTR)$out
ctr_rows <- which(df$CTR %in% ctr_outliers)
print(paste("CTR - Total Outliers:", length(ctr_outliers)))
print(paste("CTR - Rows Affected:", length(ctr_rows)))


roi_outliers <- boxplot.stats(df$ROI)$out
roi_rows <- which(df$ROI %in% roi_outliers)
print(paste("ROI - Total Outliers:", length(roi_outliers)))
print(paste("ROI - Rows Affected:", length(roi_rows)))

all_rows <- unique(c(cpc_rows, ctr_rows, roi_rows))
print(paste("Total Unique Rows Affected by Any Outlier:", length(all_rows)))

#Visualization

ggplot(df, aes(x = Marketing_Channel, y = ROI)) +
  geom_boxplot(fill = "skyblue", outlier.colour = "red") +
  labs(title = "ROI by Marketing Channel",
       x = "Marketing Channel", y = "Return on Investment (ROI)") +
  theme_minimal()

ggplot(df, aes(x = Revenue, y = ROI)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "loess", se = FALSE, color = "black") +
  labs(title = "Spend vs ROI",
       x = "Marketing Spend", y = "Return on Investment (ROI)") +
  theme_minimal() 

cov(df$ROI, df$)
cor(df$ROI, df$Spend)

ggplot(df, aes(x = CPC, y = ROI)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "lm", se = TRUE, color = "black") +
  labs(title = "CPC vs ROI",
       x = "Cost Per Click", y = "Return on Investment (ROI)") +
  theme_minimal()

cor(df$ROI, df$CPC)

ggplot(df, aes(x = Spend, y = ROI)) +
  geom_point(alpha = 0.6) +
  geom_smooth(position = "jitter", method = "loess", se = FALSE, color = "black") 
  
 

ggplot(df, aes(x = Product, y = ROI)) +
  geom_boxplot(fill = "lightblue", outlier.colour = "red") +
  labs(title = "ROI by Product",
       x = "Product", y = "Return on Investment (ROI)") +
  theme_minimal()


ggplot(df_clean, aes(x = CPC, y = ROI)) +
  geom_point(alpha = 0.6) +
  geom_smooth(position = "jitter", method = "loess", se = TRUE, color = "black") +
  theme_minimal() + facet_wrap(~Marketing_Channel) +
labs(title = "CPI and ROI Across Channels",
     x = "Cost Per Click", y = "ROI")

ggplot(df, aes(x = CTR, y = ROI)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "loess", se = FALSE, color = "darkgreen") +
  facet_wrap(~ Product) +
  labs(title = "ROI vs CTR Across Products",
       x = "Click-Through Rate (CTR)", y = "ROI")

#Predictive Model

model_ctr <- lm(ROI ~ CTR, data = df)
summary(model_ctr)

model_SPEND <- lm(ROI ~ Spend, data = df)
summary(model_SPEND)

ggplot(df, aes(y=CTR)) + geom_boxplot()



model_impression <- lm(ROgeom_boxplot()model_impression <- lm(ROI ~ Impressions, data = df)
summary(model_impression)

model_revenue <- lm(ROI ~ Revenue, data = df)
summary(model_revenue)

install.packages("car")
library(car)

library(car)
model_risky <- lm(ROI ~ Revenue + Spend + Marketing_Channel + Product, data = df)
vif(model_risky)

ggplot(df, aes(x= Conversions, y= ROI)) + geom_jitter()

ggplot(df, aes(x = CTR, y = ROI)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "lm", se = FALSE) +
  facet_wrap(~ Marketing_Channel) +
  theme_minimal()
ggplot(df, aes(x = Conversions, y = ROI, color = Product)) +
  geom_jitter(width = 0.3, height = 0.3) +
  geom_smooth(method = "lm", se = FALSE) +
  theme_minimal()

ggplot(df, aes(x = Spend, y = ROI)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "lm", se = TRUE, color = "darkorange") +
  labs(
    title = "ROI and Spend through Marketing Channels",
    x = "Marketing Spend",
    y = "Return on Investment (ROI)"
  ) + facet_wrap(~Marketing_Channel) +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5))

ggplot(df, aes(x = Revenue, y = ROI)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "lm", se = TRUE, color = "darkblue") +
  facet_wrap(~Product) +
  labs(
    title = "ROI and Revenue through Products",
    x = "Revenue",
    y = "Return on Investment (ROI)"
  ) +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5))

ggplot(df, aes(x = Spend, y = ROI, color = Marketing_Channel)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(title = "ROI vs Spend by Marketing Channel",
       x = "Marketing Spend",
       y = "Return on Investment (ROI)") +
  theme_minimal()



ssggplot(df, aes(x = Marketing_Channel, y = ROI, fill = Marketing_Channel)) +
  geom_boxplot(alpha = 0.6) +
  labs(
    title = "ROI Distribution by Marketing Channel",
    x = "Marketing Channel",
    y = "Return on Investment (ROI)"
  ) +
  theme_minimal() +
  theme(
    legend.position = "none",
    plot.title = element_text(hjust = 0.5),
    axis.text.x = element_text(angle = 0, hjust = 0.5),
    axis.title.y = element_text(margin = margin(r = 15)),  
    axis.title.x = element_text(margin = margin(t = 15))    
  )

ggplot(df_clean, aes(x = CPC, y = ROI)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "lm", se = TRUE, color = "orange") +
  labs(
    title = "CPC and ROI",
    x = "Cost Per Click (CPC)",
    y = "Return on Investment (ROI)"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(hjust = 0.5),
    axis.title.x = element_text(margin = margin(t = 15)),
    axis.title.y = element_text(margin = margin(r = 15)) )

cor(df$CPC, df$ROI)

ggplot(df, aes(x = Spend, y = ROI)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    title = "Spend vs ROI by Product",
    x = "Marketing Spend ($)",
    y = "Return on Investment (ROI)"
  ) + facet_wrap(~Product) +
  theme_minimal() +
  theme(
    plot.title = element_text(hjust = 0.5),
    axis.title.x = element_text(margin = margin(t = 15)),
    axis.title.y = element_text(margin = margin(r = 15))
  )

ggplot(df, aes(x = Product, y = ROI, fill = Product)) +
  geom_boxplot(alpha = 0.6, outlier.shape = NA) +
  labs(
    title = "ROI Distribution by Product",
    x = "Product",
    y = "Return on Investment (ROI)"
  ) +
  theme_minimal() +
  theme(
    legend.position = "none",
    plot.title = element_text(hjust = 0.5),
    axis.title.x = element_text(margin = margin(t = 15)),
    axis.title.y = element_text(margin = margin(r = 15))
  )


df$Product <- as.factor(df$Product)
df$Marketing_Channel <- as.factor(df$Marketing_Channel)


model_product <- lm(ROI ~ Product + Marketing_Channel, data = df)


summary(model_product)

library(car)
vif(model_final)



model_interaction <- lm(ROI ~ Product * Spend + Revenue, data = df)
summary(model_interaction)


model_spend <- lm(Spend ~ Product + Marketing_Channel, data = df)
summary(model_spend)

model_revenue <- lm(Revenue ~ Product + Marketing_Channel, data = df)
summary(model_revenue)

model_cpc <- lm(CPC ~ Product + Marketing_Channel, data = df)
summary(model_cpc)


model <- lm(ROI ~ Spend + Revenue, data = df)


df_resid <- data.frame(
  Fitted = fitted(model),
  Residuals = resid(model),
  Standardized = rstandard(model),
  Leverage = hatvalues(model),
  CookD = cooks.distance(model)
)


ggplot(df_resid, aes(x = Fitted, y = Residuals)) +
  geom_point(alpha = 0.6) +
  geom_hline(yintercept = 0, color = "red", linetype = "dashed") +
  labs(title = "Residuals vs Fitted",
       x = "Fitted Values",
       y = "Residuals") +
  theme_minimal()

ggplot(df, aes(x = Spend, y = Revenue, color = ROI)) +
  geom_point(size = 3, alpha = 0.7) +
  scale_color_gradient(low = "blue", high = "red") +
  labs(title = "Spend vs Revenue (ROI as Color)",
       x = "Spend",
       y = "Revenue",
       color = "ROI") +
  theme_minimal()

ggplot(df, aes(x = Spend, y = Revenue, size = ROI)) +
  geom_point(alpha = 0.6, color = "steelblue") +
  labs(title = "Spend vs Revenue (ROI as Size)",
       x = "Spend",
       y = "Revenue",
       size = "ROI") +
  theme_minimal()

cor(df$Spend, df$Revenue)

ggplot(df, aes(x = Spend, y = Revenue)) +
  geom_point(alpha = 0.6, color = "steelblue") +
  geom_smooth(method = "lm", se = FALSE, color = "red") +
  labs(title = "Spend vs Revenue: No Clear Relationship",
       x = "Spend",
       y = "Revenue") +
  theme_minimal()

ggplot(df, aes(x = Marketing_Channel, y = ROI, fill = Product)) +
  geom_boxplot(position = position_dodge(0.8), alpha = 0.7) +
  labs(title = "ROI by Marketing Channel and Product",
       x = "Marketing Channel",
       y = "ROI") +
  theme_minimal()
ggplot(df, aes(x = Product, y = ROI, fill = Product)) +
  geom_boxplot(alpha = 0.7) +
  facet_wrap(~ Marketing_Channel) +
  labs(title = "ROI by Product within Each Marketing Channel",
       x = "Product",
       y = "ROI") +
  theme_minimal() +
  theme(legend.position = "right")

ggplot(df, aes(x = Product, y = ROI, fill = Product)) +
  geom_boxplot(alpha = 0.7) +
  facet_wrap(~ Marketing_Channel) +
  labs(title = "ROI by Product within Each Marketing Channel",
       x = NULL, 
       y = "ROI") +
  theme_minimal() +
  theme(
    legend.position = "right",
    plot.title = element_text(hjust = 0.5),      
    axis.text.x = element_blank(),               
    axis.ticks.x = element_blank()              
  )

ggplot(df, aes(x = Spend, y = ROI)) +
  geom_point(alpha = 0.6, color = "darkblue") +
  geom_smooth(method = "loess", se = FALSE, color = "orange") +
  labs(title = "ROI vs Spend",
       x = "Spend",
       y = "ROI") +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5)) + facet_wrap(~Marketing_Channel)


ggplot(df, aes(x = Revenue, y = ROI)) +
  geom_point(alpha = 0.6, color = "seagreen") +
  geom_smooth(method = "loess", se = FALSE, color = "red") +
  labs(title = "ROI vs Revenue",
       x = "Revenue",
       y = "ROI") +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5))
ggplot(df, aes(x = Spend, y = ROI)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "loess", se = TRUE, color = "orange", fill = "gray") +
  labs(title = "ROI vs Spend",
       x = "Spend",
       y = "ROI") +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5)) + facet_wrap(~Marketing_Channel)

ggplot(df, aes(x = Revenue, y = ROI)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "loess", se = TRUE, color = "blue", fill = "gray") +
  labs(title = "ROI and Revenue through Marketing Channels",
       x = "Revenue",
       y = "ROI") +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5)) + facet_wrap(~Marketing_Channel)

cor(df$CPC, df$ROI)


 model1 <- lm(ROI ~ Spend + Revenue + , data = df)
summary(model1)

model2 <- lm(ROI ~ Spend + Revenue + Marketing_Channel , data = df)
summary(model2)

model3 <- lm(ROI ~ Spend + Revenue + Product , data = df)
summary(model3)

model4 <- lm(ROI ~ Spend + Revenue + CPC , data = df)
summary(model4)

vif(model1)

#Residuals

plot(model1, which = 1)
plot(model1, which = 2)
hist(resid(model1),
     breaks = 20,
     col = "skyblue",
     main = "Histogram of Residuals",
     xlab = "Residuals")
