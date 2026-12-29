# Abdur Rehman Ahmed — Data Analytics Portfolio

<p align="center">
  <strong>Business Intelligence • Data Analytics • Agentic AI • Econometrics • Optimisation • Quantitative Finance • NLP • AI Automation</strong>
</p>

<p align="center">
  <a href="https://www.linkedin.com/in/abdur-rehman-ahmed/">LinkedIn</a> •
  <a href="https://github.com/abdur-reh-man">GitHub</a> •
  <a href="https://abdur-reh-man.github.io/Abdur-Rehman-Portfolio/">Portfolio Website</a> •
  <a href="https://abdur-reh-man.github.io/Abdur-Rehman-Portfolio/assets/Abdur-Rehman-Ahmed-CV.pdf">Resume (PDF)</a>
</p>

---

## About This Repository

This repository brings together **nine applied analytics projects** developed across business intelligence, statistical modelling, econometrics, operations research, quantitative finance, natural-language processing, agentic AI, and AI-enabled workflow automation.

The projects demonstrate my ability to:

- transform raw data into decision-ready analysis;
- build interactive Power BI dashboards;
- apply statistical and econometric modelling;
- formulate optimisation problems and evaluate scenarios;
- assess financial portfolios using risk-adjusted performance measures;
- analyse large text datasets with NLP techniques;
- design AI-assisted business-process automations; and
- build agentic AI applications that combine retrieval, tools, and guardrails.

---

## Portfolio at a Glance

Click any project title to open its GitHub folder or live app directly.

| # | Project | Area | Main Tools | Key Contribution |
|---:|---|---|---|---|
| 1 | [CareerPilot: Agentic AI Job-Search Assistant](https://careerpilot-abdur.streamlit.app/) | Agentic AI | LangGraph, RAG (Chroma), MCP, Streamlit | Pulled 120+ postings from 80+ career pages, flagged likely H-1B sponsors using 61,000 USCIS records, and scored resume fit in about 20 seconds for about 1 cent |
| 2 | [New York Airbnb Market Intelligence Dashboard](https://github.com/abdur-reh-man/Projects/tree/main/New-York-Airbnb-Dashboard) | Business Intelligence | Power BI, Power Query, DAX | Four-page market dashboard covering pricing, hosts, properties, reviews, and availability across three New York markets |
| 3 | [Hospital Emergency Room Capacity & Constraints Dashboard](https://github.com/abdur-reh-man/Projects/tree/main/Hospital-Emergency-Room-Dashboard) | Healthcare BI | Power BI, Power Query, DAX | Analysed 9,216 emergency-room records, patient flow, referrals, waiting-time performance, and capacity constraints |
| 4 | [AI-Augmented Business Process Automation for Client Acquisition](https://github.com/abdur-reh-man/Projects/tree/main/AI-Augmented%20Business%20Process%20Automation%20for%20Client%20Acquisition) | AI Automation | n8n, Apify, ClickUp, Claude, JavaScript | Reduced repetitive human effort per qualified opportunity by more than 90% in the documented workflow |
| 5 | [Cross-Country Statistical Modeling of COVID-19 Mortality](https://github.com/abdur-reh-man/Projects/tree/main/Cross-Country%20Statistical%20Modeling%20of%20COVID-19%20Mortality) | Statistics | R, OLS, VIF, residual diagnostics | Built and diagnosed a country-level mortality model using data for 166 countries |
| 6 | [Econometric Modeling of Food Price Dynamics under Environmental and Macroeconomic Shocks](https://github.com/abdur-reh-man/Projects/tree/main/Econometric%20Modeling%20of%20Food%20Price%20Dynamics%20under%20Environmental%20and%20Macroeconomic%20Shocks) | Econometrics | Python, pandas, statsmodels, Jupyter | Integrated food, weather, fuel, and exchange-rate data into a province–commodity analytical panel |
| 7 | [Healthcare Workforce Optimization Using Integer Linear Programming](https://github.com/abdur-reh-man/Projects/tree/main/Healthcare%20Workforce%20Optimization%20using%20Integer%20Linear%20Programming) | Operations Research | Excel Solver, ILP, scenario analysis | Developed four nurse-allocation scenarios covering normal operations, emergencies, and absenteeism |
| 8 | [Quantitative Portfolio Construction and Risk-Adjusted Performance Analysis](https://github.com/abdur-reh-man/Projects/tree/main/Quantitative%20Portfolio%20Construction%20and%20Risk-Adjusted%20Performance%20Analysis%20) | Finance | Excel Solver, PSX data, risk ratios | Compared passive, unconstrained active, and research-driven portfolios against the KSE-30 |
| 9 | [ResiFit - NLP-Based Resume Optimisation and Job Recommendation Research](https://github.com/abdur-reh-man/Projects/tree/main/ResiFit%20NLP-Based%20Resume%20Optimization%20and%20Job%20Recommendation%20Platform%20) | NLP & Product Analytics | Python, R, LDA, NRC, AFINN, conjoint analysis | Analysed 164,050 job-description records across eight roles to support an ATS-oriented product concept |

---

## 1. CareerPilot: Agentic AI Job-Search Assistant

**Project type:** Agentic AI application  
**Live app:** [CareerPilot](https://careerpilot-abdur.streamlit.app/) | **Source code:** [abdur-reh-man/CareerPilot](https://github.com/abdur-reh-man/CareerPilot)

CareerPilot is an agentic AI app that tells students whether to apply for a job and helps them apply honestly.

### What it does

- Pulls **120+ postings from 80+ company career pages**, then cleans and deduplicates them
- Joins each employer to **61,000 USCIS H-1B records** to flag likely sponsors
- Runs a **LangGraph** workflow that extracts a job's required skills, then uses **RAG over a Chroma vector store** to find evidence for each skill in the resume and score the fit
- Writes a tailored, **fact-checked** application, or a learning plan when there are skill gaps
- Scores a posting in about **20 seconds** for about **1 cent**
- Applies **PII** and **prompt-injection** guardrails
- Uses **MCP** and a **Streamlit** front end

### Skills demonstrated

`LangGraph` `RAG` `Chroma` `MCP` `Streamlit` `LLM Guardrails` `Data Integration` `Agentic AI`

[Open the live app](https://careerpilot-abdur.streamlit.app/)

---

## 2. New York Airbnb Market Intelligence Dashboard

**Project type:** Power BI business-intelligence dashboard  
**Folder:** `New-York-Airbnb-Dashboard/`

This project combines Airbnb listing, neighbourhood, and review data for **New York City, Albany, and Rochester** into an interactive four-page Power BI report.

### Business questions addressed

- How do room type, property type, bedrooms, and location influence price?
- Which neighbourhoods show the strongest combination of ratings, reviews, availability, and listing supply?
- Which hosts operate the largest listing portfolios?
- How do property and host patterns differ across three New York markets?

### Dashboard pages

- **Home:** market overview, property mix, room types, bedrooms, and price
- **Locale:** neighbourhood performance, availability, and host concentration
- **Residence:** host ratings, listing activity, and review relationships
- **Insights:** property features, ratings, reviews, and market outcomes

### Skills demonstrated

`Power BI` `Power Query` `DAX` `Data Modelling` `Market Analysis` `Dashboard Storytelling`

[Open the project folder](https://github.com/abdur-reh-man/Projects/tree/main/New-York-Airbnb-Dashboard)

---

## 3. Hospital Emergency Room Capacity & Constraints Dashboard

**Project type:** Power BI healthcare-operations dashboard  
**Folder:** `Hospital-Emergency-Room-Dashboard/`

This project transforms **9,216 emergency-room records** into a multi-page operational dashboard for analysing patient demand, referrals, admissions, demographics, satisfaction, and waiting-time performance.

### Selected findings

- Average waiting time: **35.3 minutes**
- Patients seen within 30 minutes: **3,749 (40.7%)**
- Patients exceeding 30 minutes: **5,467 (59.3%)**
- Referred patients: **3,816 (41.4%)**
- Highest-volume day: **Saturday, with 1,377 patients**
- Average satisfaction among available responses: **4.99/10**

### Dashboard pages

- Home
- Monthly View
- Consolidated View
- Patient Details
- Key Takeaways

### Skills demonstrated

`Power BI` `Power Query` `DAX` `Healthcare Analytics` `Capacity Analysis` `Operational KPIs`

> Before publishing the source CSV publicly, confirm that it is synthetic, publicly licensed, or fully de-identified.

[Open the project folder](https://github.com/abdur-reh-man/Projects/tree/main/Hospital-Emergency-Room-Dashboard)

---

## 4. AI-Augmented Business Process Automation for Client Acquisition

**Project type:** AI-assisted workflow automation case study  
**Folder:** `AI-Augmented Business Process Automation for Client Acquisition/`

The project documents two connected workflows for automating repetitive steps in Upwork-based client acquisition while keeping final proposal submission under human review.

### Workflow design

1. Extract relevant opportunities through Apify.
2. Apply consultant-specific qualification rules.
3. Create structured ClickUp tasks for qualified opportunities.
4. Select an appropriate consultant persona.
5. Generate a tailored proposal using Claude through the Anthropic API.
6. Store and route the draft for human review.

### Reported impact

- Manual effort reduced from approximately **20–25 minutes** to **under two minutes** per qualified opportunity
- More than **90% reduction in repetitive human effort**
- Proposal generation in approximately **25–60 seconds**
- Modular design supporting multiple consultant personas

### Skills demonstrated

`n8n` `Apify` `ClickUp` `Claude API` `JavaScript` `REST APIs` `Process Automation`

[Open the project folder](https://github.com/abdur-reh-man/Projects/tree/main/AI-Augmented%20Business%20Process%20Automation%20for%20Client%20Acquisition)

---

## 5. Cross-Country Statistical Modeling of COVID-19 Mortality

**Project type:** Cross-sectional statistical research  
**Folder:** `Cross-Country Statistical Modeling of COVID-19 Mortality/`

This project investigates why reported COVID-19 mortality rates differed across countries using demographic, economic, healthcare, governance, infrastructure, and pandemic-related indicators.

### Methodology

- Descriptive statistics and distribution analysis
- Simple and multivariable OLS regression
- Interaction terms
- Backward variable selection
- Variance Inflation Factor testing
- Residual and normality diagnostics

### Selected outcome

The lower-multicollinearity specification reported an **adjusted R² of 31.51%** and included critical-case rate, GDP per capita, government effectiveness, transport quality, population aged 65+, health expenditure, hospital beds, and an interaction between GDP and government effectiveness.

### Skills demonstrated

`R` `OLS Regression` `VIF` `Interaction Effects` `Residual Diagnostics` `Public-Health Analytics`

[Open the project folder](https://github.com/abdur-reh-man/Projects/tree/main/Cross-Country%20Statistical%20Modeling%20of%20COVID-19%20Mortality)

---

## 6. Econometric Modeling of Food Price Dynamics under Environmental and Macroeconomic Shocks

**Project type:** Econometric and data-engineering study  
**Folder:** `Econometric Modeling of Food Price Dynamics under Environmental and Macroeconomic Shocks/`

This project studies food-price behaviour under environmental and macroeconomic shocks by combining commodity prices with weather, fuel, exchange-rate, and geographic data.

### Analytical workflow

- Clean and standardise multiple source datasets
- Harmonise province, commodity, and time fields
- Construct a province–commodity panel
- Create lagged and shock-related variables
- Estimate and compare econometric specifications
- Interpret relationships between food prices and external pressures

### Skills demonstrated

`Python` `pandas` `statsmodels` `Jupyter` `Panel Data` `Econometrics` `Data Integration`

[Open the project folder](https://github.com/abdur-reh-man/Projects/tree/main/Econometric%20Modeling%20of%20Food%20Price%20Dynamics%20under%20Environmental%20and%20Macroeconomic%20Shocks)

---

## 7. Healthcare Workforce Optimization Using Integer Linear Programming

**Project type:** Operations-research and workforce-planning model  
**Folder:** `Healthcare Workforce Optimization using Integer Linear Programming/`

This project formulates nurse-allocation decisions as an integer linear programming problem and evaluates staffing plans under different operational conditions.

### Scenarios evaluated

- Normal workforce allocation
- Alternative staffing and demand assumptions
- Emergency demand
- Staff absenteeism

### Decision focus

The model balances coverage requirements, staffing constraints, feasibility, and operational cost while allowing managers to compare plans under changing conditions.

### Skills demonstrated

`Excel Solver` `Integer Linear Programming` `Sensitivity Analysis` `Scenario Planning` `Healthcare Operations`

[Open the project folder](https://github.com/abdur-reh-man/Projects/tree/main/Healthcare%20Workforce%20Optimization%20using%20Integer%20Linear%20Programming)

---

## 8. Quantitative Portfolio Construction and Risk-Adjusted Performance Analysis

**Project type:** Portfolio-management and financial-analytics study  
**Folder:** `Quantitative Portfolio Construction and Risk-Adjusted Performance Analysis/`

This project constructs and evaluates three PKR-denominated portfolios against the **KSE-30 Index**, using a starting fund size of **PKR 10 million** for each strategy.

### Portfolios compared

1. **Passive portfolio:** KSE-30 tracking approach
2. **Wild active portfolio:** unconstrained, Solver-supported active allocation
3. **Academic portfolio:** research-driven top-down and bottom-up selection

### Performance measures

- Arithmetic and geometric returns
- Standard deviation and semivariance
- Beta and alpha
- Sharpe, Sortino, and Treynor ratios
- Maximum and average drawdown
- Calmar, Sterling, and Martin ratios
- Ulcer Index

### Selected comparison

The unconstrained active portfolio reported a **Sharpe ratio of -1.39** and a **maximum drawdown of 21.2%**, while the research-driven academic portfolio delivered stronger absolute and risk-adjusted performance during the observed period.

### Skills demonstrated

`Excel Solver` `Portfolio Optimisation` `PSX Data` `Risk Analysis` `Benchmarking` `Financial Modelling`

[Open the project folder](https://github.com/abdur-reh-man/Projects/tree/main/Quantitative%20Portfolio%20Construction%20and%20Risk-Adjusted%20Performance%20Analysis%20)

---

## 9. ResiFit - NLP-Based Resume Optimisation and Job Recommendation Research

**Project type:** NLP, product, and pricing research  
**Folder:** `ResiFit NLP-Based Resume Optimization and Job Recommendation Platform/`

ResiFit is an analytical research pipeline designed to support an ATS-oriented resume-optimisation and job-recommendation product.

### Dataset and scope

- **164,050 job-description records**
- Eight role categories
- Job descriptions, ratings, resume data, sentiment, topics, product attributes, and pricing research

### Methods applied

- Text cleaning, tokenisation, stopword removal, and lemmatisation
- Word-frequency and word-cloud analysis
- NRC emotion analysis
- AFINN sentiment scoring
- Latent Dirichlet Allocation topic modelling
- Conjoint-style attribute analysis
- Nonlinear pricing-demand analysis

### Selected findings

The conjoint model reported **R² = 0.521**. Career advancement and leadership quality accounted for the largest estimated shares of relative attribute importance in the constructed analysis.

### Skills demonstrated

`Python` `R` `NLP` `LDA` `NRC` `AFINN` `Conjoint Analysis` `Pricing Analytics`

[Open the project folder](https://github.com/abdur-reh-man/Projects/tree/main/ResiFit%20NLP-Based%20Resume%20Optimization%20and%20Job%20Recommendation%20Platform%20)

---

## Technical Skills Demonstrated Across the Portfolio

### Business Intelligence and Data Visualisation

- Power BI
- Power Query
- DAX
- Excel dashboards and Solver
- Interactive reporting and KPI design

### Programming and Analytics

- Python
- R
- SQL
- pandas
- statsmodels
- Jupyter Notebook
- JavaScript
- PySpark, Snowflake, and Databricks
- Data modelling concepts

### Statistical and Quantitative Methods

- OLS regression
- Econometric modelling
- Multicollinearity and residual diagnostics
- Integer linear programming
- Portfolio optimisation
- Risk-adjusted performance analysis
- NLP, sentiment analysis, and topic modelling

### AI and Automation

- Agentic AI with LangGraph
- Retrieval-augmented generation (RAG) with Chroma
- Model Context Protocol (MCP)
- LLM APIs (OpenAI, Claude)
- n8n workflow automation
- Guardrails for PII and prompt injection

### Business and Product Applications

- Market intelligence
- Healthcare operations
- Workforce planning
- Financial analysis
- Product research and pricing
- AI-assisted workflow automation

---

## How to Explore the Repository

Each project folder contains the relevant combination of:

- a detailed project README;
- Power BI, Excel, R, Python, or notebook files;
- reports and presentations;
- source or sample datasets;
- dashboard images and analytical outputs; and
- instructions for reviewing or reproducing the work.

Start with the project folder that interests you, read its documentation, and then review the supporting analytical files.

---

## Repository and Data Notes

- Do not upload passwords, API keys, cookies, `.env` files, or confidential client information.
- Confirm that healthcare and other record-level datasets are synthetic, public, licensed, or fully de-identified before publishing them.
- Some reports and workbooks may be large. GitHub rejects individual files larger than 100 MB unless Git LFS is used.
- Statistical, healthcare, financial, and business findings are portfolio analyses and should not be treated as professional advice without independent validation.

---

## Author

**Abdur Rehman Ahmed**  
MS Business Analytics (AI Track) — Simon Business School, University of Rochester  
BSc (Hons.) Accounting and Finance — Lahore University of Management Sciences  
ACCA — 9 of 12 papers completed

- [LinkedIn](https://www.linkedin.com/in/abdur-rehman-ahmed/)
- [GitHub](https://github.com/abdur-reh-man)
- [Portfolio Website](https://abdur-reh-man.github.io/Abdur-Rehman-Portfolio/)

---

<p align="center">
  <strong>Thank you for exploring my analytics portfolio.</strong>
</p>
