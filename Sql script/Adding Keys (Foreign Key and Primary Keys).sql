-- Add Primary Key to Users table (now that duplicates are gone)
ALTER TABLE [dbo].[Users$]
ADD CONSTRAINT PK_Users PRIMARY KEY ([UserID]);

-- Add Primary Key to Payments table
ALTER TABLE [dbo].[Payments$]
ADD PaymentID INT IDENTITY(1,1);

ALTER TABLE [dbo].[Payments$]
ADD CONSTRAINT PK_Payments PRIMARY KEY (PaymentID);

-- Add Primary Key to Expenses table  
ALTER TABLE [dbo].[Expenses$]
ADD ExpenseID INT IDENTITY(1,1);

ALTER TABLE [dbo].[Expenses$]
ADD CONSTRAINT PK_Expenses PRIMARY KEY (ExpenseID);

-- Add Foreign Key: Payments -> Users
ALTER TABLE [dbo].[Payments$]
ADD CONSTRAINT FK_Payments_Users 
FOREIGN KEY ([UserID]) REFERENCES [dbo].[Users$]([UserID]);

-- Then make the column NOT NULL
ALTER TABLE [dbo].[Users$]
ALTER COLUMN UserID NVARCHAR(50) NOT NULL;