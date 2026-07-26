# Healthcare Workforce Optimization Using Integer Linear Programming

An Excel Solver-based integer linear programming project that allocates nurses across hospital wards and shifts to maximise the number of patients that can be served under normal operations, absenteeism, and emergency scenarios.

## Problem statement

Jinnah Hospital must allocate a limited nursing workforce across wards with different patient-handling capacities, staffing requirements, and qualification constraints. Poor allocation can reduce coverage, increase burnout, and weaken emergency preparedness.

## Objective

Maximise total patients served by deciding how many nurses should be assigned to each ward during the day and night shifts while respecting staffing and operational constraints.

## Model design

### Decision variables

The workbook contains integer decision variables for nurse allocation across **13 wards** in two shift groups:

- day / combined morning-evening shift variables (`x1` to `x13`)
- night-shift variables (`y1` to `y13`)

Wards include General Medicine, ICU, Neuro, Paediatrics, Urology, Gynaecology, ENT, Pulmonology, General Surgery, Orthopaedics, Eye Surgery, Cardiology, and Dialysis.

### Objective function

The model maximises the sum of:

```text
nurses assigned to each ward × patients handled per nurse in that ward/shift
```

### Main constraints

- total nurses available by shift
- integer and non-negative nurse allocations
- nurses cannot work consecutive shifts
- ward-specific maximum allocation limits
- minimum qualified-nurse coverage in selected wards
- maximum share of the workforce assigned to one ward
- revised patient-to-nurse ratios and staffing requirements during emergencies
- 10% workforce reduction in absenteeism scenarios

## Scenario analysis

| Scenario | Maximum patients served |
|---|---:|
| Baseline operations | **938** |
| Baseline with 10% absenteeism | **806** |
| Natural-disaster emergency | **962** |
| Emergency with 10% absenteeism | **802** |

### Interpretation

- Emergency reallocation increases theoretical capacity to 962 when the full workforce is available.
- A 10% absence rate reduces baseline capacity by 132 patients.
- Emergency conditions combined with absenteeism produce the weakest result, even though some ward constraints are relaxed.
- Staffing availability is therefore more important than reallocation flexibility during a surge.

## Sensitivity and management insights

The accompanying Solver reports indicate that:

- additional nurses in both shifts can improve the objective value
- technology and process improvements that raise patients handled per nurse can reduce staffing pressure
- absenteeism controls become especially important during emergencies
- qualified staff coverage must be protected in specialist wards

Sensitivity analysis for an integer model has limitations; the project notes that integrality had to be relaxed for some sensitivity outputs.

## Data sources

- Primary interview with a hospital head nurse
- Secondary research on nurse-to-patient ratios and natural-disaster hospital demand
- Operational assumptions documented in the report and workbook

## Repository contents

| File | Description |
|---|---|
| [`IMS FInal Project Group 4.xlsx`](<IMS FInal Project Group 4.xlsx>) | Excel model, Solver decision variables, constraints, four scenarios, answer reports, and sensitivity reports |
| [`IMS Report.pdf`](<IMS Report.pdf>) | Project presentation/report covering the problem, assumptions, results, limitations, and recommendations |

## Workbook guide

Important worksheets include:

- `Baseline`
- `Baseline + Absent nurses`
- `Emergency, no absentees`
- `Emergency + absentees`
- corresponding Answer and Sensitivity Report sheets

## How to use the model

1. Open the workbook in Microsoft Excel.
2. Enable the **Solver Add-in**.
3. Select one of the four scenario worksheets.
4. Confirm the objective cell is set to maximise total patients served.
5. Use the day and night allocation cells as decision variables.
6. Apply the listed ward, shift, availability, and integrality constraints.
7. Solve using **Simplex LP** with integer constraints enabled.

> Solver settings are stored in the workbook only when supported by the Excel version. Review the formulas and constraints before re-solving.

## Limitations

- Primary data were based largely on interviews and operational observation.
- No formal hospital staffing database was available.
- Patient severity and changing clinical acuity are not modelled.
- Nurses are represented as largely interchangeable except for selected qualification constraints.
- The model is static and does not capture hourly arrivals or multi-day fatigue.
- Integer-program sensitivity analysis is inherently limited.

## Recommended extensions

- Add hourly patient arrivals and service-time distributions.
- Model nurse skills and ward qualifications explicitly.
- Include legal working-hour and rest constraints.
- Add fairness and workload-balancing objectives.
- Build a rolling multi-day scheduling model.
- Compare deterministic ILP results with stochastic emergency-demand scenarios.

## Author

**Abdur Rehman Ahmed**  
[LinkedIn](https://www.linkedin.com/in/abdur-rehman-ahmed/) | [GitHub](https://github.com/abdur-reh-man)
