# Econometric Modeling of Food Price Dynamics under Environmental and Macroeconomic Shocks

An end-to-end econometric project that builds a province-month-commodity dataset for Pakistan and examines how food prices move with rainfall, temperature, petrol prices, exchange rates, seasonality, commodity differences, and regional effects.

## Project objective

The project asks whether environmental and macroeconomic shocks help explain changes in retail food prices across Pakistani provinces. It combines data engineering with log-linear regression, fixed categorical effects, lagged rainfall variables, robust standard errors, and model diagnostics.

## Data pipeline

The `forming_master_dataset` folder contains the raw and intermediate data used to construct the analytical panel:

- food prices by commodity and province
- rainfall data
- province-level temperature data
- petrol prices
- USD/PKR exchange rates

The cleaning notebook standardises dates, province names, commodity names, and monthly frequencies before merging the sources into a common master dataset.

## Final analytical dataset

The final notebook loads `Master_Dataset.csv` with:

- **1,900 rows** before model-specific missing-value filtering
- 4 provinces
- monthly observations beginning in 2014
- multiple staple-food commodities
- retail price, rainfall, temperature, petrol-price, and exchange-rate variables

Key engineered fields include:

- monthly date index
- `log_price`
- `log_petrol`
- `log_usd`
- rainfall lags of 1, 2, 3, and 6 months

## Methodology

### Baseline log-price model

The baseline specification estimates food prices using:

- current rainfall
- log petrol price
- log USD/PKR exchange rate
- province fixed effects
- commodity fixed effects
- month fixed effects
- HC3 heteroscedasticity-robust standard errors

The baseline model reported:

- **1,144 observations**
- **R² = 0.952**
- **Adjusted R² = 0.951**

### Lagged rainfall model

A second specification adds 1-, 2-, 3-, and 6-month rainfall lags. After lag-related missing values, it used **1,120 observations** and reported:

- **R² = 0.959**
- **Adjusted R² = 0.958**

### Diagnostics and visual analysis

- correlation matrix and heatmap
- VIF calculation
- residuals-versus-fitted plots
- Jarque-Bera normality test
- rainfall-price scatter plots
- wheat-price versus rainfall time series for Punjab
- coefficient comparison across rainfall lags

## Main findings

- Province and commodity effects explain a large portion of the observed price variation.
- In the baseline HC3 model, the USD/PKR exchange-rate coefficient was positive and statistically significant at the 5% level.
- The baseline petrol-price coefficient was negative and statistically significant, although this sign should be interpreted cautiously because of aggregation, collinearity, and possible omitted variables.
- Current rainfall was not statistically significant in the baseline model.
- Rainfall lags were also not statistically significant in the reported lag specification.
- Month effects were generally weak after controlling for commodity, province, and macroeconomic variables.
- The lag model showed high explanatory power but very low Durbin-Watson statistics, signalling serial correlation and the need for a stronger panel or time-series specification.
- The Jarque-Bera test rejected residual normality in the lag model.

The results are best interpreted as a structured exploratory econometric analysis rather than causal evidence.

## Repository structure

```text
.
├── Links.docx
├── forming_master_dataset/
│   ├── Data_cleaning.ipynb
│   ├── raw and cleaned CSV files
│   └── Master_Dataset*.csv
└── master_dataset_code_run_final_submission/
    ├── Final_deliverable.ipynb
    └── Master_Dataset.csv
```

## Important files

| File | Description |
|---|---|
| [`forming_master_dataset/Data_cleaning.ipynb`](forming_master_dataset/Data_cleaning.ipynb) | Data cleaning, harmonisation, and merging pipeline |
| [`master_dataset_code_run_final_submission/Final_deliverable.ipynb`](master_dataset_code_run_final_submission/Final_deliverable.ipynb) | Final econometric models, diagnostics, and plots |
| [`master_dataset_code_run_final_submission/Master_Dataset.csv`](master_dataset_code_run_final_submission/Master_Dataset.csv) | Final modelling dataset |
| [`Links.docx`](Links.docx) | Supporting data-source links |

## Running the project

Create an environment and install the core packages:

```bash
python -m venv .venv
source .venv/bin/activate          # Windows: .venv\Scripts\activate
pip install pandas numpy matplotlib seaborn statsmodels scipy jupyter
```

Then launch Jupyter:

```bash
jupyter notebook
```

Recommended order:

1. Run `forming_master_dataset/Data_cleaning.ipynb` to rebuild the master dataset.
2. Open `master_dataset_code_run_final_submission/Final_deliverable.ipynb`.
3. Confirm that `Master_Dataset.csv` is in the notebook's working directory.
4. Run all cells.

## Limitations and next steps

- Use province-commodity fixed-effects or panel estimators with clustered standard errors.
- Add lags for exchange rates, fuel prices, and temperature.
- Test stationarity and cointegration before interpreting long-run relationships.
- Correct for serial correlation using appropriate panel/time-series methods.
- Incorporate supply, transport, policy, import, and harvest-cycle variables.
- Separate commodity-specific models because price transmission mechanisms differ.
- Add out-of-sample validation and forecasting.

## Author

**Abdur Rehman Ahmed**  
[LinkedIn](https://www.linkedin.com/in/abdur-rehman-ahmed/) | [GitHub](https://github.com/abdur-reh-man)
