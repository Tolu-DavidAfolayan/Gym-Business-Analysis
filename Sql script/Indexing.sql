-- Index on UserID in Payments for faster joins
CREATE NONCLUSTERED INDEX IX_Payments_UserID 
ON [dbo].[Payments$] ([UserID]);

-- Index on PaymentDate for date-based queries
CREATE NONCLUSTERED INDEX IX_Payments_Date 
ON [dbo].[Payments$] ([PaymentDate]);

-- Index on Date in Expenses for date-based queries
CREATE NONCLUSTERED INDEX IX_Expenses_Date 
ON [dbo].[Expenses$] ([Date]);

-- Index on JoinDate in Users for date-based queries
CREATE NONCLUSTERED INDEX IX_Users_JoinDate 
ON [dbo].[Users$] ([JoinDate]);
