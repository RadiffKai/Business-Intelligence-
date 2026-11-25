SELECT 
	cohort_year,
	COUNT(DISTINCT customerkey) AS customer_count,
	SUM(revenue) AS net_revenue,
	SUM(revenue)/COUNT(DISTINCT customerkey) Mean_Spending
FROM cohort_Analysis
GROUP BY
	cohort_year ;

--this is to drill down to monthly revenue and customer count for each cohort year

SELECT 	
	DATE_TRUNC('month', ca.orderdate):: date AS yearly_month,
	SUM(revenue) AS total_net_revenue,
	COUNT(DISTINCT customerkey) AS customer_count
FROM
	cohort_analysis ca 
GROUP BY 
	yearly_month 
ORDER BY 
	yearly_month 