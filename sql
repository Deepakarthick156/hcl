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
