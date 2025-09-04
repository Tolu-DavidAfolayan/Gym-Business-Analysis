-- Total Revenue
SELECT 
    FORMAT(SUM(Amount), 'N2') AS Total_Revenue,
    COUNT(*) AS Total_Transactions,
    FORMAT(AVG(Amount), 'N2') AS Avg_Transaction_Amount
FROM [dbo].[Payments$]
WHERE Status IN ('Paid'); -- Adjust status values as needed

-- Monthly Revenue Trend
SELECT 
    YEAR(PaymentDate) AS Year,
    MONTH(PaymentDate) AS Month,
    DATENAME(MONTH, PaymentDate) AS Month_Name,
    FORMAT(SUM(Amount), 'N2') AS Monthly_Revenue,
    COUNT(*) AS Monthly_Transactions,
    FORMAT(AVG(Amount), 'N2') AS Avg_Monthly_Transaction
FROM [dbo].[Payments$]
WHERE Status IN ('Completed', 'Success', 'Paid')
GROUP BY YEAR(PaymentDate), MONTH(PaymentDate), DATENAME(MONTH, PaymentDate)
ORDER BY Year DESC, Month ASC;