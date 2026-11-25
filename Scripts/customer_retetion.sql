WITH last_purchase AS (
    SELECT
    	ca.customerkey ,
    	MAX(ca.name) AS name,
    	SUM(ca.revenue ) AS total_revenue,
    	ca.orderdate,
    	MAX(ca.cohort_year) AS cohort_year,
    	row_number() over(PARTITION BY ca.customerkey ORDER BY ca.orderdate DESC) AS rn,
    	MAX(orderdate) OVER() AS max_orderdate
    FROM 
    cohort_analysis ca 
    GROUP BY 
    	ca.customerkey,
    	ca.orderdate
    ORDER BY 
    	ca.customerkey 
    )
    SELECT
    	customerkey ,
    	name,
    	total_revenue ,
    	orderdate ,
    	cohort_year
    FROM last_purchase 
    WHERE rn = 1 AND  orderdate > max_orderdate - INTERVAL '6 months'
 	ORDER BY 
 		customerkey 
    