/*In which quarter of 2020, got the maximum total_sold_quantity?
The final output contains these fields sorted by the total_sold_quantity,
Quarter,total_sold_quantity */
/*with cte as (SELECT date,sold_quantity
from fact_sales_monthly
where year(date)=2020)
select
(case when month(date) in(01,02,03) then  end) as Q1,
(case when month(date) in(04,05,06) then sold_quantity end) as Q2,
(case when month(date) in(07,08,09) then sold_quantity end) as Q3,
(case when month(date) in(10,11,12) then sold_quantity end) as Q4,
sold_quantity
from cte
select (date) */
SELECT  
    CONCAT('Q', QUARTER(date)) AS Quarter,   -- Extracts the quarter number
    SUM(sold_quantity) AS total_sold_quantity  -- Aggregates total sold quantity
FROM fact_sales_monthly
WHERE YEAR(date) = 2020  -- Filters data for 2020
GROUP BY QUARTER(date)  -- Groups by quarter
ORDER BY total_sold_quantity DESC;  -- Sorts in descending order


