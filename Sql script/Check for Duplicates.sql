-- Check for any UserIDs in Payments that don't exist in Users
SELECT DISTINCT p.UserID 
FROM [Payments$] p
LEFT JOIN [Users$] u ON p.UserID = u.UserID
WHERE u.UserID IS NULL;

-- Check for duplicate UserIDs in Users (should be unique)
SELECT UserID, COUNT(*) 
FROM [Users$]
GROUP BY UserID
HAVING COUNT(*) > 1;