use fact_complaints
select*from [dbo].[fact_complaints]
select*from dbo.fact_billing

select count(bill_id)as bill from dbo.fact_billing

select count(customer_id) as cust from dbo.fact_complaints

select count(distinct customer_id) as cust_id from dbo.fact_billing

select count(category)as number_of_category,category from dbo.fact_complaints group by category

update dbo.fact_complaints
set resolution_time_hours=replace(resolution_time_hours,'"','')

alter table dbo.fact_complaints
alter column resolution_time_hours int;

select count(severity) as number_of_sever,severity,category,avg(resolution_time_hours)as avg_time
from dbo.fact_complaints 
group by severity,category
order by category desc;

select count(sla_met_flag),sla_met_flag from dbo.fact_complaints group by sla_met_flag

select severity,category,close_date_id,open_date_id
from dbo.fact_complaints where sla_met_flag=0
order by category desc;

select severity,category,close_date_id,open_date_id,resolution_time_hours
from dbo.fact_complaints where sla_met_flag=1 and resolution_time_hours>24
order by category desc;

select*from fact_billing

select count(payment_method)as method, payment_method from dbo.fact_billing group by payment_method

select count(paid_flag)as method, paid_flag from dbo.fact_billing group by paid_flag

select format(sum(total_amount),'C', 'en-US')as earn from fact_billing where paid_flag=1
select format(sum(total_amount),'C', 'en-US')as dont_pay from fact_billing where paid_flag=0

select format(sum(total_amount),'C', 'en-US')as total from fact_billing 

select count(base_fee)as fee,base_fee from fact_billing group by base_fee

select format(sum(discounts),'C', 'en-US')as dis from fact_billing

select format(sum(add_ons),'C', 'en-US')as adds from fact_billing

select format(sum(overage_fee),'C', 'en-US')as ove_fee from fact_billing

select category,severity,sla_met_flag,resolution_time_hours,base_fee,paid_flag
from fact_billing b,fact_complaints c
where b.customer_id=c.customer_id

select category,severity,sla_met_flag,resolution_time_hours,base_fee,paid_flag
from fact_billing b,fact_complaints c
where b.customer_id=c.customer_id and base_fee=450 and paid_flag=1 and severity='low'

select category,severity,sla_met_flag,resolution_time_hours,base_fee,paid_flag
from fact_billing b,fact_complaints c
where b.customer_id=c.customer_id and  paid_flag=0 

select category,severity,sla_met_flag,resolution_time_hours,base_fee,paid_flag
from fact_billing b,fact_complaints c
where b.customer_id=c.customer_id and  paid_flag=0 and sla_met_flag=0

select format(sum(total_amount),'c','en-us'),base_fee,paid_flag,sla_met_flag
from fact_billing b,fact_complaints c
where b.customer_id=c.customer_id and  paid_flag=0 and sla_met_flag=1
group by base_fee,paid_flag,sla_met_flag


select format(sum(total_amount),'c','en-us'),base_fee,paid_flag,sla_met_flag,category,severity
from fact_billing b,fact_complaints c
where b.customer_id=c.customer_id and  paid_flag=0 and sla_met_flag=1
group by base_fee,paid_flag,sla_met_flag,category,severity



