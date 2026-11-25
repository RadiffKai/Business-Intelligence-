DROP VIEW cohort_Analysis;
CREATE OR REPLACE VIEW cohort_Analysis AS
SELECT 
	s.customerkey,
	c.countryfull ,
	CONCAT(c.givenname,' ',c.surname ) AS Name,
	c.age ,
	MIN(orderdate) OVER (PARTITION BY s.customerkey ) AS first_purchase_date,
	EXTRACT(YEAR FROM MIN(orderdate) OVER (PARTITION BY s.customerkey )) AS cohort_year,
	s.orderdate,
	COUNT(s.orderkey) AS no_of_orders,
	SUM(quantity*netprice*exchangerate) AS revenue
FROM 
	sales s
LEFT JOIN 
 customer c ON s.customerkey = c.customerkey 
GROUP BY 
	s.customerkey,
	c.countryfull,
	c.age,
	s.orderdate,
	Name
