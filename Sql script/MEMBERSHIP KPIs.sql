-- =====================================================
-- 2. MEMBERSHIP KPIs
-- =====================================================

-- Total Active Members
SELECT 
    COUNT(*) AS Total_Members,
    SUM(CASE WHEN Status = 'Active' THEN 1 ELSE 0 END) AS Active_Members,
    SUM(CASE WHEN Status = 'Expired' THEN 1 ELSE 0 END) AS Inactive_Members,
    CAST(SUM(CASE WHEN Status = 'Active' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS DECIMAL(5,2)) AS Active_Member_Rate_Percent
FROM [dbo].[Users$];

-- New Member Acquisition (Monthly)
SELECT 
    YEAR(JoinDate) AS Year,
    MONTH(JoinDate) AS Month,
    DATENAME(MONTH, JoinDate) AS Month_Name,
    COUNT(*) AS New_Members_Joined,
    AVG(CAST(Age AS FLOAT)) AS Avg_New_Member_Age
FROM [dbo].[Users$]
WHERE JoinDate IS NOT NULL
GROUP BY YEAR(JoinDate), MONTH(JoinDate), DATENAME(MONTH, JoinDate)
ORDER BY Year DESC, Month DESC;

-- Member Retention Rate (Members still active after joining)
WITH MemberRetention AS (
    SELECT 
        COUNT(*) AS Total_Members,
        SUM(CASE WHEN Status = 'Active' AND DATEDIFF(MONTH, JoinDate, GETDATE()) >= 3 THEN 1 ELSE 0 END) AS Retained_3_Months,
        SUM(CASE WHEN Status = 'Active' AND DATEDIFF(MONTH, JoinDate, GETDATE()) >= 6 THEN 1 ELSE 0 END) AS Retained_6_Months,
        SUM(CASE WHEN Status = 'Active' AND DATEDIFF(MONTH, JoinDate, GETDATE()) >= 12 THEN 1 ELSE 0 END) AS Retained_12_Months
    FROM [dbo].[Users$]
    WHERE JoinDate IS NOT NULL
)
SELECT 
    Total_Members,
    Retained_3_Months,
    CAST(Retained_3_Months * 100.0 / Total_Members AS DECIMAL(5,2)) AS Retention_Rate_3_Months_Percent,
    Retained_6_Months,
    CAST(Retained_6_Months * 100.0 / Total_Members AS DECIMAL(5,2)) AS Retention_Rate_6_Months_Percent,
    Retained_12_Months,
    CAST(Retained_12_Months * 100.0 / Total_Members AS DECIMAL(5,2)) AS Retention_Rate_12_Months_Percent
FROM MemberRetention;

-- Average Revenue Per User (ARPU)
WITH UserRevenue AS (
    SELECT 
        u.UserID,
        u.UserName,
        u.JoinDate,
        u.Status,
        COALESCE(SUM(p.Amount), 0) AS Total_User_Revenue,
        COUNT(p.PaymentID) AS Total_Payments
    FROM [dbo].[Users$] u
    LEFT JOIN [dbo].[Payments$] p ON u.UserID = p.UserID 
        AND p.Status IN ('Paid')
    GROUP BY u.UserID, u.UserName, u.JoinDate, u.Status
)
SELECT 
    COUNT(*) AS Total_Users,
    FORMAT(AVG(Total_User_Revenue), 'N2') AS Average_Revenue_Per_User_ARPU,
    FORMAT(SUM(Total_User_Revenue) / COUNT(*), 'N2') AS ARPU_Alternative_Calc,
    AVG(Total_Payments) AS Avg_Payments_Per_User,
    FORMAT(MAX(Total_User_Revenue), 'N2') AS Highest_User_Revenue,
    FORMAT(MIN(Total_User_Revenue), 'N2') AS Lowest_User_Revenue
FROM UserRevenue;