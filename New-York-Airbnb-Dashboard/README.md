# New York Airbnb Market Intelligence Dashboard

<p align="center">
  <strong>A four-page Power BI analysis of Airbnb pricing, listing supply, host performance, availability, and guest-review patterns across New York City, Albany, and Rochester.</strong>
</p>

<p align="center">
  <a href="https://app.powerbi.com/">Power BI</a> •
  <a href="http://insideairbnb.com/get-the-data/">Inside Airbnb Data</a> •
  <a href="https://github.com/abdur-reh-man">GitHub Profile</a> •
  <a href="https://www.linkedin.com/in/abdur-rehman-ahmed/">LinkedIn</a>
</p>

---

## Executive Summary

This project transforms multiple New York Airbnb datasets into an interactive market-intelligence dashboard. Instead of looking only at raw listing counts, the report connects **property characteristics, pricing, availability, host activity, neighbourhood concentration, ratings, and review behaviour** across three New York markets:

- New York City
- Albany
- Rochester

The dashboard is designed to help a user move from a high-level market view to location, host, and property-level analysis through four connected report pages: **Home, Locale, Residence, and Insights**.

## What This Version Adds

This README has been redesigned as a portfolio case study rather than a general dataset description. It now adds:

- A clear business purpose and target users
- A reproducible explanation of the folder-based data pipeline
- A page-by-page dashboard guide
- Documentation of derived variables and DAX measures
- Decision-use cases for hosts, travellers, and market analysts
- Limitations and practical next steps for extending the report

The most distinctive feature of the project is its **multi-city New York scope**. Combining New York City, Albany, and Rochester makes it possible to compare a highly concentrated metropolitan market with smaller regional markets inside one analytical model.

---

## Business Questions

The dashboard was built to answer questions such as:

1. How do room type and property type influence Airbnb prices?
2. Does the number of bedrooms have a visible relationship with price and rating?
3. Which neighbourhoods combine strong ratings, review activity, availability, and listing concentration?
4. Which hosts operate the largest portfolios or receive the strongest ratings?
5. How are listings distributed across room types and house types?
6. Where are availability constraints or market-supply concentrations most visible?

## Dataset

The project combines listings, neighbourhood, and review files for three New York locations from **Inside Airbnb**.

**Source:** [Inside Airbnb — Get the Data](http://insideairbnb.com/get-the-data/)

### Geographic Coverage

| Market | Core files used |
|---|---|
| Albany | Listings, neighbourhoods, reviews |
| New York City | Listings, neighbourhoods, reviews |
| Rochester | Listings, neighbourhoods, reviews |

> The repository contains a `.pbit` Power BI template rather than the original source datasets. Download the required CSV files from Inside Airbnb and update the folder path in Power Query when opening the template.

---

## Data Preparation

The Power Query workflow performs the following steps:

1. Imports all city-level CSV files from a folder source.
2. Promotes headers and assigns appropriate data types.
3. Combines the Albany, New York City, and Rochester tables.
4. Removes duplicate records and empty values.
5. Removes the largely empty licence field.
6. Parses listing-name text to derive additional analytical fields, including:
   - Rating
   - Bedrooms
   - Beds
   - Baths
   - House type
7. Standardises inconsistent location labels such as Brooklyn, Bronx, Queens, Flushing, and Long Island City.
8. Connects the combined listings table to review, neighbourhood, and date-related structures.

### Core Model Tables

- `listings`
- `reviews`
- `neighbourhood`

### DAX Measures

```DAX
Average Availability =
AVERAGE('listings'[availability_365])
```

```DAX
Total Listings ID =
CALCULATE(
    COUNTROWS(listings),
    ALLEXCEPT(listings, listings[host_name])
)
```

---

## Dashboard Walkthrough

### 1. Home

Provides an overview of the market through:

- House-type distribution
- Room-type distribution
- Relationship between bedrooms and price
- Filters for host, room type, rating, and year

![Home dashboard](https://github.com/karlyndiary/New-York-AirBnB-Dashboard/assets/116041695/f02a5410-2598-4489-8de3-a062c72a2a13)

### 2. Locale

Focuses on geographical supply and performance:

- Top neighbourhoods by price and rating
- Availability across neighbourhoods
- Listing concentration by host

![Locale dashboard](https://github.com/karlyndiary/New-York-AirBnB-Dashboard/assets/116041695/e8e0eed9-e8c0-483f-9b6b-7d11a96bf9d9)

### 3. Residence

Examines host and listing activity:

- Top-rated hosts
- Neighbourhoods with the highest listing counts
- Relationship between reviews and ratings

![Residence dashboard](https://github.com/karlyndiary/New-York-AirBnB-Dashboard/assets/116041695/18cd8028-2191-46de-a41d-f584c9857408)

### 4. Insights

Connects property features to market outcomes:

- Neighbourhoods with strong average review activity
- Rating by bedroom count
- Relationship between house type and price

![Insights dashboard](https://github.com/karlyndiary/New-York-AirBnB-Dashboard/assets/116041695/6295d9a8-7852-48f1-9a6b-0d46a1b08fa2)

---

## Data Model

![Airbnb data model](https://github.com/karlyndiary/Airbnb-Tableau-Dashboard/assets/116041695/98fba150-dd43-4057-b950-d93ec33ec8ad)

The model consolidates the three city-level sources into a reusable analytical layer. Listings provide the main descriptive and pricing attributes, while reviews and neighbourhood tables support time and location analysis.

---

## Decision Use Cases

### For Hosts

- Benchmark property positioning against room and house types.
- Identify neighbourhoods with strong review activity or limited availability.
- Compare portfolio size and rating performance with other hosts.

### For Travellers

- Compare neighbourhoods based on price, ratings, room type, and availability.
- Understand the trade-off between property size and nightly price.

### For Analysts and Market Researchers

- Explore supply concentration across three different New York markets.
- Evaluate whether rating, reviews, bedrooms, and property type move together.
- Identify opportunities for deeper forecasting or geographic analysis.

---

## Tools and Skills Demonstrated

- Microsoft Power BI
- Power Query and M transformations
- DAX measures
- Folder-based data ingestion
- Data cleaning and category standardisation
- Relationship modelling
- Interactive filters and page navigation
- Market and pricing analysis
- Dashboard storytelling

## Repository Structure

```text
New-York-AirBnB-Dashboard-main/
├── New York Data Analysis Airbnb.pbit
└── README.md
```

## How to Use the Project

1. Install Microsoft Power BI Desktop.
2. Download the required Albany, New York City, and Rochester files from Inside Airbnb.
3. Place the CSV files in one local folder.
4. Open `New York Data Analysis Airbnb.pbit`.
5. In Power Query, update the folder source to your local dataset folder.
6. Apply changes and refresh the report.
7. Use the page-navigation buttons and slicers to explore the dashboard.

## Limitations

- Airbnb listings and prices change frequently, so results represent the selected data-extraction period.
- The model relies on text parsing from listing names; inconsistent naming can create missing or imperfect derived fields.
- Average price may be affected by extreme or unusual listings.
- The report is descriptive and does not establish causal relationships.
- Geographic comparisons should consider the major size difference between New York City, Albany, and Rochester.

## Future Enhancements

- Add median price and outlier-resistant price metrics.
- Introduce map visuals using latitude and longitude.
- Compare market performance over multiple extraction dates.
- Add occupancy or revenue proxies where reliable data are available.
- Build host and neighbourhood ranking measures that respond dynamically to filters.
- Add tooltips explaining market context for each city.

---

## Author

**Abdur Rehman Ahmed**  
Analytics, finance, and business intelligence portfolio

- [GitHub](https://github.com/abdur-reh-man)
- [LinkedIn](https://www.linkedin.com/in/abdur-rehman-ahmed/)
- [Portfolio](https://abdur-reh-man.github.io/Abdur-Rehman-Portfolio/)
