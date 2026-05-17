/*Which channel helped to bring more gross sales in the fiscal year 2021 and 
the percentage of contribution? The final output contains these fields, channel,gross_sales_mln,percentage */
with cte as (select c.channel,round(sum(g.gross_price*s.sold_quantity)/1000000,2) as gross_sales_mln
from fact_sales_monthly s
join
fact_gross_price g
join 
dim_customer c
on
g.product_code=s.product_code
and
c.customer_code=s.customer_code
where fiscal_year=2021
group by channel)
select *, round(sum(gross_sales_mln) over(partition by channel)/sum(gross_sales_mln) over()*100,2) as percentage
from cte