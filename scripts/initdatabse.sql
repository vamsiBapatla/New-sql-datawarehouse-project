--Check if you have any database with the same name we are creating now.

Use master;
-- Creating database named 'datawarehouse'
Create Database datawarehouse;
Go
-- Using the created database
Use datawarehouse;
Go
-- start creating schemas
-- create schemas for medallion architecture

CREATE Schema bronze ;
Go
CREATE Schema silver;
Go
CREATE Schema gold;
