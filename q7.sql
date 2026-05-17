/*Get the complete report of the Gross sales amount for the customer “Atliq Exclusive” for each month . This analysis helps to get an idea of low and high-performing months and take strategic decisions. The final report contains these columns: Month, Year, Gross sales Amount */
with cte as (select 
s.date,c.customer_code,c.customer,
round(g.gross_price*s.sold_quantity,2) as gross_sales_amount from fact_sales_monthly s
join fact_gross_price g
join dim_customer c
on
s.product_code=g.product_code
and
c.customer_code=s.customer_code
where customer="Atliq Exclusive")
select 
year(date) as year_,
month(date) as month_,
round(sum(gross_sales_amount),2) as gross_sales_amount
from cte
group by year(date),month(date)
order by year_,month_