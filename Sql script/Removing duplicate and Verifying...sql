-- Create backup first (recommended)
SELECT * INTO Payments_Backup FROM [dbo].[Payments$];

-- Remove duplicates - keep first record by JoinDate
WITH DuplicateCTE AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY UserID 
            ORDER BY Mode ASC, Status ASC
        ) as RowNum
    FROM [dbo].[Payments$]
)
DELETE FROM DuplicateCTE 
WHERE RowNum > 1;

-- Verify duplicates are gone
SELECT UserID, COUNT(*) 
FROM [dbo].[Payments$]
GROUP BY UserID
HAVING COUNT(*) > 1;