# Marketing Performance & ROI Analytics

An R-based marketing analytics case study examining campaign efficiency, return on investment (ROI), and the relationship between marketing spend, revenue, products, and marketing channels.

This repository documents the analytical workflow and preserves the original R script submitted for academic assessment. The project received a **High Distinction (HD)**.

## Project overview

Marketing teams need to understand not only how much revenue campaigns generate, but also how efficiently marketing investment is converted into returns. This project explores campaign-level performance across products and marketing channels, then uses regression analysis to examine which numerical and categorical variables are associated with ROI.

The analysis follows a practical workflow: data inspection and preparation, exploratory data analysis, correlation analysis, regression modelling, model diagnostics, and business recommendations.

## Business questions

- How does ROI vary across products and marketing channels?
- How are marketing spend, revenue, and cost per click (CPC) associated with ROI?
- Do product or marketing-channel categories add explanatory value to an ROI regression model?
- What should a marketing team investigate when allocating or optimizing campaign spend?

## Dataset

- **Source:** Marketing Analytics Dataset by Slidescope.
- **Coverage:** 12 months of marketing campaign observations.
- **Core fields used in the analysis:** Date, Product, Marketing_Channel, Spend, Revenue, ROI, CPC, CTR, Impressions, Clicks, and Conversions.
- **Availability:** The raw dataset is not included in this repository. The original R script expects the dataset to be available in the R environment as `Marketing_Analytics_Dataset_by_Slidescope`.

The analysis should be interpreted within the scope and definitions of the supplied dataset. The repository does not claim that the dataset represents every marketing channel or campaign context.

## Analytical workflow

### 1. Data inspection and preparation

The initial review examines data structure, variable summaries, missing values, unique values, duplicate records, and potential numeric outliers.

Outliers are assessed using the IQR/boxplot approach. The original analysis retains CTR and ROI outliers as potentially meaningful campaign observations. An extreme CPC observation is excluded from the filtered object `df_clean` using the condition `CPC <= 30` for selected subsequent visualizations.

This is a treatment applied in the submitted analysis, not evidence that every statistical outlier is invalid. The decision to retain or exclude observations should be considered in the context of campaign behaviour.

### 2. Exploratory data analysis

The exploratory analysis compares ROI distributions across products and marketing channels, and examines relationships between ROI and key campaign variables.

Key reported patterns include:

- **Spend and ROI:** a negative association (correlation approximately -0.63), with a non-linear pattern visible in the exploratory plot. This is consistent with a possible diminishing-return pattern, but does not establish causality.
- **Revenue and ROI:** a positive association (approximately +0.52).
- **CPC and ROI:** a weaker negative association (approximately -0.30).
- **Product and channel differences:** ROI distributions vary across product-channel combinations. Email and Social Media show stronger performance in selected combinations, while Direct Mail is comparatively weaker in much of the observed data. These are descriptive patterns, not universal channel-effect estimates.

Correlation values describe association in this dataset; they do not establish that changing one variable will cause ROI to change.

### 3. Predictive modelling

Multiple linear regression models are compared to examine the explanatory contribution of campaign variables.

| Model | Specification | R-squared | Adjusted R-squared | Residual standard error |
| --- | --- | ---: | ---: | ---: |
| Model 1 | ROI ~ Spend + Revenue | 0.6824 | 0.6759 | 2.820 |
| Model 2 | Model 1 + Marketing_Channel | 0.6824 | 0.6759 | 2.850 |
| Model 3 | Model 1 + Product | 0.6899 | 0.6734 | 2.831 |
| Model 4 | Model 1 + CPC | 0.6826 | 0.6727 | 2.834 |

Model 1 is selected as the preferred model among these four comparisons because it has the highest adjusted R-squared (tied with Model 2) and the lowest residual standard error. Spend and Revenue are statistically significant in this model in the reported output. The added categorical terms in Models 2 and 3, and CPC in Model 4, do not show statistically significant incremental contribution in the reported comparisons.

The reported VIF values for Spend and Revenue in Model 1 are approximately 1, indicating little evidence of multicollinearity between these two predictors in that model.

**Interpretation caution:** a higher in-sample R-squared does not by itself demonstrate predictive performance on unseen data. The project does not report a held-out test set or cross-validation result.

### 4. Model diagnostics

Residual diagnostics are used to assess the suitability of the selected linear model.

The reported residuals-versus-fitted plot shows a curved/U-shaped pattern, suggesting that a simple linear specification may not fully capture the relationship. The Q-Q plot also shows deviation in the upper tail. These patterns limit how confidently the model's assumptions and predictive reliability can be claimed.

## Key findings

1. Spend and Revenue are the strongest numerical predictors among the variables compared in the reported regression models.
2. Spend has a negative association with ROI, while Revenue has a positive association in the exploratory analysis and selected regression.
3. Adding Product or Marketing_Channel did not materially improve adjusted model fit in the reported model comparisons.
4. CPC has a comparatively weak negative correlation with ROI and was not statistically significant in the fourth regression model.
5. Residual patterns indicate that the selected linear model may omit non-linear structure.

These findings are associations within the analysed dataset and should not be interpreted as causal effects.

## Business recommendations

- **Review spend efficiency:** investigate spend levels and campaign combinations where ROI appears to weaken. Treat potential diminishing returns as a hypothesis to test, not as a proven causal threshold.
- **Evaluate product-channel combinations:** use the descriptive ROI differences to identify combinations for further controlled testing.
- **Investigate revenue quality:** examine cases where revenue is relatively high but ROI is comparatively low, rather than optimizing revenue in isolation.
- **Improve measurement:** monitor ROI alongside Spend, Revenue, CPC, and campaign-level context so that decisions are not based on a single metric.
- **Extend the modelling approach:** consider non-linear models or interaction terms, then validate them with a holdout sample or cross-validation before using them for forecasting or budget decisions.

## Limitations

- The analysis covers a 12-month dataset and may not capture longer-term seasonality or structural changes.
- The dataset is observational; correlation and regression results do not establish causation.
- The preferred regression is evaluated using in-sample fit and residual diagnostics; out-of-sample predictive performance is not established.
- Residual diagnostics suggest potential non-linearity and upper-tail deviation.
- The CPC filtering rule is applied to selected analysis objects and should be considered when interpreting results based on `df_clean`.
- The raw dataset is not distributed in this repository, so reproducing the analysis requires access to the original data source.

## Repository structure

| Path | Purpose |
| --- | --- |
| `R/original_submission.R` | Original R script submitted for academic assessment. Preserved without edits. |
| `README.md` | Project overview, analytical workflow, findings, recommendations, and limitations. |

## Reproducibility

The original script expects an R object named `Marketing_Analytics_Dataset_by_Slidescope` to exist in the environment before execution.

1. Obtain the dataset from its original source.
2. Import it into R and ensure the resulting data frame is named `Marketing_Analytics_Dataset_by_Slidescope`.
3. Install and load the packages used in the script, including `ggplot2` and `car`.
4. Review the original script before running it. It is preserved as submitted for assessment and contains exploratory/in-progress code; it is not presented as a cleaned, end-to-end reproducible pipeline.

## Tools and methods

- **Language:** R
- **Packages:** ggplot2, car
- **Methods:** data inspection, missing-value and duplicate checks, IQR-based outlier assessment, exploratory data analysis, correlation analysis, multiple linear regression, VIF, and residual diagnostics.

## Academic context

**Course:** ISYS3446 – Visualisations and Predictive Analytics, RMIT University  
**Result:** High Distinction (HD)

The R script in this repository is the original assessed submission. The README provides a portfolio-oriented explanation of the project; it does not replace or silently modify the assessed source file.
