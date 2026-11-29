--System DB in SQL server where i can create other databases 

USE master;  
CREATE DATABASE DataWareHouse ;

USE DataWareHouse;

CREATE SCHEMA Bronze;
GO                                                            --Go is like a separator 
CREATE SCHEMA Silver;
GO
CREATE SCHEMA Gold;
GO
