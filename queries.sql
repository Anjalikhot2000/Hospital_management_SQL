-- Queries

-- 1. Total Number of Patients
select sum(patients_count) as Total_patients from hospital;

-- 2. Average Number of Doctors per Hospital
select hospital_name,avg(doctors_count) as Avg_doctors_count_per_hospital from hospital
group by hospital_name;

-- 3. Top 3 Departments with the Highest Number of Patients
select department,sum(patients_count) as Highest_patient
from hospital
group by department order by highest_patient desc limit 3;

-- 4. Hospital with the Maximum Medical Expenses
select hospital_name, sum(medical_expenses) as Max_med_exp
from hospital group by hospital_name order by max_med_exp desc limit 1;

-- OR

select hospital_name, sum(medical_expenses) as Max_med_exp
from hospital group by hospital_name having Max_med_exp= (select max(tot_expenses) from 
(select sum(Medical_Expenses) as tot_expenses from hospital
group by hospital_name)a)
;

-- 5. Daily Average Medical Expenses
select admission_date,hospital_name,  avg(medical_expenses) as avg_med_exp
from hospital
group by hospital_name, admission_date
order by admission_date, hospital_name;

-- 6) 6. Longest Hospital Stay
-- o Find the patient with the longest stay by calculating the difference between
-- Discharge Date and Admission Date.
select hospital_name, max(datediff(discharge_date,admission_date)) as days
from hospital group by hospital_name
having days=(select max(tot_days) from(select max(datediff(discharge_date,admission_date))  as tot_days from hospital
group by hospital_name)t);

-- OR

select hospital_name, max(datediff(discharge_date,admission_date)) as days
from hospital group by hospital_name order by days desc limit 1;

-- 7. Total Patients Treated Per City
-- o Count the total number of patients treated in each city.
select location as city, sum(patients_count) as tot_patient
from hospital group by location order by tot_patient desc;

-- 8. Average Length of Stay Per Department
-- o Calculate the average number of days patients spend in each department.
select department, avg(datediff(discharge_date,admission_date)) as avg_patient
from hospital group by department order by avg_patient desc;

-- 9. Identify the Department with the Lowest Number of Patients
-- o Find the department with the least number of patients.
select department, sum(patients_count) as number_patients
from hospital group by department 
having number_patients= (select min(tot_patient) from(select sum(patients_count) as tot_patient from hospital
group by Department)t);

-- OR
select department, sum(patients_count) as number_patients
from hospital group by department order by number_patients limit 1;

-- 10. Monthly Medical Expenses Report
-- • Group the data by month and calculate the total medical expenses for each month.

select monthname(admission_date)as month_name, sum(medical_expenses) as Med_exp
from hospital group by month(admission_date),monthname(admission_date) order by month(admission_date) ;


