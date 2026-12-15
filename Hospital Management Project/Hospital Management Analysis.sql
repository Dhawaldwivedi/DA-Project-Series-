create database hospital_analysis ;

use hospital_analysis;

select * from appointment;
select * from treatment ;
select * from billing ;

-- Count Appointments by Status
select count(*) , status 
from appointment 
group by status ;

-- Find Average and Highest Treatment Cost by Type
select treatment_type , avg(cost) , max(cost) 
from treatment 
group by treatment_type 
order by avg(cost) desc ;

-- Summarize Billing by Payment Status and Method
select count(*) , sum(amount) , payment_status, payment_method
from billing
group by payment_status , payment_method ;

-- View Appointments Alongside Their Treatments
select a.appointment_id , a.patient_id , a.status ,
t.treatment_id , t.treatment_type 
from appointment a 
inner join treatment t 
on a.appointment_id = t.appointment_id ;


-- Total Treatment Cost per Doctor
select  a.doctor_id , count(t.treatment_id), sum(t.cost) , t.treatment_type 
from appointment a 
inner join treatment t 
on a.appointment_id = t.appointment_id
group by a.doctor_id , t.treatment_type ;


-- Which patients have Completed visits with Paid bills,what treatment they had
-- and how much have they paid in total?

select a.patient_id , a.status , t.treatment_type
 , sum(b.amount) , b.payment_status
from appointment a 
inner join treatment t 
on a.appointment_id = t.appointment_id
inner join billing b 
on a.patient_id = b.patient_id 
where a.status = 'Completed' and b.payment_status = 'Paid'
group by a.patient_id , t.treatment_type ;

-- Which treatment types generate a total cost above 
-- the average total cost across all treatment types?

select treatment_type , sum(cost) , count(*)
from treatment 
group by treatment_type 
having sum(cost) > (
    select avg(type_total)
    from (
        select SUM(cost) AS type_total
        from treatment
        group by treatment_type
    )category);

-- Which payment methods have at least 60 bills, 
-- and what are their average and maximum bill amounts?

select payment_method , count(bill_id) , round(avg(amount),2) as avg_amount , max(amount)
from billing 
group by payment_method 
having avg_amount >= 60 ;

                          








