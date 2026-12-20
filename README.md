# Marketing Performance & ROI Analytics

An R-based marketing analytics case study exploring campaign efficiency, ROI variation, and the factors associated with marketing returns.

**Academic context:** ISYS3446 — Visualisations and Predictive Analytics, RMIT University  
**Result:** High Distinction (HD) · 90/100  
**Project type:** Individual academic project  
**Tools:** R · RStudio · ggplot2 · car

---

## 01. Overview

### Project context

Marketing performance is not defined by revenue alone. Campaigns can generate substantial revenue while delivering very different returns on marketing investment. This project analyses 12 months of campaign observations to understand how ROI varies across products and marketing channels, examine its relationships with campaign metrics, and compare regression specifications for explaining ROI.

### Business questions

- How does ROI differ across product and marketing-channel combinations?
- What relationships exist between ROI, marketing spend, revenue, and cost per click (CPC)?
- Do product or channel categories improve the explanatory performance of an ROI regression model?
- What should marketers investigate when evaluating campaign efficiency?

### Selected results

| Measure | Result |
| --- | ---: |
| Spend–ROI Pearson correlation | **−0.63** |
| Revenue–ROI Pearson correlation | **+0.52** |
| CPC–ROI Pearson correlation | **−0.30** |
| Preferred baseline model | **ROI ~ Spend + Revenue** |
| Baseline adjusted R² | **0.6759** |
| Baseline residual standard error | **2.820** |

The analysis is descriptive and exploratory. The regression model is a baseline explanatory model, not a validated forecasting solution.

---

## 02. Data Preparation

### Dataset

The analysis uses the Marketing Analytics Dataset by Slidescope, covering 12 months of campaign observations. Core variables include Date, Product, Marketing_Channel, Spend, Revenue, ROI, CPC, CTR, Impressions, Clicks, and Conversions.

The raw dataset is not included in this repository. The R scripts expect it to be loaded as `Marketing_Analytics_Dataset_by_Slidescope`.

### Data quality checks

The preparation process checks data structure and types, missing values, full-row duplicates, repeated Date/Product/Marketing_Channel combinations, and logical values.

- No missing values were reported.
- No exact duplicate rows or repeated Date/Product/Marketing_Channel combinations were reported.
- Potential outliers were assessed using the IQR rule.

### Outlier treatment

CTR and ROI outliers were retained because they may represent valid high-performing campaign observations rather than data errors.

CPC contained 11 IQR outliers, including one extreme observation above 30 (maximum 30.505). The submitted workflow uses `CPC <= 30` to create `df_clean` for selected CPC visualisations. **The four regression specifications use the original full `df` dataset**, not `df_clean`.

| CTR distribution | ROI distribution |
| --- | --- |
| ![CTR boxplot](figures/Figure-01-CTR.png) | ![ROI boxplot](figures/Figure-02-ROI.png) |

| CPC distribution | CPC histogram |
| --- | --- |
| ![CPC boxplot](figures/Figure-03-CPC.png) | ![CPC histogram](figures/Figure-04-CPC-Histogram.png) |

---

## 03. Exploratory Analysis

### ROI across products and marketing channels

The segmented boxplot highlights descriptive differences between product–channel combinations. Email shows comparatively strong and consistent returns for selected products, while Social Media also records strong outcomes but with greater variation. Search Engine performance is more dispersed, and Direct Mail is generally weaker in several combinations.

![ROI by product and marketing channel](figures/Figure-05-ROI-by-Product-and-Channel.png)

### ROI and marketing spend

Spend has a negative Pearson correlation with ROI (**r = −0.63**). The channel-level scatterplots show a downward pattern, consistent with the possibility of diminishing returns at higher spend levels. This is an association, not evidence that increasing spend directly causes ROI to fall.

![ROI and marketing spend by channel](figures/Figure-06-ROI-and-Spend-by-Channel.png)

### ROI and revenue

Revenue has a moderate positive association with ROI (**r = +0.52**). The relationship varies across products, so higher revenue should not automatically be interpreted as stronger investment efficiency.

![ROI and revenue by product](figures/Figure-07-ROI-and-Revenue-by-Product.png)

### CPC and ROI

CPC has a weak negative association with ROI (**r = −0.30**), with substantial dispersion among campaigns. CPC alone is therefore not a strong indicator of campaign returns.

![CPC and ROI](figures/Figure-08-CPC-and-ROI.png)

---

## 04. Regression Modelling

### Model objective

Four multiple linear regression specifications were compared to examine whether Spend and Revenue explain ROI, and whether adding Product, Marketing_Channel, or CPC improves the baseline model.

### Model comparison

| Model | Specification | R² | Adjusted R² | Residual standard error |
| --- | --- | ---: | ---: | ---: |
| Model 1 | ROI ~ Spend + Revenue | 0.6824 | **0.6759** | **2.820** |
| Model 2 | Model 1 + Marketing_Channel | 0.6824 | 0.6759 | 2.850 |
| Model 3 | Model 1 + Product | 0.6899 | 0.6734 | 2.831 |
| Model 4 | Model 1 + CPC | 0.6826 | 0.6727 | 2.834 |

Model 1 was retained as the preferred baseline among the four reported specifications. Spend and Revenue were statistically significant in the reported baseline model (p < 0.001). The added categorical terms and CPC did not show statistically significant incremental contribution in their respective comparisons.

The reported VIF values for Spend and Revenue are approximately 1, indicating little evidence of multicollinearity between these two predictors.

### Model diagnostics

The Residuals vs Fitted plot shows a curved, U-shaped pattern, indicating that the linear specification does not capture all systematic structure. The Q-Q plot also departs from the reference line in the upper tail, suggesting imperfect residual normality and unusually large positive residuals.

![Residuals versus fitted values](figures/Figure-09-Residuals-vs-Fitted.png)

![Q-Q plot of residuals](figures/Figure-10-QQ-Residuals.png)

These diagnostics matter: Model 1 is a preferred baseline among the specifications tested, but it should not be presented as a fully validated predictive model.

---

## 05. Recommendations

Based on the descriptive patterns and regression comparison:

1. **Review spend efficiency by channel.** Investigate spend ranges where ROI weakens and test possible diminishing-return patterns with controlled experiments rather than applying a fixed budget threshold.
2. **Test product–channel combinations.** Use the observed differences as hypotheses for further campaign testing, particularly combinations with stronger descriptive performance.
3. **Investigate revenue quality.** Review campaigns where revenue is relatively high but ROI is comparatively low to understand their cost structure and efficiency.
4. **Avoid optimizing CPC in isolation.** Consider CPC alongside revenue, spend, product, channel, and the wider campaign context.
5. **Improve the modelling approach.** Explore non-linear specifications or interaction terms, then evaluate them on a holdout sample or through cross-validation before using them for forecasting or budget allocation.

---

## 06. Scope & Limitations

- The analysis covers a 12-month observational dataset and may not represent longer-term seasonality or structural changes.
- Correlation and regression results describe associations and do not establish causal effects.
- The model comparison is based on reported in-sample fit; out-of-sample predictive performance has not been established.
- Residual diagnostics indicate non-linearity and upper-tail deviation, limiting confidence in the baseline linear specification.
- CPC filtering applies to selected visualisations; the regression comparison uses the full dataset.
- The raw dataset is not distributed with this repository. Reproduction requires access to the original source data.

### Further work

Future analysis could test Generalized Additive Models or tree-based methods, explore Product × Marketing_Channel interactions, and validate model performance on a separate holdout period.

---

## Repository Structure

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
    ├── Figure-01-CTR.png
    ├── Figure-02-ROI.png
    ├── Figure-03-CPC.png
    ├── Figure-04-CPC-Histogram.png
    ├── Figure-05-ROI-by-Product-and-Channel.png
    ├── Figure-06-ROI-and-Spend-by-Channel.png
    ├── Figure-07-ROI-and-Revenue-by-Product.png
    ├── Figure-08-CPC-and-ROI.png
    ├── Figure-09-Residuals-vs-Fitted.png
    └── Figure-10-QQ-Residuals.png
```

| Script | Purpose |
| --- | --- |
| `01_data_setup.R` | Checks packages and input data, loads the working data frame, and prepares categorical variables. |
| `02_data_quality.R` | Inspects missing values, duplicates, distributions, and IQR outliers; creates the CPC-filtered dataset. |
| `03_exploratory_analysis.R` | Produces ROI comparisons, scatterplots, correlation analysis, and exported figures. |
| `04_regression_models.R` | Fits and compares the four reported regression specifications and checks VIF. |
| `05_model_diagnostics.R` | Produces residual, Q-Q, and residual-distribution diagnostics for Model 1. |
| `archive/original_submission.R` | Preserves the original assessed R script without modification. |

## How to Run

Run the scripts sequentially from the repository root in the same R session:

1. Obtain and import the original dataset.
2. Ensure the data frame is named `Marketing_Analytics_Dataset_by_Slidescope`.
3. Install the required packages: `ggplot2` and `car`.
4. Run `R/01_data_setup.R`, then `R/02_data_quality.R`.
5. Run `R/03_exploratory_analysis.R`, `R/04_regression_models.R`, and `R/05_model_diagnostics.R`.

The scripts create the `figures/` directory if it does not exist and export plots using their own output filenames. The ten curated portfolio figures shown above are the submitted visual outputs retained in the repository.

---

**Academic deliverable:** ISYS3446 — Visualisations and Predictive Analytics, Assignment 2  
**Final result:** High Distinction (HD) · 90/100  
