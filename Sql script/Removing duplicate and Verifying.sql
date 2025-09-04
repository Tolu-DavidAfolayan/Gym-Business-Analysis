-- Create backup first (recommended)
SELECT * INTO Users_Backup FROM [dbo].[Users$];

-- Remove duplicates - keep first record by JoinDate
WITH DuplicateCTE AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY UserID 
            ORDER BY JoinDate ASC, UserName ASC
        ) as RowNum
    FROM [dbo].[Users$]
)
DELETE FROM DuplicateCTE 
WHERE RowNum > 1;

-- Verify duplicates are gone
SELECT UserID, COUNT(*) 
FROM [dbo].[Users$]
GROUP BY UserID
HAVING COUNT(*) > 1;