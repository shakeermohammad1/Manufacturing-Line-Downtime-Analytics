# Manufacturing-Line-Downtime-Analytics
End-to-end Manufacturing Line Downtime &amp; Bottleneck Root-Cause Analytics using Python (Pandas), MySQL, and Power BI.
# Manufacturing Line Downtime & Bottleneck Root-Cause Analytics

An end-to-end data analytics project transforming shift-level assembly line logs into actionable reliability and bottleneck insights using **Python**, **MySQL**, and **Power BI**.

---

## 1. Business Problem
Assembly line supervisors and operations managers need daily visibility into unplanned downtime, lost production capacity against a **600 UPH (Units Per Hour)** target, and defect rate spikes across lines and shifts. Manual spreadsheet tracking delays root-cause identification and makes recurring shift-level bottlenecks difficult to isolate.

---

## 2. Tech Stack & Workflow
1. **Python (Pandas — Google Colab):** Standardized raw shift logs, handled missing values, and engineered operational metrics (`lost_units`, `active_hours`, `effective_uph`, `target_achievement_pct`, and `defect_rate_pct`).
2. **MySQL Workbench:**
   - **Pareto 80/20 Analysis:** Used Common Table Expressions (`WITH`) and Window Functions (`SUM() OVER`) to rank downtime drivers by lost hours and cumulative percentage.
   - **Line × Shift Vulnerability Matrix:** Aggregated disruption rates, downtime hours, and defect percentages across lines and shifts.
   - **7-Day Rolling Trend:** Applied window frames (`ROWS BETWEEN 6 PRECEDING AND CURRENT ROW`) to smooth daily noise and spot worsening line reliability.
3. **Power BI (DAX):** Built a star-schema model connected to a custom `Dim_Date` calendar table with dynamic slicers (`Line No`, `Shift`) and industry-standard reliability KPIs (**MTBF** and **MTTR**).

---

## 3. Dashboard Preview

### Page 1: Executive Downtime & Reliability Overview

## 4. Key Insights & Recommendations
- **Focus on Top Bottleneck Drivers:** Applying the Pareto 80/20 principle reveals that the top two downtime categories drive the vast majority of lost production hours and missed unit targets.
- **Preventive Maintenance Scheduling:** Target high-disruption lines with proactive pre-shift mechanical checks to increase **Mean Time Between Failures (MTBF)** and reduce **Mean Time To Repair (MTTR)**.
- **Pre-Shift Material & Manpower Readiness:** Implement a 30-minute pre-shift material staging check and assign cross-trained floater operators during high-variance shifts to stabilize UPH and reduce defect spikes.

---

## 5. Repository Structure
- `downtime_etl.ipynb` — Python data cleaning and feature engineering notebook
- `downtime_analysis.sql` — MySQL queries for Pareto ranking, shift matrix, and rolling trends
- `cleaned_downtime_logs.csv` — Anonymized, cleaned shift-level dataset
- `Manufacturing_Downtime_Dashboard.pbix` — Interactive 2-page Power BI report
