-- Create backup first
SELECT * INTO Expenses_Backup FROM [dbo].[Expenses$];

-- Check what duplicates exist first
SELECT [Date], [ExpenseType], COUNT(*) as DuplicateCount
FROM [dbo].[Expenses$]
GROUP BY [Date], [ExpenseType]
HAVING COUNT(*) > 1;

-- Remove duplicates - keep first record by Date + ExpenseType
WITH DuplicateCTE AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY [Date], [ExpenseType]
            ORDER BY [Amount] DESC  -- Keep the one with highest amount, or change to ASC
        ) as RowNum
    FROM [dbo].[Expenses$]
)
DELETE FROM DuplicateCTE 
WHERE RowNum > 1;

-- Verify duplicates are gone
SELECT [Date], [ExpenseType], COUNT(*) 
FROM [dbo].[Expenses$]
GROUP BY [Date], [ExpenseType]
HAVING COUNT(*) > 1;