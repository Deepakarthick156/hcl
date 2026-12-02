create table Courses(course_id int , course_name varchar(100) , duration_months int , course_fee decimal(10,2));

create table Patients(patient_id int , patient_name varchar(100) , age int , gender varchar(20) , city varchar(50));

create table Employees(employee_id int primary key , employee_name varchar(100) , department varchar(50) , salary decimal(10,2));

create table Products(product id primary key , product_name varchar(100) not null , category varchar(50) , price decimal(10,2));

create table Library_Members(member_id int primary key , member_name varchar(100) not null , email varchar(150) not null unique , phone varchar(50));

create table Bank_Accounts(account_id int primary key , customer_name varchar(100) not null , account_number varchar(20) not null unique , balance decimal(12,2) , status varchar(20) default 'Active');

create table Attendance(attendace_id int primary key , employee_id int not null , attendance_percentage decimal(5,2) check (attendance_percentage between 0 and 100) , attendace_status varchar(20) default 'Present');

create table Customers(customer_id int primary key , customer_name varchar(100) not null , email varchar(100) not null unique));
create table Orders(oder_id int primary key , customer_id int not null , order_amount decimal(10,2) check (order_amount >= 0), order_status varchar(20) default 'Pending', foreign key(customer_id) references customers(customer_id));

create table Departments(department_id int primary_key , department_name varchar(100) not null unique , location varchar(50));
create table Employees(employee_id int primary key , employee_name varchar(100) not null , email varchar(150) not null unique , salary decimal(10,2) check(salary >= 0 ) , employee_status varchar(20) default 'Active' , foreign key(department_id) references departments(department_id));

create table Students(student_id int primary key , student_name varchar(100) not null , email varchar(150) , age int check(age>=17));
create table Courses(course_id int primary key , course_name varchar(100) not null unique , duration_months int check(duration_months>0));
create table Enrollments(enrollment_id int primary key , student_id int not null , course_id int not null , enrollment_status varchar(20) default 'Active',
foreign key(student_id) references Students(student_id),foreign key(course_id) references Courses(course_id));

------Part2-------

insert into courses(course_id,course_name,duration_months,course_fee) values
  (101,"Python Programming",6,25000.00),
  (102,"Data Science",8,35000.00),
  (103,"Machine Learning",10,45000.00);

insert into patients(patient_id,patient_name,age,gender,city) values
   (201, "Arun Kumar", 35, "Male", "Chennai"),
   (202, "Priya Sharma", 29, "Female", "Coimbatore"),
   (203, "Karthik Raj", 42, "Male", "Madurai");

insert into employees(employee_id,employee_name,department,salary) values
  (301, "Meena Krishnan", "HR", 42000.00),
  (302, "Rahul Kumar", "IT", 58000.00),
  (303, "Divya Raj", "Finance", 51000.00);

insert into bank_accounts(account_id,customer_name,account_number,balance) values
  (401, "Suresh Kumar", "ACC10001", 25000.00),
  (402, "Anitha Devi", "ACC10002", 45000.00),
  (403, "Mohan Raj", "ACC10003", 18000.00);

insert into students(student_id, student_name, email, age)values
  (501, "Arun Prakash", "arun@example.com", 20),
  (502, "Kavya Devi", "kavya@example.com", 19),
  (503, "Rohit Kumar", "rohit@example.com", 21);
insert into courses(course_id, course_name, duration_months)values
  (601, "Python Programming", 6),
  (602, "Data Science", 8);
insert into enrollments(enrollment_id, student_id, course_id)  values
  (701, 501, 601),
  (702, 502, 601),
  (703, 503, 602);

---------Part3-----------

select employee_id, employee_name, department from employees where status="Active";

select employee_name, department, salary from employees where department in("IT","Finance");

select product_name,price from products where price between 1000 and 5000;

select customer_id,customer_name from customers where customer_name like "A%";

select employee_name, department, salary from employees where department in("IT","Finance") and salary between 50000 and 80000;

select product_name,category,price from products where category in("Laptop","Mobile") and product_name like "%Pro%";

select order_id, customer_name, total_amount from orders where order_year=2025 and total_amount between 2000 and 10000;

select customer_id,customer_name,city from customers where city in("Chennai","Coimbatore") and name like "A%";

select * from employees where department in("IT","Data Science","Engineering") 
and experience between 3 and 8
and name like "%a%";

select * from products where category in ("Electronics", "Accessories", "Computer")
and price between 2000 and 50000
and (product_name like "Smart%" OR product_name like "Pro%");

--------part4-------

update patients set contact_number="9876543212" where patient_id=1003;

update products set price=price+(price*8/100) where category="Laptop";

update orders set delivery_charge=75.00 where total_amount between 1000.00 and 5000.00;

update cutomers set membersip="Gold", discount="15.00" where total_spent>=75000.00;

update books set available_copies = 5 where category in("Programming","Database");

update employees set bonus=salary*0.10 where experience_years between 3 and 6;

update flights set status="Delayed" where source_city in("Chennai","Coimbatore") and current_status="Scheduled";

update employees set designation="Senior Software Engineer",salary=salary+(salary*12/100) where designation="Software Engineer" and experience_years>=5;

update inventory set stock_quantity=stock_quantity+20 , status="In Stock" where category in("Electronics","Accessories") and stock_quantity<10;

---------joins---------

select e.employee_name,d.department_name from employee e inner join departments d on e.department_id = d.department_id;

select c.customer_name,0.order_id from customers c left join orders o on c.customer_id=o.customer_id;

select departname,count(*) from employees group by department;

select departname,count(*) from employees group by department having count(*)>2;

select product_name,sum(amount) from sales group by product_name;

select department from employees group by department having avg(salary)>60000;

select e.employee_name,d.department_name from employees e 
right join departments d
on e.department_id=d.department_id;

select c.customer_name,count(o.order_id),sum(o.amount) from customer c 
left join orders o 
on c.customer_id = o.customer_id
group by c.customer_id,c.customer_name;

select d.department_name,sum(s.amount) 
from departments d inner join employees e
on d.department_id=e.department_id
inner join sales s
on e.employee_name = s.employee_id
group by d.department_name,d.department_name
having sum(s.amount)>50000;

select c.customer_name,o.order_id from 
customers c cross join orders o
on c.customer_id = o.customer_id;
