-- =====================================================
-- 7. PROFITABILITY KPIs
-- =====================================================

-- Monthly Profit/Loss Analysis
WITH MonthlyFinancials AS (
    SELECT 
        YEAR(PaymentDate) AS Year,
        MONTH(PaymentDate) AS Month,
        SUM(Amount) AS Monthly_Revenue,
        0 AS Monthly_Expenses
    FROM [dbo].[Payments$]
    WHERE Status IN ('Paid')
    GROUP BY YEAR(PaymentDate), MONTH(PaymentDate)
    
    UNION ALL
    
    SELECT 
        YEAR([Date]) AS Year,
        MONTH([Date]) AS Month,
        0 AS Monthly_Revenue,
        SUM(Amount) AS Monthly_Expenses
    FROM [dbo].[Expenses$]
    GROUP BY YEAR([Date]), MONTH([Date])
)
SELECT 
    Year,
    Month,
    DATENAME(MONTH, DATEFROMPARTS(Year, Month, 1)) AS Month_Name,
    FORMAT(SUM(Monthly_Revenue), 'N2') AS Total_Revenue,
    FORMAT(SUM(Monthly_Expenses), 'N2') AS Total_Expenses,
    FORMAT(SUM(Monthly_Revenue) - SUM(Monthly_Expenses), 'N2') AS Net_Profit,
    CASE 
        WHEN SUM(Monthly_Expenses) > 0 
        THEN CAST((SUM(Monthly_Revenue) - SUM(Monthly_Expenses)) * 100.0 / SUM(Monthly_Revenue) AS DECIMAL(5,2))
        ELSE NULL 
    END AS Profit_Margin_Percent
FROM MonthlyFinancials
GROUP BY Year, Month
ORDER BY Year DESC, Month DESC;