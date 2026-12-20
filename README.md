# Marketing Performance & ROI Analytics

An R-based marketing analytics case study examining campaign efficiency, return on investment (ROI), and the relationship between marketing spend, revenue, products, and marketing channels.

**Academic result: High Distinction (HD)** — ISYS3446, Visualisations and Predictive Analytics, RMIT University.

## Project overview

Marketing teams need to understand not only how much revenue campaigns generate, but also how efficiently marketing investment is converted into returns. This project explores campaign-level performance across products and marketing channels, then uses regression analysis to examine which numerical and categorical variables are associated with ROI.

The workflow moves from data inspection and outlier assessment to exploratory analysis, regression modelling, model diagnostics, and business recommendations.

## Business questions

- How does ROI vary across products and marketing channels?
- How are marketing spend, revenue, and cost per click (CPC) associated with ROI?
- Do product or marketing-channel categories add explanatory value to an ROI regression model?
- What should a marketing team investigate when allocating or optimizing campaign spend?

## Dataset

- **Source:** Marketing Analytics Dataset by Slidescope.
- **Coverage:** 12 months of marketing campaign observations.
- **Core fields:** Date, Product, Marketing_Channel, Spend, Revenue, ROI, CPC, CTR, Impressions, Clicks, and Conversions.
- **Raw data:** Not included in this repository. The scripts expect the data to be available in R as `Marketing_Analytics_Dataset_by_Slidescope`.

## Analytical workflow

### 1. Data inspection and preparation

The project checks data structure, descriptive summaries, missing values, full-row duplicates, and duplicate Date/Product/Marketing_Channel combinations. Potential outliers in CPC, CTR, and ROI are assessed using the IQR rule and boxplots.

The analysis retains CTR and ROI outliers as potentially meaningful campaign observations. For selected CPC visualisations, it creates `df_clean` using the submitted threshold `CPC <= 30`. The main regression comparison uses the full `df` dataset.

### 2. Exploratory data analysis

ROI distributions are compared across products and marketing channels. Scatterplots and correlation analysis examine relationships between ROI and Spend, Revenue, CPC, CTR, Clicks, and Impressions.

Reported relationships include:
- Spend and ROI: approximately **-0.63**.
- Revenue and ROI: approximately **+0.52**.
- CPC and ROI: approximately **-0.30**.

The observed patterns suggest possible diminishing returns in spend and differences across product-channel combinations. These are descriptive associations, not causal effects.

### 3. Regression modelling

Four multiple linear regression specifications are compared:

| Model | Specification | R-squared | Adjusted R-squared | Residual standard error |
| --- | --- | ---: | ---: | ---: |
| Model 1 | ROI ~ Spend + Revenue | 0.6824 | 0.6759 | 2.820 |
| Model 2 | Model 1 + Marketing_Channel | 0.6824 | 0.6759 | 2.850 |
| Model 3 | Model 1 + Product | 0.6899 | 0.6734 | 2.831 |
| Model 4 | Model 1 + CPC | 0.6826 | 0.6727 | 2.834 |

Model 1 is preferred among the four reported comparisons because it ties for the highest adjusted R-squared and has the lowest residual standard error. Spend and Revenue are statistically significant in the reported baseline model. The additional terms in Models 2–4 do not show statistically significant incremental contribution in the reported comparisons.

The reported VIF values for Spend and Revenue are approximately 1, indicating little evidence of multicollinearity between these two predictors in Model 1.

### 4. Model diagnostics

Residuals-versus-fitted and Q-Q plots are used to inspect the selected baseline model. The reported residuals-versus-fitted plot shows a curved/U-shaped pattern, while the Q-Q plot deviates in the upper tail. These patterns suggest that a simple linear specification may not fully capture the data structure.

## Key findings

1. Spend and Revenue are the strongest numerical predictors among the variables compared in the reported regression models.
2. Spend has a negative association with ROI, while Revenue has a positive association.
3. Adding Product or Marketing_Channel did not materially improve adjusted model fit in the reported comparisons.
4. CPC has a weaker negative association with ROI and was not statistically significant in Model 4.
5. Residual patterns indicate potential non-linearity that the baseline linear model does not capture.

These are findings within the analysed dataset and should not be interpreted as causal effects.

## Business recommendations

- **Review spend efficiency:** investigate spend levels and campaign combinations where ROI appears to weaken. Treat diminishing returns as a hypothesis to test, not as a proven causal threshold.
- **Evaluate product-channel combinations:** use descriptive ROI differences to identify combinations for further controlled testing.
- **Investigate revenue quality:** examine cases where revenue is relatively high but ROI is comparatively low.
- **Improve measurement:** monitor ROI alongside Spend, Revenue, CPC, and campaign context.
- **Extend the modelling approach:** consider non-linear models or interaction terms, then validate them with a holdout sample or cross-validation before using them for forecasting or budget decisions.

## Visual outputs

The repository includes the exported figures used to examine campaign distributions, product/channel differences, predictor relationships, and regression diagnostics.

### Distribution and outlier assessment

| CTR distribution | ROI distribution |
| --- | --- |
| ![CTR boxplot](figures/Figure-01-CTR.png) | ![ROI boxplot](figures/Figure-02-ROI.png) |

| CPC distribution | CPC histogram |
| --- | --- |
| ![CPC boxplot](figures/Figure-03-CPC.png) | ![CPC histogram](figures/Figure-04-CPC-Histogram.png) |

### Product, channel, and performance relationships

![ROI by product and marketing channel](figures/Figure-05-ROI-by-Product-and-Channel.png)

![ROI and marketing spend by channel](figures/Figure-06-ROI-and-Spend-by-Channel.png)

![ROI and revenue by product](figures/Figure-07-ROI-and-Revenue-by-Product.png)

![CPC and ROI](figures/Figure-08-CPC-and-ROI.png)

### Regression diagnostics

![Residuals versus fitted values](figures/Figure-09-Residuals-vs-Fitted.png)

![Q-Q plot of residuals](figures/Figure-10-QQ-Residuals.png)

The diagnostic plots show a curved pattern in residuals versus fitted values and an upper-tail departure in the Q-Q plot. These are important caveats when interpreting the baseline linear regression.

## Repository structure

```text
marketing-performance-analytics/
├── README.md
├── R/
│   ├── 01_data_setup.R
│   ├── 02_data_quality.R
│   ├── 03_exploratory_analysis.R
│   ├── 04_regression_models.R
│   └── 05_model_diagnostics.R
├── archive/
│   └── original_submission.R
└── figures/
    └── (generated charts)
```

| File | Purpose |
| --- | --- |
| `01_data_setup.R` | Checks packages and input data, loads the working data frame, and prepares categorical variables. |
| `02_data_quality.R` | Inspects missing values, duplicates, distributions, and IQR outliers; creates the CPC-filtered dataset. |
| `03_exploratory_analysis.R` | Produces ROI comparisons, scatterplots, correlations, and exports figures. |
| `04_regression_models.R` | Fits and compares the four reported regression specifications and checks VIF. |
| `05_model_diagnostics.R` | Produces residual, Q-Q, and residual-distribution diagnostics for Model 1. |
| `archive/original_submission.R` | Preserves the original assessed R script without modification. |

## How to run

Run the scripts in order from the repository root:

1. Obtain the original dataset from its source and import it into R.
2. Ensure the data frame is named `Marketing_Analytics_Dataset_by_Slidescope`.
3. Install the required packages: `ggplot2` and `car`.
4. Run `R/01_data_setup.R`.
5. Run `R/02_data_quality.R`.
6. Run `R/03_exploratory_analysis.R`.
7. Run `R/04_regression_models.R`.
8. Run `R/05_model_diagnostics.R`.

The scripts create the `figures/` directory if it does not exist and export selected plots there. They are designed to be run sequentially in the same R session because later scripts use objects created earlier.

## Limitations

- The analysis covers a 12-month dataset and may not capture longer-term seasonality or structural changes.
- The dataset is observational; correlation and regression results do not establish causation.
- Model comparison is based on in-sample fit and residual diagnostics. Out-of-sample predictive performance has not been established.
- Residual diagnostics suggest potential non-linearity and upper-tail deviation.
- The CPC filtering rule applies to selected visualisations; the main regression models use the unfiltered dataset.
- The raw dataset is not distributed in this repository, so reproduction requires access to the original source data.

## Tools and methods

- **Language:** R
- **Packages:** ggplot2, car
- **Methods:** data inspection, missing-value and duplicate checks, IQR-based outlier assessment, exploratory data analysis, correlation analysis, multiple linear regression, VIF, and residual diagnostics.

## Academic context

**Course:** ISYS3446 – Visualisations and Predictive Analytics, RMIT University  
**Result:** High Distinction (HD)

The modular scripts in `R/` are a portfolio-oriented reorganization of the analytical workflow. The original assessed submission is retained separately in `archive/` for reference; it is not overwritten by the reorganized scripts.
