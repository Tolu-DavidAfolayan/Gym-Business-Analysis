-- =====================================================
-- 4. HEALTH & FITNESS KPIs
-- =====================================================

-- BMI Health Distribution
SELECT 
    CASE 
        WHEN BMI < 18.5 THEN 'Underweight'
        WHEN BMI BETWEEN 18.5 AND 24.9 THEN 'Normal Weight'
        WHEN BMI BETWEEN 25.0 AND 29.9 THEN 'Overweight'
        WHEN BMI >= 30.0 THEN 'Obese'
        ELSE 'Unknown'
    END AS BMI_Category,
    COUNT(*) AS Member_Count,
    CAST(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER() AS DECIMAL(5,2)) AS BMI_Distribution_Percent,
    AVG(BMI) AS Avg_BMI_in_Category
FROM [dbo].[Users$]
WHERE BMI IS NOT NULL
GROUP BY 
    CASE 
        WHEN BMI < 18.5 THEN 'Underweight'
        WHEN BMI BETWEEN 18.5 AND 24.9 THEN 'Normal Weight'
        WHEN BMI BETWEEN 25.0 AND 29.9 THEN 'Overweight'
        WHEN BMI >= 30.0 THEN 'Obese'
        ELSE 'Unknown'
    END
ORDER BY Member_Count DESC;

-- Fitness Goals Distribution
SELECT 
    Goal,
    COUNT(*) AS Member_Count,
    CAST(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER() AS DECIMAL(5,2)) AS Goal_Distribution_Percent
FROM [dbo].[Users$]
WHERE Goal IS NOT NULL
GROUP BY Goal
ORDER BY Member_Count DESC;

-- Age Demographics (Life Stage KPI)
SELECT 
    CASE 
        WHEN Age BETWEEN 16 AND 25 THEN 'Students (16-25)'
        WHEN Age BETWEEN 26 AND 59 THEN 'Working Class (26-59)'
        WHEN Age >= 60 THEN 'Retired (60+)'
        ELSE 'Other'
    END AS Life_Stage,
    COUNT(*) AS Member_Count,
    CAST(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER() AS DECIMAL(5,2)) AS Life_Stage_Distribution_Percent,
    AVG(CAST(Age AS FLOAT)) AS Avg_Age_in_Category
FROM [dbo].[Users$]
WHERE Age IS NOT NULL
GROUP BY 
    CASE 
        WHEN Age BETWEEN 16 AND 25 THEN 'Students (16-25)'
        WHEN Age BETWEEN 26 AND 59 THEN 'Working Class (26-59)'
        WHEN Age >= 60 THEN 'Retired (60+)'
        ELSE 'Other'
    END
ORDER BY Member_Count DESC;
