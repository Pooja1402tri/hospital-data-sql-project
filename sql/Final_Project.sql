Create Database dbhospital
use dbhospital

Create table Hospital_Data
(
id int primary key identity(1,1),
Hospital_Name Varchar(70) not null,
Location Varchar(70) not null,
Department Varchar(70) not null,
Doctors_Count int not null,
Patients_Count int not null,
Admission_Date date not null,
Discharge_Date date not null,
Medical_Expenses decimal(12,2) not null
)

--Q1 Write an SQL query to find the total number of patients across all hospitals.--

Select Sum(Patients_count) as Total_Patients from Hospital_Data

--Q2 Retrieve the average count of doctors available in each hospital.--
Select Hospital_Name, Avg(Doctors_Count) as AD_from_eachHospital 
from Hospital_Data 
group by Hospital_Name


--Q3 Find the top 3 hospital departments that have the highest number of patients.--
Select top 3 Department, Sum(Patients_Count) as Depart_wisesum 
from Hospital_Data 
group by Department 
order by Depart_wisesum desc

--Q4 Identify the hospital that recorded the highest medical expenses.--
Select top 1 Hospital_Name, Sum(Medical_Expenses) as HighestEx 
from Hospital_Data 
group by Hospital_Name 
order by HighestEx desc

--Q5 Calculate the average medical expenses per day for each hospital.--
SELECT Hospital_Name,
       Avg(
	   Case 
	   When (DateDiff(DAY, Admission_Date, Discharge_Date)) = 0 then NULL 
	   else Medical_Expenses*1.0 / DateDiff(DAY, Admission_Date, Discharge_Date)
	   end)
	   AS Per_Day_Exp
FROM Hospital_Data group by Hospital_Name order by Hospital_Name Desc

/* Q6 Find the patient with the longest stay by calculating the 
difference between Discharge Date and Admission Date.*/

Select Top 1* , DateDiff(Day, Admission_Date, Discharge_Date) 
as Days_count from Hospital_Data 
order by Days_count desc

--Q7 Count the total number of patients treated in each city.--
Select Location, Sum(Patients_Count) as TotalF_eachCity 
from Hospital_Data 
group by Location 
order by TotalF_eachCity desc

--Q8 Calculate the average number of days patients spend in each department.--

Select Department, Avg(DateDiff(Day, Admission_Date, Discharge_Date)) as avgdays 
from Hospital_Data 
group by Department

--Q9 Find the department with the least number of patients.--

Select top 1 Department, Sum(Patients_Count) as totalPatients 
from Hospital_Data 
group by Department 
order by totalPatients Asc

--Q10 Group the data by month and calculate the total medical expenses for each month.--

SELECT 
    YEAR(Admission_Date) as Year,
    MONTH(Admission_Date) as Month,
    SUM(Medical_Expenses) as Total_Medical_Expenses
FROM Hospital_Data
GROUP BY 
    YEAR(Admission_Date),
    MONTH(Admission_Date)
ORDER BY 
    Year, Month