WITH revenue_monthly AS(
	SELECT
		DATE_TRUNC('month', orderdate ) AS month,
		SUM(revenue) AS monthly_revenue
	FROM
		cohort_analysis ca 
	GROUP BY 
		MONTH
	ORDER BY "month" 

),monthly_comp AS (
	SELECT 
		month,
		monthly_revenue ,
		LAG(monthly_revenue , 1) OVER(ORDER BY month ) AS previous_month_revenue
	FROM revenue_monthly 
)
SELECT 
	MONTH,
	monthly_revenue ,
	previous_month_revenue ,
	ROUND((100*(monthly_revenue - previous_month_revenue) / previous_month_revenue)::numeric, 2) AS CHANGE 
	
FROM monthly_comp 