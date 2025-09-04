-- =====================================================
-- 6. EXPENSE KPIs
-- =====================================================

-- Total Operating Expenses
SELECT 
    FORMAT(SUM(Amount), 'N2') AS Total_Expenses,
    COUNT(*) AS Total_Expense_Records,
    FORMAT(AVG(Amount), 'N2') AS Average_Expense_Amount
FROM [dbo].[Expenses$];

-- Monthly Expense Trend
SELECT 
    YEAR([Date]) AS Year,
    MONTH([Date]) AS Month,
    DATENAME(MONTH, [Date]) AS Month_Name,
    FORMAT(SUM(Amount), 'N2') AS Monthly_Expenses,
    COUNT(*) AS Expense_Records
FROM [dbo].[Expenses$]
GROUP BY YEAR([Date]), MONTH([Date]), DATENAME(MONTH, [Date])
ORDER BY Year DESC, Month DESC;

-- Expense by Category
SELECT 
    ExpenseType,
    FORMAT(SUM(Amount), 'N2') AS Total_Amount,
    COUNT(*) AS Record_Count,
    CAST(SUM(Amount) * 100.0 / SUM(SUM(Amount)) OVER() AS DECIMAL(5,2)) AS Expense_Distribution_Percent,
    FORMAT(AVG(Amount), 'N2') AS Avg_Expense_Amount
FROM [dbo].[Expenses$]
WHERE ExpenseType IS NOT NULL
GROUP BY ExpenseType
ORDER BY SUM(Amount) DESC;