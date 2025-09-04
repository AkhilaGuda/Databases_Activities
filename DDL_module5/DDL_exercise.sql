create database DDL_exercise;
show databases;
use DDL_exercise;

-- Activity1
create table Employees (
EmployeeId Int primary key ,
FirstName Varchar(50) not null,
LastName Varchar(50) not null,
HireDate Date,
Department Varchar(30)
);
show tables;
describe Employees;

-- Activity2
 alter table Employees add salary decimal;
 alter table Employees modify column Department varchar(100);
 describe Employees;
 
 -- Activity 3
 drop table Employees;
 