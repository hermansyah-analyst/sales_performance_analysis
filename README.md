# SALES PERFORMANCE ANALYSIS

<img width="1321" height="742" alt="dashboard netcomm" src="https://github.com/user-attachments/assets/e5d9016b-5902-4e5c-9cbc-e2e4fb007ba1" />


## Project Overview

Sales Performance Analysis is an end-to-end reporting and analytics project developed 
to help management monitor sales performance across multiple regions.
The project started from a manual Excel report and was gradually improved 
into a more structured and automated workflow using SQL, Python, Google Sheets, Power BI.

> This repository contains a rebuilt version of the project using anonymized data (branch, supervisor, and sales names are replaced with codes) and a Power BI dashboard.
> The production dashboard at work runs on Looker Studio.

## Situation

The company needed a centralized reporting system to combine sales information from multiple regions into one management report.
At that time, the company had 5 regions, and each region provided its own data, and no standard reporting system existed.

I started by building the reporting structure from scratch, deciding what information to show and how to prepare the data based on management needs.

The first version of the report was built using Excel. I cleaned the raw data, created summary tables, and designed a master report 
containing sales performance and revenue.

As the business grew, the number of regions increased from 5 to 15 regions, with more than 500 salespeople. The increasing amount of data made 
the manual Excel process less efficient and created a higher risk of errors.

---

## Task

My responsibility was to develop a reporting system that could:

* Combine data from multiple regions into one centralized report
* Create a consistent reporting format across regions
* Reduce repetitive manual work
* Provide management with easier access to sales information
* Build a reporting process that could support business growth

---

## Action

### 1. Building the Initial Reporting System Using Excel

I started by creating the first reporting system using Excel.

The process included:
* Cleaning raw data
* Creating standardized summary tables
* Building a master report structure

I used Excel tools such as:
* Pivot Table
* SUMIFS
* COUNTIFS
* VLOOKUP

### 2. Moving Data Processing to SQL

With no database server available, I built the process locally with MySQL and DBeaver.
I created a structured data flow:
```
Raw Data -> Cleaning Process -> Reporting Ready Data -> Summary Master
```
By moving the data processing logic into SQL:
* Data cleaning became more consistent
* Summary tables could be generated more efficiently
* Manual copy-paste work was reduced

The reporting process became faster and more reliable.

---

### 3. Developing Online Reporting with Google Sheets and BI Dashboard

I moved the reporting layer to Google Sheets so reports could be accessed and shared without local Excel files. 
As management needed a faster overview, I built interactive dashboards, first in Power BI and then in Looker Studio, which was more cost-efficient for sharing.

The final dashboard workflow became:
```
SQL Processing -> Google Sheets -> BI Dashboard 
```

### 4. Automating Reporting Process Using Python

Although the reporting system was already improved, there was still a manual step: transferring processed data from SQL into Google Sheets.

To reduce repetitive work and minimize copy-paste errors, I developed a Python automation process.

Python was used to:

* Process the output from SQL
* Automatically update Google Sheets
* Reduce manual reporting activities

The final workflow became:
```
Import Raw Data -> Execute SQL Process -> Python Automation to Google Sheet -> Refresh BI Dashboard
```
---

## Result

The reporting process was transformed from a manual reporting workflow into an automated analytics system.

Key improvements:

* Reduced reporting preparation time from approximately **6 hours to less than 30 minutes**.
* Scaled reporting capability from **5 regions to 15 regions** and supported **500+ salespeople**.
* Automated data preparation and reporting flow, reducing manual copy-paste processes and potential human errors.
* Enabled online dashboard access for multiple management levels, from **CEO, VP, Manager, to Supervisor**.

Final workflow:
```
**Import Raw Data → Execute SQL → Automated Update the Google Sheet → Refresh BI Dashboard**
```

## Tools

* **Excel** — Initial data cleaning, summary, and reporting
* **MySQL** — Data cleaning, transformation, and reporting
* **DBeaver** — Local database and SQL environment
* **Python** — Reporting automation to Google Sheet
* **Google Sheets** — Online reporting and data source
* **Power BI** — Interactive dashboard development
* **Looker Studio** — The Other Interactive dashboard used at work

**Key findings**

- One branch (BR15) contributes 61% of 36,156 active orders; the top 3 branches reach 80%.
- Orders peaked at 4,168 in April, fell 52% by August, and have been stable at ~2.5K a month since.
- The top supervisor (SPV004) delivers 4,034 orders, 69% above the runner-up.
- Total revenue is Rp6.98B, about Rp193K per active order. (December is month-to-date.)




