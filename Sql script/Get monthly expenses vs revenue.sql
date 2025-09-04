-- Get monthly expenses vs revenue
WITH MonthlyStats AS (
    -- Revenue
    SELECT 
        YEAR(PaymentDate) AS Year,
        MONTH(PaymentDate) AS Month,
        SUM(Amount) AS Revenue,
        0 AS Expenses
    FROM [dbo].[Payments$]
    WHERE Status = 'Paid'
    GROUP BY YEAR(PaymentDate), MONTH(PaymentDate)
    
    UNION ALL
    
    -- Expenses
    SELECT 
        YEAR([Date]) AS Year,
        MONTH([Date]) AS Month,
        0 AS Revenue,
        SUM(Amount) AS Expenses
    FROM [dbo].[Expenses$]
    GROUP BY YEAR([Date]), MONTH([Date])
)
SELECT 
    Year,
    Month,
    SUM(Revenue) AS TotalRevenue,
    SUM(Expenses) AS TotalExpenses,
    SUM(Revenue) - SUM(Expenses) AS NetProfit
FROM MonthlyStats
GROUP BY Year, Month
ORDER BY Year DESC, Month ASC;