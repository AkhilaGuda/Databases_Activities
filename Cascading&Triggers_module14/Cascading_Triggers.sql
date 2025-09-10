create database sample;
use sample;

-- Activity1
create table Departments( DepartmentID int primary key, DepartmentName varchar(100));

create table Employees ( EmployeeID int primary key, EmployeeName varchar(100), DepartmentID int ,
foreign key (DepartmentID) references Departments(DepartmentID) on Delete cascade on update cascade);

insert into Departments values(1,"Development"),(2,"Testing"),(3,"Devops"), (4,"AI"), (5,"Data science");
select * from Departments;

insert into Employees values(10,"Akhila",1),(11,"Rasagnya",2),(12,"Avinash",3),(13,"Vinay",4);
select * from Employees;

delete from Departments where DepartmentID=4;

-- Activity2
create table AuditLog (AuditID int auto_increment primary key ,EmployeeID int,OldDepartmentID int,NewDepartmentID int, ChangeDate timestamp);

Delimiter $$
create Trigger auditing_dep_changes 
after update 
on Employees 
for each row
Begin
insert into AuditLog(EmployeeID,OldDepartmentID,NEWDepartmentID,changeDate)
values (OLD.EmployeeID,OLD.DepartmentID,NEW.DepartmentID,NOW());
END $$
Delimiter ;

 set sql_safe_updates=0;
 
 update Employees set DepartmentID=5 where DepartmentID=2;
 
select * from AuditLog;
