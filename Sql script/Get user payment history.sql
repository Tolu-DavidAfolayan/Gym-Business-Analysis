-- Get user payment history
SELECT 
    u.UserName,
    u.Age,
    u.Gender,
    p.PaymentDate,
    p.Amount,
    p.Mode,
    p.Status
FROM [dbo].[Users$] u
INNER JOIN [dbo].[Payments$] p ON u.UserID = p.UserID
ORDER BY u.UserName, p.PaymentDate DESC;

