-- =====================================================
-- 8. SUMMARY DASHBOARD KPIs
-- =====================================================

-- Executive Summary KPIs
SELECT 
    -- Financial KPIs
    (SELECT FORMAT(SUM(Amount), 'N2') FROM [dbo].[Payments$] WHERE Status IN ('Completed', 'Success', 'Paid')) AS Total_Revenue,
    (SELECT FORMAT(SUM(Amount), 'N2') FROM [dbo].[Expenses$]) AS Total_Expenses,
    (SELECT FORMAT(SUM(p.Amount) - (SELECT SUM(e.Amount) FROM [dbo].[Expenses$] e), 'N2') 
     FROM [dbo].[Payments$] p WHERE p.Status IN ('Completed', 'Success', 'Paid')) AS Net_Profit,
    
    -- Membership KPIs
    (SELECT COUNT(*) FROM [dbo].[Users$]) AS Total_Members,
    (SELECT COUNT(*) FROM [dbo].[Users$] WHERE Status = 'Active') AS Active_Members,
    (SELECT CAST(COUNT(CASE WHEN Status = 'Active' THEN 1 END) * 100.0 / COUNT(*) AS DECIMAL(5,2)) 
     FROM [dbo].[Users$]) AS Active_Member_Rate_Percent,
    
    -- Revenue KPIs
    (SELECT FORMAT(AVG(Amount), 'N2') FROM [dbo].[Payments$] WHERE Status IN ('Completed', 'Success', 'Paid')) AS Avg_Transaction_Amount,
    (SELECT COUNT(*) FROM [dbo].[Payments$] WHERE Status IN ('Completed', 'Success', 'Paid')) AS Total_Successful_Transactions,
    
    -- Health KPIs
    (SELECT COUNT(*) FROM [dbo].[Users$] WHERE BMI >= 30.0) AS Obese_Members,
    (SELECT CAST(COUNT(CASE WHEN BMI >= 30.0 THEN 1 END) * 100.0 / COUNT(*) AS DECIMAL(5,2)) 
     FROM [dbo].[Users$] WHERE BMI IS NOT NULL) AS Obesity_Rate_Percent;