# Intermeidate SQL project - Sales Analysis

## Overview
{to seek to understand }
## Business questions
1.Customer Segmentation- Who are our most valuable customers ?   
2.Cohort Analysis - How do each customer group generate revenue per head count?  
3.Retention Analysis - What is the propotion of customer we retain after acqusition ?

## Analysis Approach

### 1. Customer Segmentation
 - Categorized customer based total life-time value and defined various tiers based on percentiles  
 - Assigned customer to High,mid,low values  
 - Calculated key metrics based on segment( total revenue, customer count and average ltv per customer)  

 Query: [Customer Segmentation](/Scripts/customer_Segmentation.sql)  

 **Visualisation**  

 ![Customer Segmentation](/images/customer_segment.png)  

**key findings**  
High value segment (25% of the customers) drives 66% of firms's revenue,about($135M)   
Mid value segment (50% of our customres) generate 32% of firms's revenue($66M)    
Low value segment (25% of customers) accounts for 2% of firm's total revenue($4.3M)  
**Business Insight**  
High Value customers offer premium membership program to 12,372 customers as losing one has a significant impact on the business   
Mid value customers -create upgrade paths through personalized promotions,potential high value customers  
Low value customers -create re-engangement about business product and services ,offer price promotions  


### 2. Cohort Analysis
-Grouped customers according to  their respective cohort year  
-Tracked customer revenue per head count in a cohort  
-Analysed customer retention  at cohort level 

Query:  [cohort Analysis](/Scripts/cohort_Analysis.sql)  

**Visualisation**   

![cohort Analysis](/images/cohort_Analysis.png)
**key findings**  
Revenue per customer shows an alarming decreasing trend  overtime  
- 2022-2024 are performing worse than other cohorts  
-NOTE:although net revenue is increasing,this is likely due to large customer base, which is   not reflective of customer value
![Monthly revenue and customer count](/images/monthly%20trend.png)  
2023-2024 shows incresead number of customer but with less customer spending   

**Business insights**
Value extracted from customers is decreasing overtime and needs further investigation.
In 2023 there is decrease in customer acquired 
With both lowering LTV and decreasing customer acquisition,the company is facing revenue decline 

### 3. Customer retention 
- 
Query:[](/Scripts/customer_retetion.sql)  
**Visualisation** 
[](/images/retained.png)  
[](/images/retention_by_cohort.png)
**key findings** 
Gradual Retention Gains (2015–2023): Active customer share rose 2 percentage points over the full span, stepping up from 8% in 2015 to 9% across 2016–2021, and reaching 10% in 2022 and 2023 (with churned share moving from 92% to 91% to 90%).  
Newer cohorts (2022-2023) show similar churn trajectories, signaling that without intervention, future cohorts will follow the same pattern.

**Business Insights**
- Re-engage high-value churned customers by focusing on targeted win-back campaigns rather than broad retention efforts, as reactivating valuable users may yield higher ROI.

### 4. REVENUE ANALYSIS
    - Analysed month by month revenue performance
    - Got the percentage monthly change
**Visualisation**
[](/images/revenue_percentage.png)  
**key findings**
    Largest Percentage Spikes: Every May shows a strong rebound after March/April dips—most notably 2017-05 (+331.83%) and 2015-05 (+241.26%)  
    Steepest Percentage Drops: Contractions occur frequently in March/April and at the end of the dataset in 2024-04 (-71.42%).
**Business Insights**
    Operational & Cash-Flow Planning: Knowing that March–April typically contract while May–June and year-end months (2016-12: +46.42%, 2021-12: +38.17%, 2022-12: +20.38%) often gain helps teams time inventory buys, ad spend, and cash reserves rather than treating every dip as an unexpected crisis.
## Strategic recommendation
1. Customer Value Optimization (Customer Segmentation)

Launch VIP program for 12,372 high-value customers (66% revenue)
Create personalized upgrade paths for mid-value segment ($66.6M → $135.4M opportunity)
Design price-sensitive promotions for low-value segment to increase purchase frequency  

2. Cohort Performance Strategy (Customer Revenue by Cohort)
Target 2022-2024 cohorts with personalized re-engagement offers
Implement loyalty/subscription programs to stabilize revenue fluctuations
Apply successful strategies from high-spending 2016-2018 cohorts to newer customers  

3. Retention & Churn Prevention (Customer Retention)
Strengthen first 1-2 year engagement with onboarding incentives and loyalty rewards
Focus on targeted win-back campaigns for high-value churned customers

## Technical Details
- POSTGRES SQL
- GIT AND GITHUB
- Excel/power BI
