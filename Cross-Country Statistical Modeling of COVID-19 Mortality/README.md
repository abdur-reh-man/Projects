# Cross-Country Statistical Modeling of COVID-19 Mortality

A cross-sectional statistical study of the country-level factors associated with differences in COVID-19 mortality rates. The project combines descriptive analysis, simple regression, multivariable OLS modelling, interaction terms, multicollinearity diagnostics, and residual analysis in **R**.

## Research question

Why did reported COVID-19 mortality rates differ substantially between countries, and which economic, demographic, healthcare, governance, infrastructure, and pandemic-related indicators were most strongly associated with those differences?

## Data and scope

- Initial COVID-19 and country-level indicators were collected for **193 countries**.
- Countries with insufficient data were removed, leaving **166 countries** for the main descriptive dataset.
- The proposed model considered up to **22 explanatory variables**.
- Sources described in the report include Worldometer, the World Bank, and supporting academic studies.
- The dependent variable was mortality rate, analysed using a log transformation in the regression workflow.

## Variables considered

The analysis considers indicators such as:

- confirmed cases and tests
- critical-case rate
- GDP per capita
- government effectiveness
- transport quality
- population aged 65+
- literacy and education indicators
- health expenditure
- hospital beds
- nurses and physicians
- immunisation coverage
- communicable-disease mortality
- average temperature

## Methodology

1. **Descriptive statistics** and distribution plots
2. **Outlier filtering** using mean and standard-deviation thresholds
3. **Simple OLS regressions** for individual predictors
4. **Multiple regression** with selected interaction terms
5. **Backward elimination** to remove weak predictors
6. **Variance Inflation Factor (VIF)** testing for multicollinearity
7. **Residual diagnostics**, including fitted-versus-residual plots, Q-Q analysis, and a Kolmogorov-Smirnov normality check

## Selected model

The report's final lower-multicollinearity specification includes:

- critical-case rate
- GDP per capita
- government effectiveness
- transport quality
- population aged 65+
- health expenditure
- hospital beds
- a GDP × government-effectiveness interaction

The reduced model reported an **adjusted R² of 31.51%** after removing variables with problematic multicollinearity. The earlier backward-elimination model had a higher adjusted R² but was not retained for inference because several VIF values were excessive.

## Key findings reported

- At least one predictor was statistically associated with mortality, leading to rejection of the global null hypothesis.
- A larger population aged 65+ was positively associated with mortality in the simple-regression analysis.
- Testing intensity showed a negative relationship with mortality in the report's bivariate analysis.
- Government effectiveness and hospital-bed availability were associated with lower mortality in the selected multivariable model.
- The GDP × government-effectiveness interaction indicated that macroeconomic effects depended on governance conditions.
- Several counter-intuitive estimates were treated cautiously and identified as areas requiring additional variables or stronger data.
- Residual diagnostics were considered broadly acceptable; the reported K-S test p-value was 0.3233.

These are observational cross-country associations and should not be interpreted as causal effects.

## Visual outputs

<p align="center">
  <img src="Rplot.jpeg" width="45%" alt="COVID-19 model plot 1">
  <img src="Rplot01.jpeg" width="45%" alt="COVID-19 model plot 2">
</p>

<p align="center">
  <img src="Rplot02.jpeg" width="45%" alt="COVID-19 model plot 3">
  <img src="Rplot03.jpeg" width="45%" alt="COVID-19 model plot 4">
</p>

## Repository contents

| File | Description |
|---|---|
| [`plots.R`](plots.R) | R code for simple regressions, multivariable models, interactions, residual plots, and correlation analysis |
| [`Cross-Country Statistical Modeling of COVID-19 Mortality.pdf`](<Cross-Country Statistical Modeling of COVID-19 Mortality.pdf>) | Full written report |
| [`Cross-Country Statistical Modeling of COVID-19 Mortality.pptx`](<Cross-Country Statistical Modeling of COVID-19 Mortality.pptx>) | Presentation deck |
| `Rplot*.jpeg` and `Screenshot*.png` | Regression, diagnostic, and presentation visuals |

## Running the analysis

The R script currently references a local Windows path and a workbook named `CleanData.xlsx`:

```r
my_data <- read.xlsx("C:/Users/Admin/Desktop/disc 203/CleanData.xlsx", 1, header = TRUE)
```

To reproduce the model:

1. Add the source workbook to the project or replace the path with your own dataset.
2. Install the required R packages.
3. Update the path at the top of `plots.R`.
4. Run the script section by section in RStudio.

Example package installation:

```r
install.packages(c("xlsx", "corrplot", "car"))
```

> The source `CleanData.xlsx` workbook is not included in this repository, so the script is not fully reproducible without adding that dataset.

## Limitations

- Cross-sectional country data cannot establish causality.
- Reporting and testing standards varied by country.
- Missing data reduced the sample for some models.
- The study uses pandemic data available at the time of the original project.
- Stepwise selection may produce unstable specifications in smaller samples.
- Some coefficients are counter-intuitive and require cautious interpretation.

## Author

**Abdur Rehman Ahmed**  
[LinkedIn](https://www.linkedin.com/in/abdur-rehman-ahmed/) | [GitHub](https://github.com/abdur-reh-man)
