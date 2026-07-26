# Hospital Emergency Room Capacity & Constraints Dashboard

<p align="center">
  <img src="images/hospital-icon.png" alt="Hospital dashboard icon" width="120">
</p>

<p align="center">
  <strong>An interactive Power BI dashboard for monitoring emergency-room demand, waiting-time performance, referrals, admissions, satisfaction, and patient demographics.</strong>
</p>

<p align="center">
  <a href="https://app.powerbi.com/">Power BI</a> •
  <a href="https://github.com/abdur-reh-man">GitHub Profile</a> •
  <a href="https://www.linkedin.com/in/abdur-rehman-ahmed/">LinkedIn</a>
</p>

---

## Executive Summary

Emergency departments operate under continuous capacity constraints: unpredictable arrivals, limited staff, waiting-time targets, referral demand, and the need to maintain patient satisfaction. This project converts **9,216 emergency-room records** into a five-page Power BI report that supports both operational monitoring and detailed patient-level investigation.

The dashboard tracks patient volume, average waiting time, referrals, satisfaction, admission status, age, gender, race, arrival patterns, and compliance with a 30-minute service target.

## Business Problem

Hospital leaders need a clear view of when demand is highest, where delays occur, which departments receive the most referrals, and whether patients are being seen within an acceptable time. Raw transaction-level records make these patterns difficult to identify without a structured analytical model.

This dashboard addresses that problem by creating a central decision-support view for:

- Emergency-room managers
- Operations and capacity-planning teams
- Clinical administration
- Patient-experience teams
- Workforce and scheduling analysts

---

## Dataset Overview

| Attribute | Value |
|---|---:|
| Records | 9,216 |
| Unique patient IDs | 9,216 |
| Date range | 1 April 2023 – 30 October 2024 |
| Source file | `Hospital ER_Data.csv` |
| Raw columns | 12 |
| Average waiting time | 35.3 minutes |
| Waiting-time range | 10–60 minutes |
| Satisfaction responses | 2,517 |
| Average satisfaction score | 4.99 / 10 |

### Main Fields

- Patient ID and admission date
- Patient gender, age, and race
- Department referral
- Admission status
- Patient satisfaction score
- Patient waiting time

### Derived Analytical Fields

The report uses calculated or transformed fields for:

- Year and month
- Day name and hour
- Age group
- Wait-time interval
- Wait-time target status
- Patient full name
- Admission-status reporting

---

## Dashboard Pages

### 1. Home Page

A landing page that introduces the report and provides navigation to the analytical views.

### 2. Monthly View

Supports month-level operational monitoring with KPIs and visual breakdowns for:

- Number of patients
- Number of referred patients
- Average waiting time
- Patient satisfaction score
- Admission status
- Department referrals
- Age groups
- Race distribution
- Patients seen within 30 minutes
- Gender distribution
- Patient activity by day and hour

### 3. Consolidated View

Provides the same operational measures across a selectable date range, allowing users to assess longer-term performance rather than a single month.

### 4. Patient Details

Offers a searchable transaction-level table containing patient identifiers, demographics, admission information, waiting time, referrals, and admission status.

### 5. Key Takeaways

Summarises the main operational findings and converts dashboard patterns into staffing, workflow, and patient-experience considerations.

---

## Core KPIs

The Power BI model includes measures and indicators for:

- Total number of patients
- Number of patients referred
- Average patient waiting time
- Average patient satisfaction score
- Admission-status distribution
- Percentage of patients seen within 30 minutes
- Patient volume by day and hour
- Patient demographics and referral destination

## Verified Findings from the Included Dataset

### Waiting-Time Performance

- Average waiting time is **35.3 minutes**.
- **3,749 patients (40.7%)** were seen within 30 minutes.
- **5,467 patients (59.3%)** exceeded the 30-minute threshold.

This makes waiting-time performance the clearest operational constraint highlighted by the project.

### Admissions

- **4,612 patients** were admitted.
- **4,604 patients** were not admitted.

The near-even split indicates that the emergency room handles a balanced mix of patients requiring further treatment and patients discharged after assessment.

### Referrals

- **5,400 patients** had no department referral.
- **3,816 patients (41.4%)** were referred.
- The leading referral destinations were:
  - General Practice: **1,840**
  - Orthopedics: **995**
  - Physiotherapy: **276**
  - Cardiology: **248**

### Demand Patterns

The highest-volume days were:

1. Saturday — **1,377 patients**
2. Thursday — **1,332 patients**
3. Sunday — **1,318 patients**

The busiest recorded hours included:

- 11:00 PM — **436 patients**
- 7:00 AM — **415 patients**
- 1:00 PM — **410 patients**
- 12:00 AM — **406 patients**
- 11:00 AM — **403 patients**

### Patient Demographics

- The largest age group was **30–39 years (1,200 patients)**.
- This was followed by **20–29 years (1,188 patients)**.
- The largest recorded race categories were White, African American, Two or More Races, and Asian.

### Satisfaction

- The average satisfaction score among available responses was **4.99 out of 10**.
- Satisfaction data were available for **2,517 records**, approximately **27.3%** of the dataset.

The response coverage should be considered when interpreting the overall satisfaction score.

---

## Operational Recommendations

1. **Align staffing with demand peaks.** Review coverage around 11:00 PM, 7:00 AM, 1:00 PM, midnight, and 11:00 AM.
2. **Investigate the 30-minute target gap.** Nearly six in ten visits exceed the threshold, suggesting a need to review triage, handoffs, and bed or clinician availability.
3. **Plan referral capacity.** General Practice and Orthopedics account for most referrals and may require dedicated coordination during high-volume periods.
4. **Improve satisfaction measurement.** Increasing survey coverage would make the patient-experience KPI more representative.
5. **Use monthly and consolidated views together.** Monthly monitoring can detect recent changes, while the consolidated view provides context and prevents overreacting to one period.

---

## Tools and Skills Demonstrated

- Microsoft Power BI
- Power Query data preparation
- DAX measures and KPI design
- Date and time analysis
- Capacity and constraint analysis
- Patient-flow segmentation
- Interactive slicers and navigation
- Operational dashboard storytelling
- Transaction-level drill-down

## Repository Structure

```text
Hospital Emergencies Constraint Dashboard/
├── Hospital ER_Data.csv
├── Hostel Emergencies constraint Dashboard.pbix
├── images/
│   └── hospital-icon.png
└── README.md
```

> The `.pbix` filename is retained exactly as supplied so existing references do not break. It can be renamed later to `Hospital Emergency Room Capacity Dashboard.pbix` for a cleaner repository.

## How to Use the Project

1. Install Microsoft Power BI Desktop.
2. Download or clone this repository.
3. Open `Hostel Emergencies constraint Dashboard.pbix`.
4. When prompted, point the data source to `Hospital ER_Data.csv`.
5. Refresh the model.
6. Use the page navigator and date filters to explore monthly, consolidated, and patient-level views.

## Data Privacy Note

The CSV contains patient-style identifiers and name fields. Before publishing the repository publicly, confirm that the dataset is synthetic, publicly licensed, or fully de-identified. Do not publish real protected health information or personally identifiable patient data.

## Limitations

- Satisfaction scores are missing for many records, so the average reflects respondents rather than every patient.
- The dataset does not include staffing levels, clinical severity, bed occupancy, or treatment duration.
- Waiting-time patterns are descriptive and do not identify the causal source of delays.
- Patient IDs are unique in the supplied file, so the model does not measure repeat visits over time.
- A 30-minute threshold is used as an analytical target; organisational targets may differ.

## Future Enhancements

- Add staffing and shift schedules to compare capacity with arrivals.
- Add triage acuity and treatment duration.
- Build wait-time percentiles in addition to the average.
- Add forecasting for hourly and daily demand.
- Introduce drill-through pages for department-specific performance.
- Add a data-quality page showing missing values and survey-response coverage.
- Export dashboard screenshots into an `images/` folder for GitHub preview.

---

## Author

**Abdur Rehman Ahmed**  
Analytics, finance, and business intelligence portfolio

- [GitHub](https://github.com/abdur-reh-man)
- [LinkedIn](https://www.linkedin.com/in/abdur-rehman-ahmed/)
- [Portfolio](https://abdur-reh-man.github.io/Abdur-Rehman-Portfolio/)
