USE telecom_db;
SELECT COUNT(*) FROM connectx_telecom;

#Question1: What is the overall customer churn rate and how many customers were lost?
SELECT     
    COUNT(*) AS Total_Customers,    
    SUM(CASE WHEN `Customer Status` = 'Churned' THEN 1 ELSE 0 END) AS Churned_Customers,    
    SUM(CASE WHEN `Customer Status` = 'Stayed' THEN 1 ELSE 0 END) AS Active_Customers, 
	SUM(CASE WHEN `Customer Status` = 'Joined' THEN 1 ELSE 0 END) AS JOined_Customers,
    ROUND((SUM(CASE WHEN `Customer Status` = 'Churned' THEN 1 ELSE 0 END) * 100.0) / 
          SUM(CASE WHEN `Customer Status` IN ('Churned', 'Stayed') THEN 1 ELSE 0 END), 2) AS Churn_Rate_Pct
FROM connectx_telecom;

#Question2: How does customer contract type (Month-to-Month, 1-Year, 2-Year) impact churn rate?
SELECT 
    Contract,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN `Customer Status` = 'Churned' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND((SUM(CASE WHEN `Customer Status` = 'Churned' THEN 1 ELSE 0 END) * 100.0) / 
          SUM(CASE WHEN `Customer Status` IN ('Churned', 'Stayed') THEN 1 ELSE 0 END), 2) AS Churn_Rate_Pct
FROM connectx_telecom
GROUP BY Contract
ORDER BY Churn_Rate_Pct DESC;
#Question3: What is the churn rate across different tenure groups (0–6 months, 7–12 months, etc.)?
SELECT 
    CASE 
        WHEN `Tenure in Months` <= 6 THEN '0-6 Months'
        WHEN `Tenure in Months` BETWEEN 7 AND 12 THEN '7-12 Months'
        WHEN `Tenure in Months` BETWEEN 13 AND 24 THEN '13-24 Months'
        WHEN `Tenure in Months` BETWEEN 25 AND 48 THEN '25-48 Months'
        ELSE '49-72 Months'
    END AS Tenure_Group,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN `Customer Status` = 'Churned' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND((SUM(CASE WHEN `Customer Status` = 'Churned' THEN 1 ELSE 0 END) * 100.0) / 
          SUM(CASE WHEN `Customer Status` IN ('Churned', 'Stayed') THEN 1 ELSE 0 END), 2) AS Churn_Rate_Pct
FROM connectx_telecom
GROUP BY Tenure_Group
ORDER BY Churn_Rate_Pct DESC;

#Question4: Which payment methods are associated with the highest customer churn?
SELECT 
    `Payment Method`,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN `Customer Status` = 'Churned' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND((SUM(CASE WHEN `Customer Status` = 'Churned' THEN 1 ELSE 0 END) * 100.0) / 
          SUM(CASE WHEN `Customer Status` IN ('Churned', 'Stayed') THEN 1 ELSE 0 END), 2) AS Churn_Rate_Pct
FROM connectx_telecom
GROUP BY `Payment Method`
ORDER BY Churn_Rate_Pct DESC;

#Question5: Which promotional offers (Offer A to E) have the highest churn rate among customers?
SELECT 
    COALESCE(Offer, 'No Offer') AS Offer_Type,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN `Customer Status` = 'Churned' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND((SUM(CASE WHEN `Customer Status` = 'Churned' THEN 1 ELSE 0 END) * 100.0) / 
          SUM(CASE WHEN `Customer Status` IN ('Churned', 'Stayed') THEN 1 ELSE 0 END), 2) AS Churn_Rate_Pct
FROM connectx_telecom
GROUP BY Offer_Type
ORDER BY Churn_Rate_Pct DESC;

#Question6: Are senior citizens (Age >= 65) churning at a higher rate compared to younger customers?
SELECT 
    CASE WHEN Age >= 65 THEN 'Senior Citizen' ELSE 'Non-Senior' END AS Customer_Age_Group,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN `Customer Status` = 'Churned' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND((SUM(CASE WHEN `Customer Status` = 'Churned' THEN 1 ELSE 0 END) * 100.0) / 
          SUM(CASE WHEN `Customer Status` IN ('Churned', 'Stayed') THEN 1 ELSE 0 END), 2) AS Churn_Rate_Pct
FROM connectx_telecom
GROUP BY Customer_Age_Group;

#Question7: Does having dependents lower the likelihood of a customer churning?
SELECT 
    CASE WHEN `Number of Dependents` > 0 THEN 'Has Dependents' ELSE 'No Dependents' END AS Dependent_Status,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN `Customer Status` = 'Churned' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND((SUM(CASE WHEN `Customer Status` = 'Churned' THEN 1 ELSE 0 END) * 100.0) / 
          SUM(CASE WHEN `Customer Status` IN ('Churned', 'Stayed') THEN 1 ELSE 0 END), 2) AS Churn_Rate_Pct
FROM connectx_telecom
GROUP BY Dependent_Status;

#Question8: Which top 5 cities generated the highest absolute number of churned customers?
SELECT 
    City,
    COUNT(*) AS Churned_Customer_Count
FROM connectx_telecom
WHERE `Customer Status` = 'Churned'
GROUP BY City
ORDER BY Churned_Customer_Count DESC
LIMIT 5;

#9.What is the total lifetime revenue and monthly recurring revenue lost due to churned customers?
SELECT
    `Customer Status`,
    COUNT(*) AS Customer_Count,
    ROUND(SUM(`Total Revenue`), 2) AS Total_Revenue_USD,
    ROUND(AVG(`Total Revenue`), 2) AS Avg_Revenue_Per_Customer,
    ROUND(SUM(`Total Charges` / NULLIF(`Tenure in Months`, 0)), 2) AS Monthly_Recurring_Revenue_Impact
FROM connectx_telecom
GROUP BY `Customer Status`;

#Question10: How many high-risk customers exist who have a Month-to-Month contract, 0–6 months tenure, and use Cash/Mailed Check?
SELECT 
    COUNT(*) AS High_Risk_Customer_Count,
    ROUND(SUM(`Total Revenue`), 2) AS Revenue_At_Risk
FROM connectx_telecom
WHERE Contract = 'Monthly' 
  AND `Tenure in Months` <= 6 
  AND `Payment Method` IN ('Cash', 'Mailed Check')
  AND `Customer Status` != 'Churned';
  
#Question11: Do churned customers have a higher average monthly bill spend compared to stayed customers?
SELECT 
    `Customer Status`,
    ROUND(AVG(`Total Charges` / NULLIF(`Tenure in Months`, 0)), 2) AS Avg_Monthly_Spend
FROM connectx_telecom
GROUP BY `Customer Status`;

#Question12: How does the average number of customer referrals differ between retained and churned users?
SELECT 
    `Customer Status`,
    ROUND(AVG(`Number of Referrals`), 2) AS Avg_Referrals_Per_Customer
FROM connectx_telecom
GROUP BY `Customer Status`;

#Question13: Is higher average monthly data usage (GB download) linked to higher customer retention?
SELECT 
    `Customer Status`,
    ROUND(AVG(`Avg Monthly GB Download`), 2) AS Avg_GB_Download
FROM connectx_telecom
GROUP BY `Customer Status`;

#Question14: Is there a significant difference in churn rate between Male and Female customers?
SELECT 
    Gender,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN `Customer Status` = 'Churned' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND((SUM(CASE WHEN `Customer Status` = 'Churned' THEN 1 ELSE 0 END) * 100.0) / 
          SUM(CASE WHEN `Customer Status` IN ('Churned', 'Stayed') THEN 1 ELSE 0 END), 2) AS Churn_Rate_Pct
FROM connectx_telecom
GROUP BY Gender;

#Question15: What is the average total long-distance charge for churned customers compared to stayed customers?
SELECT 
    `Customer Status`,
    ROUND(AVG(`Total Long Distance Charges`), 2) AS Avg_Long_Distance_Charges
FROM connectx_telecom
GROUP BY `Customer Status`;
