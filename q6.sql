/*Generate a report which contains the top 5 customers who received an average high pre_invoice_discount_pct for the fiscal year
2021 and in the Indian market. The final output contains these fields, customer_code customer average_discount_percentage*/
SELECT c.customer_code, 
       c.customer, 
       round(d.pre_invoice_discount_pct*100,2) AS average_discount_percentage
FROM fact_pre_invoice_deductions d
JOIN dim_customer c USING (customer_code)
WHERE fiscal_year = 2021 
  AND market = 'India'
  AND d.pre_invoice_discount_pct > (
      SELECT AVG(pre_invoice_discount_pct) 
      FROM fact_pre_invoice_deductions
      WHERE fiscal_year = 2021 AND market = 'India'
  )
ORDER BY d.pre_invoice_discount_pct DESC
LIMIT 5;