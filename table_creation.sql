-- Create database
create database hospitalmanagement;

-- Use hospitalmanagement
use hospitalmanagement;

-- create table hospital
drop table hospital;
create table hospital(
hospital_id serial primary key,
Hospital_Name	varchar(50),
Location	varchar(20),
Department	varchar(20),
Doctors_Count	integer,
Patients_Count	integer,
Admission_Date Date,
Discharge_Date	date,
Medical_Expenses numeric(10,2));

-- importing data from csv file using query tool
