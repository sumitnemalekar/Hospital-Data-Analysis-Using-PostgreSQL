drop table if exists hospital;

create table hospital (
    hospital_name      varchar(100),
    location           varchar(100),
    department         varchar(100),
    doctors_count      int,
    patients_count     int,
    admission_date     date,
    discharge_date     date,
    medical_expenses   float
);

select * from hospital;

-- 1) patient to doctor ratio  
select 
    hospital_name,
    patients_count,
    doctors_count,
    round((patients_count::numeric / doctors_count), 2) as patient_doctor_ratio
from hospital
order by patient_doctor_ratio desc;

-- 2) hospitals with above average medical expenses
select 
    hospital_name,
    medical_expenses
from hospital
where medical_expenses > (select avg(medical_expenses) from hospital)
order by medical_expenses desc;

-- 3) monthly patient admissions trend
select 
    to_char(admission_date, 'yyyy-mm') as month,
    count(*) as total_admissions
from hospital
group by month
order by month;

-- 4) departments with avg stay more than 5 days
select 
    department,
    round(avg(discharge_date - admission_date), 1) as avg_stay
from hospital
group by department
having avg(discharge_date - admission_date) > 5
order by avg_stay desc;

-- 5) total earnings per hospital
select 
    hospital_name,
    sum(medical_expenses) as total_earnings
from hospital
group by hospital_name
order by total_earnings desc;

-- 6) hospitals with high patient volume
select 
    hospital_name,
    sum(patients_count) as total_patients
from hospital
group by hospital_name
having sum(patients_count) > 50
order by total_patients desc;

-- 7) fastest discharging departments
select 
    department,
    min(discharge_date - admission_date) as minimum_stay
from hospital
group by department
order by minimum_stay asc
limit 5;

-- 8) cities with highest expense per patient
select 
    location,
    sum(medical_expenses) / sum(patients_count)as expense_per_patient
from hospital
group by location
order by expense_per_patient  desc;

-- 9) long stay cases (more than 10 days)
select 
    hospital_name,
    department,
    (discharge_date - admission_date) as stay_duration
from hospital
where (discharge_date - admission_date) > 10
order by stay_duration desc;

-- 10) doctor efficiency score
select 
    hospital_name,
    department,
    patients_count,
    doctors_count,
    round((patients_count::numeric / doctors_count), 2) as efficiency_score
from hospital
order by efficiency_score desc;
