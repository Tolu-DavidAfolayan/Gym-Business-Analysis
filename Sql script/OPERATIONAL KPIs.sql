-- =====================================================
-- 3. OPERATIONAL KPIs
-- =====================================================

-- Membership Type Distribution
SELECT 
    Membership,
    COUNT(*) AS Member_Count,
    CAST(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER() AS DECIMAL(5,2)) AS Membership_Distribution_Percent,
    AVG(DATEDIFF(DAY, MembershipStart, MembershipEnd)) AS Avg_Membership_Duration_Days
FROM [dbo].[Users$]
WHERE Membership IS NOT NULL
GROUP BY Membership
ORDER BY Member_Count DESC;

-- Trainer Utilization
SELECT 
    COALESCE([Trainer Name], 'No Trainer Assigned') AS Trainer_Name,
    COUNT(*) AS Members_Assigned,
    CAST(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER() AS DECIMAL(5,2)) AS Trainer_Load_Percent
FROM [dbo].[Users$]
GROUP BY [Trainer Name]
ORDER BY Members_Assigned DESC;

-- Gender Distribution
SELECT 
    Gender,
    COUNT(*) AS Member_Count,
    CAST(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER() AS DECIMAL(5,2)) AS Gender_Distribution_Percent,
    AVG(CAST(Age AS FLOAT)) AS Avg_Age_by_Gender
FROM [dbo].[Users$]
WHERE Gender IS NOT NULL
GROUP BY Gender
ORDER BY Member_Count DESC;
