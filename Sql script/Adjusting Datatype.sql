-- Change existing column datatype from datetime to date
ALTER TABLE dbo.Users$
ALTER COLUMN [JoinDate] DATE;

ALTER TABLE dbo.Users$
ALTER COLUMN [MembershipStart] DATE;

ALTER TABLE dbo.Users$
ALTER COLUMN [MembershipEnd] DATE;