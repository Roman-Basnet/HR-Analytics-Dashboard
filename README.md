# HR Employee Attrition & Analytics Project

## Overview
This project provides an end-to-end Exploratory Data Analysis (EDA) on HR employee attrition and compensation trends. Using the **IBM HR Analytics Employee Attrition Dataset**, the workflow spans data cleaning, statistical analysis with Python, database querying via SQL, interactive visualization in PowerBI, and data-driven insights to help HR teams identify factors contributing to workforce turnover.

---

## Tech Stack & Tools Used
* **Programming & Libraries:** Python (Pandas, NumPy, Matplotlib, Seaborn)
* **Database & Querying:** SQL (Data Modeling & Aggregation)
* **Visualization:** PowerBI (Interactive HR Dashboard & Theme Layouts)
* **Environment:** Jupyter Notebooks

---

## Repository Structure
```text
HR-Analytics-Dashboard/
├── data/
│   ├── WA_Fn-UseC_-HR-Employee-Attrition.csv   # Raw dataset
│   └── clean_hr_data.csv                       # Cleaned dataset for analysis
├── python/
│   ├── cleaning.ipynb                          # Data preprocessing pipeline
│   └── eda.ipynb                               # Exploratory Data Analysis & plots
├── sql/
│   └── HR-Analytics.sql                        # Table schemas and analytical SQL queries
├── powerbi/
│   └── HR_Analytics.pbix                       # PowerBI dashboard report
├── images/
│   ├── attrition.png                           # Attrition distribution plot
│   └── salary.png                              # Monthly income distribution plot
└── README.md                                   # Project documentation

## Data Preprocessing Pipeline
Raw Data Inspection: Audited null values, data types, and initial row/column dimensions.

Feature Dropping: Removed redundant or zero-variance columns (EmployeeCount, EmployeeNumber, Over18, StandardHours).

Data Transformation: Mapped target feature Attrition from string values (Yes/No) into binary integers (1/0).

Export: Exported the processed dataset as clean_hr_data.csv for downstream SQL querying, Python modeling, and PowerBI visuals.

## Key Findings & Insights
Overtime Impact: Employees working overtime experience significantly higher attrition rates compared to those without overtime.

Role & Department Vulnerability: Certain job roles (e.g., Sales Representatives, Laboratory Technicians) display higher attrition rates.

Compensation Patterns: Attrition is heavily concentrated among lower-to-middle monthly income brackets.