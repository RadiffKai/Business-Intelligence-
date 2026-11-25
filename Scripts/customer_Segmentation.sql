WITH customer_ltv AS (
	SELECT 
		customerkey,
		SUM(revenue) AS total_ltv
	FROM  
		cohort_analysis ca 
	GROUP BY 
		ca.customerkey 
),customer_segment AS (
	SELECT 
		PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY total_ltv) AS ltv_25th_percentile,
		PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY total_ltv) AS ltv_75th_percentile
	FROM customer_ltv
),segment AS (
	SELECT 
	customerkey,
	total_ltv,
	CASE 
		WHEN total_ltv < ltv_25th_percentile THEN '1-Low Value'
		WHEN total_ltv <= ltv_75th_percentile THEN '2-Mid value'
		ELSE '3-High Value'
	END AS customer_segment
	FROM customer_ltv ,
		customer_segment 
)
SELECT 
	customer_segment,
	SUM(total_ltv ) AS segment_ltv,
	COUNT(customerkey) AS customercount,
	SUM(total_ltv ) /COUNT(customerkey) AS Avg_customer_ltv
FROM segment 
GROUP BY 
	customer_segment 
ORDER BY 
	customer_segment DESC