# SecureCheck: A Python–SQL Digital Ledger for Police Check Post Logs

## 1. Project Overview

SecureCheck is a digital logging and analytics system designed for police check posts. It replaces manual logging with a centralized SQL database and an interactive Python-powered dashboard, enabling real-time monitoring, faster decision-making, and data-driven insights for law enforcement agencies.

---

## 2. Problem Statement

Police check posts often rely on manual or fragmented systems to record vehicle stops, violations, and arrests. This results in:

* Slow access to historical records
* Difficulty identifying suspect or high-risk patterns
* Limited analytical capabilities

SecureCheck addresses these challenges by integrating Python, SQL, and Streamlit into a single system that supports real-time logging, querying, and visualization.

---

## 3. Business Use Cases

* Real-time logging of vehicle and driver details
* Automated identification of drug-related and high-risk stops
* Monitoring check post efficiency through analytics
* Analyzing crime and violation patterns
* Centralized data storage for multi-location check posts

---

## 4. Technology Stack

* **Python** – Data preprocessing and backend logic
* **Pandas** – Cleaning and transforming Excel data
* **SQLite** – Lightweight relational database
* **SQLAlchemy** – Python–SQL integration
* **Streamlit** – Interactive dashboard
* **Excel (.xlsx)** – Input dataset provided by the institute

---

## 5. Project Structure

```
SecureCheck_Project/
│
├── data/
│   ├── traffic_stops.xlsx
│   ├── traffic_stops_cleaned.xlsx
│   └── securecheck.db
│
├── python/
│   ├── data_cleaning.py
│   └── db_insert.py
│
├── sql/
│   ├── schema.sql
│   └── queries.sql
│
├── streamlit/
│   └── app.py
│
├── README.md
└── requirements.txt
```

---

## 6. Dataset Description

The dataset contains traffic stop records with the following key attributes:

* Stop date and time
* Country/location
* Driver demographics (age, gender, race)
* Violation details
* Search and arrest indicators
* Stop duration
* Drug-related flag

---

## 7. Project Implementation Steps

### Part 1: Project Setup

* Analyzed problem statement
* Finalized tools and environment
* Organized project folder structure

### Part 2: Data Preprocessing (Python)

* Loaded Excel dataset using pandas
* Removed columns with all missing values
* Handled missing categorical and numerical values
* Saved cleaned dataset for database insertion

### Part 3: Database Design (SQL)

* Designed SQL table schema
* Created SQLite database
* Inserted cleaned data using SQLAlchemy

### Part 4: SQL Analysis

* Implemented medium-level queries (demographics, violations, time-based analysis)
* Implemented complex queries using subqueries and window functions
* Extracted actionable insights from traffic stop data

### Part 5: Streamlit Dashboard

* Connected dashboard to SQL database
* Implemented filters for country and violation
* Displayed traffic logs and KPIs
* Visualized arrest rates and drug-related stop trends

---

## 8. Key Results

* Faster retrieval of traffic stop records
* Automated identification of high-risk violations
* Real-time monitoring of arrests and searches
* Data-backed insights for law enforcement decision-making

---

## 9. Evaluation Metrics

* Query execution time
* Data accuracy
* System responsiveness
* User interaction with dashboard
* Violation detection rate

---

## 10. Conclusion

SecureCheck demonstrates how Python, SQL, and Streamlit can be combined to build a real-time, data-driven system for public safety applications. The project improves operational efficiency and provides valuable analytical insights for police check post management.

---

## 11. Future Enhancements

* Vehicle number-based tracking
* Role-based access control
* Real-time alert notifications
* Deployment on cloud infrastructure
