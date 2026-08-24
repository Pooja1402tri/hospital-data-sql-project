# Hospital Data SQL Project

A SQL analysis project exploring hospital operations data — completed as part of the
**30 Days SQL Micro-Course** (Satish Dhawale).

## 📊 Dataset

`data/Hospital_data.csv` — synthetic, aggregated hospital records (not real patient data) with the following fields:

| Column | Description |
|---|---|
| Hospital Name | Name of the hospital |
| Location | City |
| Department | Medical department (e.g. Cardiology, Oncology) |
| Doctors Count | Number of doctors in that department |
| Patients Count | Number of patients treated |
| Admission Date | Admission date |
| Discharge Date | Discharge date |
| Medical Expenses | Total medical expenses (₹) |

## 🗃️ SQL Analysis — `sql/Final_Project.sql`

Table creation followed by 10 business questions answered with SQL:

1. Total number of patients across all hospitals
2. Average count of doctors per hospital
3. Top 3 departments by patient volume
4. Hospital with the highest total medical expenses
5. Average medical expenses per day, per hospital
6. Patient with the longest hospital stay
7. Total patients treated per city
8. Average length of stay per department
9. Department with the fewest patients
10. Total medical expenses grouped by month

Techniques used: aggregate functions (`SUM`, `AVG`, `COUNT`), `GROUP BY` / `ORDER BY`, `TOP N` queries, `DATEDIFF` for stay-length calculations, conditional (`CASE`) logic, and date-part extraction (`YEAR`, `MONTH`).

## 📄 Course Answers

`docs/30_Days_SQL_Micro_Course_Answers.pdf` — full write-up of daily exercises and answers from the course.

## 🛠️ Tools Used

- SQL Server (T-SQL)

## 🚀 How to Run

1. Open `sql/Final_Project.sql` in SQL Server Management Studio (or any T-SQL compatible client).
2. Run the top section to create the `dbhospital` database and `Hospital_Data` table.
3. Import `data/Hospital_data.csv` into the `Hospital_Data` table.
4. Run each numbered query (Q1–Q10) to see the analysis results.
