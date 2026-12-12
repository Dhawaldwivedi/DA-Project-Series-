create database insurance_fraud;

use insurance_fraud ;

select * from claims;

select count(*) from claims ;

-- checking fraud claims 
select count(Is_Fraud)
from claims 
where Is_Fraud != 0 ;

-- How many claims are currently approved versus pending?
select Claim_Status,count(Claim_Status) 
from claims 
group by Claim_Status ;

-- How do fraudulent claims break down across different visit types?
select Visit_Type , sum(Is_Fraud)
from claims 
group by Visit_Type ;

-- How do average billed claim amounts compare to average approved
-- amounts for fraudulent claims?
select Is_Fraud , avg(Claim_Amount) , avg(Approved_Amount) 
from claims 
group by Is_Fraud;


-- How are claims distributed across each claim status?
select count(Claim_Id) ,Claim_Status
from claims 
group by Claim_Status;

-- How many claims are submitted under each insurance type?
select Insurance_Type , count(Claim_Id)
from claims 
group by Insurance_Type;

delete from claims 
where Insurance_Type is null ;

-- Which 5 states generate the highest volume of claims?
select Patient_State , Count(Claim_Id)
from claims 
group by Patient_State 
order by Count(Claim_Id) desc limit 5 ;

-- Which 10 providers have the highest
-- fraud rates among those with at least 20 claims?

select Provider_ID , sum(Is_Fraud) , avg(Is_Fraud)*100
from claims 
group by Provider_Id 
having count(*) > 20 
order by avg(Is_Fraud)*100 desc limit 10 ;

-- How do monthly claim volumes and fraud rates change over time?
select substr(Claim_Submission_Date,1,7) , count(Is_Fraud) , avg(Is_Fraud)*100
from claims 
group by substr(Claim_Submission_Date,1,7)
order by substr(Claim_Submission_Date,1,7) desc limit 10 ;

-- How do fraud rates vary across different patient age groups?
select
    case
        when Patient_Age < 18 then '0-17'
        when Patient_Age <= 35 then '18-35'
        when Patient_Age <= 55 then '36-55'
        when Patient_Age <= 70 then '56-70'
        else '71+'
    end as age_group,
count(Is_Fraud) , avg(Is_Fraud)*100
from claims 
group by age_group 
order by avg(Is_Fraud)*100 desc ;

--  How do healthcare providers rank from 
-- highest to lowest based on total claim amounts billed?

select Provider_ID , count(Claim_Id) , avg(Is_Fraud)*100 as fraud_rate ,
sum(Claim_Amount) ,
rank() over( order by sum(Claim_Amount) desc ) as Claim_rank
from claims 
group by Provider_Id limit 5 ;









