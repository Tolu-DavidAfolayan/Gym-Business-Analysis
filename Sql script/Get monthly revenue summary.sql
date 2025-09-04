-- Get monthly revenue summary
SELECT 
    YEAR(PaymentDate) AS Year,
    MONTH(PaymentDate) AS Month,
    COUNT(*) AS TotalPayments,
    SUM(Amount) AS TotalRevenue,
    AVG(Amount) AS AvgPayment
FROM [dbo].[Payments$]
WHERE Status = 'Paid' -- Assuming you have successful payments
GROUP BY YEAR(PaymentDate), MONTH(PaymentDate)
ORDER BY Year DESC, Month DESC;