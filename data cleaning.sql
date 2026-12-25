-- Data Cleaning
CREATE DATABASE Data_Cleaning;

USE Data_Cleaning;

CREATE TABLE Employees (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(50),
    Department VARCHAR(50),
    City VARCHAR(50),
    Salary DECIMAL(10,2),
    Email VARCHAR(100)
);	

INSERT INTO Employees VALUES
(1, 'Rahul', 'IT', 'Kochi', 35000, 'rahul@gmail.com'),
(2, 'Meera', 'HR', 'Kozhikode', 28000, NULL),
(3, 'Arjun', 'Finance', 'Kochi', NULL, 'arjun@gmail.com'),
(4, 'Sneha', 'Sales', 'Kannur', 32000, 'sneha@gmail.com'),
(5, 'Vishnu', 'IT', 'Kannur', 40000, NULL),
(6, 'Anjali', 'HR', NULL, 30000, 'anjali@gmail.com'),
(7, 'Kiran', NULL, 'Thrissur', 25000, 'kiran@gmail.com'),
(8, 'Divya', 'Finance', 'Thrissur', NULL, NULL),
(9, 'Akhil', 'Sales', 'Kochi', 35000, 'akhil@gmail.com'),
(10, 'Neha', 'HR', 'Kozhikode', 29000, 'neha@gmail.com'),
(11, 'Amal', 'IT', 'Kannur', NULL, 'amal@gmail.com'),
(12, 'Priya', 'Finance', NULL, 33000, NULL),
(13, 'Rohit', 'Sales', 'Thrissur', 31000, 'rohit@gmail.com'),
(14, 'Fathima', NULL, 'Kochi', 27000, 'fathima@gmail.com'),
(15, 'Nikhil', 'IT', 'Kozhikode', 38000, NULL);

select*from Employees;
#Identify NULL values
select*from employees where Employee_Name is null or  Employee_ID is null or Department is null or City or Salary is null or email is null;
#Remove unnecessary spaces
update employees set employee_name=trim(employee_name),employee_id=trim(employee_id),Department=trim(Department),city=trim(city),salary=trim(salary),email=trim(email);
#Convert department names to uppercase
update Employees set department=upper(Department);
set sql_safe_updates=0;
#Convert email addresses to lowercase –
update Employees set email=lower(email);
#Replace missing values
update employees set employee_name="unknown" where employee_name is null;
update employees set employee_id=0 where employee_id is null;
update employees set department="unknown" where department is null;
update employees set salary=0.0 where salary is null;
update employees set email="unknown" where email=0;
select*from employees;