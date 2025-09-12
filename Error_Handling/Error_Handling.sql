use sample;

show tables;

create table EmployeesForFunctions ( EmployeeID int,EmployeeName varchar(20), salary int);
insert into EmployeesForFunctions values(11,"Akhila",100000),(12,"Rasagnya",100000),(13,"Avinash",40000),(14,"Vinay",40000);
select * from EmployeesForFunctions;


show function status;

Delimiter $$
create function annual_salary(empID int)
Returns int
Deterministic
Begin
   Declare monthlySalary Int;
   Declare continue handler for NOT FOUND
   Begin
      set monthlySalary=null;
   End;
   select (salary*12) into monthlySalary from EmployeesForFunctions where EmployeeId=empID;
   return monthlySalary;
End;$$
Delimiter ;
select annual_salary(10001) as "Annual Salary";