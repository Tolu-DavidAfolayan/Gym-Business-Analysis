-- =====================================================
-- 5. PAYMENT METHOD KPIs
-- =====================================================

-- Payment Method Performance
SELECT 
    Mode AS Payment_Method,
    COUNT(*) AS Transaction_Count,
    FORMAT(SUM(Amount), 'N2') AS Total_Amount,
    CAST(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER() AS DECIMAL(5,2)) AS Transaction_Distribution_Percent,
    CAST(SUM(Amount) * 100.0 / SUM(SUM(Amount)) OVER() AS DECIMAL(5,2)) AS Revenue_Distribution_Percent,
    FORMAT(AVG(Amount), 'N2') AS Avg_Transaction_Amount
FROM [dbo].[Payments$]
WHERE Mode IS NOT NULL AND Status IN ('Completed', 'Success', 'Paid')
GROUP BY Mode
ORDER BY Transaction_Count DESC;