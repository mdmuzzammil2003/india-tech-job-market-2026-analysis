# India Tech Job Market 2026 — End-to-End Data Analysis

End-to-end analysis of **23,197 Indian tech job postings** (Naukri 2026 dataset), covering data cleaning in Excel, business querying in MySQL, statistical validation in Python, and a 3-page Power BI dashboard.

## Dashboard Preview
![Market Overview](PowerBi/screenshots/page1_market_overview.png)
![Salary Insights](PowerBi/screenshots/page2_salary_insights.png)
![Data Quality & Hygiene](PowerBi/screenshots/page3_quality_unpaid.png)

## Tech Stack
- **Excel:** Formatting, data audit, table conversion, cleaning log
- **MySQL / Workbench:** Window functions, aggregations, outlier detection, crosstabs
- **Python:** pandas, numpy, matplotlib, seaborn, SciPy (ANOVA, Welch's t-test, Chi-square)
- **Power BI:** 3-page interactive dashboard, DAX measures, Page Navigator, slicers

## Dataset Overview
- **Rows:** 23,201 raw → **23,197 cleaned**
- **Columns:** 33
- **Salary disclosed:** 2,682 (~11.6% of postings; 1–100 LPA range used for salary analysis)
- **Source:** Indian Tech Job Market 2026 (Naukri scraped dataset)

## Data Cleaning Decisions
| Step | Issue | Action | Count |
|---|---|---|---|
| 1 | Missing `company_name` (`-`, `Not Available`) | Deleted rows | 4 |
| 2 | Placeholder `"Not Available"` / `"N/A"` in `skills_required` | Blanked to NULL | 547 |
| 3 | Placeholder in `job_description` | Blanked to NULL | 404 |
| 4 | `"No Fixed Duration"` / `"Not Disclosed"` in `experience_raw` | Blanked to NULL | 235 |
| 5 | Date-range text ("1 jun to 30 jun") misparsed as 1–30 yrs experience | Blanked numeric fields | 138 |
| 6 | Monthly format salaries ("20000/month") | Converted to LPA (×12/100,000) | ~35 |
| 7 | Extreme outlier: 950 LPA Senior BA (Zyoin) | Excluded salary analysis (>100 LPA) | 1 |
| 8 | `"Unpaid"` in `salary_raw` | Added `is_unpaid` flag, kept rows | 306 flagged |

## Key Findings
1. **Role Demand:** Data Scientist (6,454), Data Analyst (4,727), and Business Analyst (4,505) lead total postings.
2. **Hiring Hubs:** Mumbai (3,276), Bangalore (2,830), Chennai (2,665), Pune (2,606), and Noida (2,583) account for ~50% of all postings.
3. **Experience Salary Ladder:** Median salary scales sharply: Fresher 4.5 → Junior 5.5 → Mid 14.0 → Senior 20.1 → Lead 26.5 LPA.
4. **Entry-Level Skew:** Fresher mean (10.1 LPA) is more than 2× median (4.5 LPA)—most entry roles pay ~4–6 LPA, while rare product roles pull the average up.
5. **Role Pay Gap:** Data Engineer (~17.6 LPA) and Data Scientist (~17.5 LPA) lead median pay; Data Analyst is lowest (~9.9 LPA).
6. **Hybrid Premium:** Hybrid roles pay higher than On-site within **every** experience tier (e.g., Mid: 18.7 vs 13.3 LPA).
7. **Unpaid Concentration:** Unpaid roles are heavily concentrated in Data Analyst (113), followed by ML Engineer (66) and Data Scientist (64).
8. **Company Size:** Large companies (16.9 LPA) and Startups (15.6 LPA) pay similarly; Mid-size sample (N=8) too small to conclude.
9. **Mass Hiring (Last 30 Days):** TCS (654), Accenture (438), EY (340), Infosys (209), Capgemini (195).

## Statistical Validation (Python)
| Test | Question | Result | Conclusion |
|---|---|---|---|
| **ANOVA** | Does salary differ across experience tiers? | F = 270.46, p < 0.0001 | Reject null — experience strongly drives pay |
| **Welch's t-test (overall)** | Hybrid vs On-site salary difference? | t = 16.85, p < 0.0001 | Significant difference |
| **Welch's t-test (Mid tier)** | Hybrid vs On-site within same experience? | t = 12.58, p = 4.15e-32 | Hybrid premium persists after controlling for experience |
| **Chi-square** | Is role category independent of work mode? | χ² = 85.46, p < 0.0001 | Work mode depends on role category |

## Project Structure

india-tech-job-market-2026-analysis/
├── Data/
│ └── indian_tech_jobs_2026_raw.csv
├── Excel/
│ └── cleaning_log.xlsx
├── SQL/
│ ├── analysis_queries.sql
│ ├── jobs_full_cleaned.csv
│ └── salary_filtered.csv
├── notebooks/
│ └── eda_statistical_analysis.ipynb
├── PowerBi/
│ ├── india_job_market_dashboard.pbix
│ ├── jobs_full_cleaned.csv
│ ├── salary_filtered.csv
│ └── screenshots/
│ ├── page1_market_overview.png
│ ├── page2_salary_insights.png
│ └── page3_quality_unpaid.png
└── README.md


## How to Reproduce
1. Load `sql/jobs_full_cleaned.csv` into MySQL (`Job_market_project.jobs_data`).
2. Run queries in `sql/analysis_queries.sql`.
3. Open `notebooks/eda_statistical_analysis.ipynb` for Python tests/charts.
4. Open `powerbi/india_job_market_dashboard.pbix` in Power BI Desktop.
