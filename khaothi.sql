create database companyDB;
use companyDB;
create table Department(
department_id varchar(10)primary key not null,
department_name varchar(100) not null unique,
location varchar(255) not null
);
create table  Employee (
employee_id varchar(10) primary key not null,
full_name varchar(100) not null,
email varchar(100) not null unique,
phone_number varchar(15) not null unique,
hire_date date not null,
department_id varchar(10),
foreign key (department_id) references Department(department_id)
);
create table project(
project_id int primary key auto_increment,
project_name varchar(100) not null,
budget decimal(15,2) not null,
status varchar(50) not null
);
create table Assignment(
assignment_id int primary key not null auto_increment,
employee_id varchar(10) not null,
project_id int not null,
role varchar(50) not null,
bonus_amount decimal(10,2),

foreign key (employee_id) references employee(employee_id),
foreign key (project_id) references project(project_id)
);

insert into Department(department_id,department_name,location) values
(
'D001','Information Technology','Floor 4, Building A'),
('D002','Human Resources','Floor 2, Building B'),
('D003','Finance & Accounting','Floor 3, Building A'),
('D004','Marketing & Sales','Floor 5, Building C'),
('D005','Research & Development','Floor 6, Building D');

insert into Employee(employee_id,full_name,email,phone_number,hire_date,department_id) values
('E001','Nguyen Minh Anh','anh.nm@company.com','0912345678','2022-01-15','D001'),
('E002','Tran Thi Thanh','thanh.tt@company.com','0923456789','2021-05-20','D002'),
('E003','Pham Hoang Nam','nam.ph@company.com','0934567890','2023-03-10','D001'),
('E004','Le Thu Thao','thao.lt@company.com','0945678901','2020-11-25','D003'),
('E005','Vu Duc Cuong','cuong.vd@company.com','0956789012','2024-02-01','D005');

insert into Project(project_id,project_name,budget,status)values
(1,'ERP System Upgrade','500000.00','Active'),
(2,'Mobile App Launch','250000.00','Pending'),
(3,'Annual Financial Audit','100000.00','Completed'),
(4,'Market Expansion Asia','800000.00','Active'),
(5,'AI Research Pilot','150000.00','Pending');

insert into Assignment (assignment_id,employee_id,project_id,role,bonus_amount) values
(1,'E001',1,'Manager','2000.00'),
(2,'E003',1,'Developer','1700.00'),
(3,'E002',4,'Developer','1500.00'),
(4,'E004',3,'Tester','1300.00'),
(5,'E001',5,'Tester','1000.00');
-- cau 3
update Department
set location= 'Floor 1, Building A'
where department_id = 'D003';
-- cau 4
update project
set budget=budget+budget*0.2 and status='Active'
where project_id=1;
-- cau 5
delete from assignment
where bonus_amount <1200 and status= 'Completed';
-- cau 6
select 
project_id as 'Ma San Pham',
project_name as 'Ten San Pham'
from project
where budget>300000 AND status='Active';
-- cau 7
select 
full_name as 'Ho Ten',
email,
phone_number as 'So dien thoai'
from Employee 
where full_name like '%Anh%';

-- cau 8
select 
 employee_id as 'Ma nhan vien', full_name as 'Ho ten', hire_date 'Ngay lam viec'
 from employee
 order by  hire_date desc;
-- cau 9
select 
*from employee
order by hire_date asc;
-- cau 10
select 
employee_id,
full_name
from employee 
limit 2;

-- truy van nang cao
-- cau11
select 
e. employee_id as 'Ma nhan vien',
e.full_name as 'Ho ten', 
d.department_name as 'Phong ban' 
from employee e
inner join Department d on e.department_id=d.department_id;
-- cau12
select 
e. employee_id as 'Ma Nhan Vien',
d.department_name  as'Ten phong ban'
from employee e
right join Department d on e.department_id=d.department_id;
-- cau14----
select
e.full_name, 'Ten',
count(a.project_id) as 'Du an'
from employee e
inner join Assignment a on e.employee_id=a.employee_id
group by full_name
having count(a.employee_id)>=2;
-- cau15
select 
project_id as ' Ma du an',project_name'Ten du an',budget as ' Ngan sach'
from project
where budget > (select avg(budget) from project);
