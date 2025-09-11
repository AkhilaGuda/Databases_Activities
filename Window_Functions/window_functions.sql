create database window_functions;
use window_functions;

CREATE TABLE Employees (
    EmployeeID INT,
    DepartmentID INT,
    Salary DECIMAL(10,2),
    SalaryDate DATE
);

INSERT INTO Employees (EmployeeID, DepartmentID, Salary, SalaryDate) VALUES
(1, 101, 5000, '2025-01-15'),
(2, 101, 5200, '2025-02-10'),
(3, 101, 5300, '2025-03-05'),
(4, 101, 5500, '2025-04-12'),

(5, 102, 4000, '2025-01-20'),
(6, 102, 4200, '2025-02-18'),
(7, 102, 4100, '2025-03-22'),
(8, 102, 4300, '2025-04-08');

select * from Employees;
-- Activity1
select e.* , 
	round(avg(Salary) over(partition by DepartmentID  Rows between 2 preceding and current row) ,2) as avg_salary 
    from Employees e order by DepartmentID,salaryDate;
    
-- Activity 2
set SQL_SAFE_UPDATES=0;
alter table Employees add HireDate date;

describe Employees;
update  Employees set HireDate= '2024-06-10' where EmployeeID=8;

select e.*, 
rank() over( partition by DepartmentID order by HireDate ) as rnk,
row_number() over (partition by DepartmentID order by HireDate) as rn 
from Employees e;