# ResiFit - NLP-Based Resume Optimisation and Job Recommendation Research

ResiFit is an end-to-end data and NLP research pipeline for understanding role-specific job language, comparing resumes with job-market expectations, identifying employer sentiment and topics, evaluating job attributes, and testing pricing for a proposed resume-optimisation product.

> This repository contains the analytical and product-research pipeline. It does not yet contain a deployable web application or production recommendation API.

## Product concept

The proposed platform helps job seekers improve resume relevance by learning from large-scale job descriptions and role-specific resume data. The research supports features such as:

- ATS-oriented keyword recommendations
- role-specific resume comparison
- job-description language insights
- sentiment and topic-based role profiling
- job recommendation and fit scoring
- product-feature prioritisation
- subscription-pricing analysis

## End-to-end pipeline

### 1. Data acquisition

- CareerBliss job-review and description scraping
- Kaggle resume dataset ingestion
- exploratory scraping notebooks for other platforms

### 2. Role filtering and data integration

Python scripts clean role labels, filter datasets, and perform inner joins between job descriptions, ratings, and resume records.

The final analysis covers eight role categories:

1. Business Analyst
2. DevOps Engineer
3. HR Executive
4. Operations Manager
5. PMO
6. Sales Associate
7. Software Developer
8. Web Designer

### 3. NLP preprocessing

- tokenisation
- lower-casing and text cleaning
- standard and custom stopword removal
- lemmatisation
- role-specific corpus construction

### 4. Job-language analysis

- word-frequency tables
- word clouds
- NRC emotion analysis
- AFINN sentiment scoring
- Latent Dirichlet Allocation topic modelling
- cross-role comparative analysis

### 5. Conjoint analysis

A linear conjoint-style model estimates how job attributes relate to overall ratings. Attributes include leadership quality, team collaboration, work environment, organisational support, compensation, career advancement, company culture, and autonomy.

### 6. Pricing analysis

Survey responses at five monthly price points are transformed into purchase likelihoods and fitted with a nonlinear logistic demand curve. Expected annual revenue is estimated under an assumed base of 250 customers.

## Dataset scale

The combined analysis contains **164,050 job-description records** across 17 fields.

| Role | Records |
|---|---:|
| Software Developer | 47,880 |
| Sales Associate | 42,880 |
| HR Executive | 30,360 |
| PMO | 13,500 |
| DevOps Engineer | 11,550 |
| Operations Manager | 8,240 |
| Web Designer | 6,952 |
| Business Analyst | 2,688 |

## NLP findings

- Technical roles emphasise hard skills, tools, deployment, infrastructure, and engineering language, with less emotional wording.
- Sales roles contain the broadest emotional range and strongly emphasise customers, products, service, and revenue generation.
- HR descriptions combine process terminology with trust, anticipation, and human-centred language.
- Operations and PMO descriptions emphasise process, organisation, administration, accuracy, and coordination.
- Business Analyst language frequently connects business processes, products, clients, and stakeholder-facing responsibilities.
- LDA was configured to identify up to five role-specific topics from each document-term matrix.

## Conjoint-analysis findings

The main model reported:

- **R² = 0.521**
- **Adjusted R² = 0.5209**
- more than 112,000 complete observations after missing-value removal

Estimated relative attribute importance:

| Attribute | Relative importance |
|---|---:|
| Career Advancement | **53.5%** |
| Leadership Quality | **28.4%** |
| Compensation & Perks | **6.36%** |
| Organisational Support | **5.63%** |
| Company Culture Fit | **3.53%** |
| Team Collaboration | **2.59%** |

The model suggests that career growth and leadership quality dominate the observed variation in overall ratings within the constructed dataset.

## Pricing findings

Average transformed purchase likelihood declined sharply with price:

| Monthly price | Estimated likelihood |
|---|---:|
| US$2.99 | 83.64% |
| US$3.99 | 53.51% |
| US$5.99 | 29.87% |
| US$6.99 | 12.73% |
| US$8.99 | 4.42% |

Within the tested range and model assumptions, the lower price point of **US$2.99** generated the highest estimated revenue. This result depends on the likelihood transformation, customer-count assumption, and limited price grid, so it should be validated using real conversion data.

## Repository structure

```text
.
├── analysis.html
├── (1) Project scraping NPD/
├── (2) Merging, Inner join, Merge by roles/
├── (3) CustomStopWordsDictionary/
├── (4) WordClouds,NRC_AFINN SentimentAnalysis,TopicModelling,ComparitiveAnalysis/
├── (5) Conjoint analysis/
└── (6) Pricing/
```

## Key files

| File or folder | Description |
|---|---|
| [`analysis.html`](analysis.html) | Main rendered job-segmentation analysis |
| [`(1) Project scraping NPD`](<(1) Project scraping NPD>) | Web-scraping notebooks and source datasets |
| [`(2) Merging, Inner join, Merge by roles`](<(2) Merging, Inner join, Merge by roles>) | Python filtering, merging, and role-level datasets |
| [`(3) CustomStopWordsDictionary`](<(3) CustomStopWordsDictionary>) | Custom stopwords and role-segmentation scripts |
| [`(4) WordClouds,NRC_AFINN SentimentAnalysis,TopicModelling,ComparitiveAnalysis`](<(4) WordClouds,NRC_AFINN SentimentAnalysis,TopicModelling,ComparitiveAnalysis>) | R Markdown, HTML analysis, sentiment, word clouds, and LDA |
| [`(5) Conjoint analysis`](<(5) Conjoint analysis>) | Conjoint model and rendered output |
| [`(6) Pricing`](<(6) Pricing>) | Pricing survey, nonlinear demand fit, and expected-revenue analysis |

## Running the project

### Python environment

```bash
python -m venv .venv
source .venv/bin/activate          # Windows: .venv\Scripts\activate
pip install pandas openpyxl jupyter selenium beautifulsoup4
```

> The historical scripts use pandas to read and write Excel files. Ensure the working directory matches the relevant subfolder before running each script.

### R environment

Install the packages used across the text, conjoint, and pricing analyses:

```r
install.packages(c(
  "readxl", "dplyr", "tidytext", "textdata", "wordcloud", "tidyr",
  "ggplot2", "topicmodels", "tm", "scales", "forcats", "textstem",
  "stringr", "RColorBrewer", "knitr", "NLP", "broom", "minpack.lm"
))
```

Recommended sequence:

1. Review or rerun the scraping notebooks.
2. Run role-filtering and merge scripts.
3. Generate `Combined_AllRoles.xlsx`.
4. Render the R Markdown NLP analysis.
5. Run the conjoint model.
6. Run the pricing model.

## GitHub and data notes

- Several Excel and HTML outputs are large but remain below GitHub's 100 MB single-file limit.
- The original archive contained a local `.env` file; it has been removed from this GitHub-ready package.
- Never commit scraping credentials, session cookies, API keys, or private platform data.
- Verify that scraped and third-party datasets may be redistributed under their source terms.
- Consider Git LFS or release assets if the repository grows substantially.

## Limitations

- Inner joins on role labels can create repeated combinations and may inflate the analytical row count.
- Sentiment lexicons are context-insensitive and can misclassify domain-specific language.
- LDA topic labels require human interpretation.
- The pricing model is based on transformed survey intent rather than observed purchases.
- The current project does not implement ATS scoring, resume generation, or recommendation serving as production software.
- Source-platform changes can break web scrapers.

## Future development

- Build a deduplicated document-level training dataset.
- Create a transparent ATS similarity score using TF-IDF or embeddings.
- Add explainable keyword-gap recommendations.
- Train and validate role classification and recommendation models.
- Build an API and web interface with privacy-preserving resume uploads.
- Validate pricing with experiments and real conversion data.

## Author

**Abdur Rehman Ahmed**  
[LinkedIn](https://www.linkedin.com/in/abdur-rehman-ahmed/) | [GitHub](https://github.com/abdur-reh-man)
