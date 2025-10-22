create table elevate
(sr_no number(10)constraint sr_no12 primary key,
ename varchar2(30),city varchar2(20));

insert into elevate values(10,'Anup','Pune');
insert into elevate values(20,'Chetan','Mumbai');
insert into elevate values(30,'Amol','Banglore');
insert into elevate values(&x1,'&x2','&x3');
select*from elevate;

create table elevate2
(sr_no number(10),mob_no number(15),mail_id varchar2(30), constraint mail_uni
unique(mail_id),constraint sr_fr_k12 foreign key (sr_no) references elevate (sr_no));

insert into elevate2 values(10,9890381819,'anup@gmail.com');
insert into elevate2 values (20,8788430644,'chetan@gmail.com');
insert into elevate2 values(&x1,&x2,'&x3');

select*from elevate2;
truncate table elevate2;

update elevate2
set MOB_no = 7878814234
where sr_no=50;

delete elevate2;---entire table will be deleted
rollback;

delete elevate
where sr_no=10;---only one row deleted

rollback;
commit;

create table elevate_dep
(dep_no number(10),department_name varchar2(35),
sr_no number(20), constraint sr_nofk24 foreign key (sr_no) references
elevate(sr_no));

select * from elevate_dep;
insert all
into elevate_dep (dep_no,department_name,sr_no) values (100,'IT',20)
into elevate_dep (dep_no,department_name,sr_no) values (110,'babking',30)
into elevate_dep(dep_no,department_name,sr_no) values (120,'hr',50)
into elevate_dep(dep_no,department_name,sr_no) values (130,'marktg',40)
select*from dual;
select*from elevate_dep;

update elevate_dep
set department_name= case 
                     when dep_no=110 then 'Banking'
                     when dep_no=130 then 'Marketing'
                     end
      where dep_no in(110,130);-----multiple row update--

select*from elevate_dep;
insert into elevate_dep(dep_no,department_name) values(140,'Sales');
insert into elevate_dep(dep_no,sr_no) values(150,20);
insert into elevate_dep(department_name,sr_no) values('Hr',40);
insert into elevate_dep(department_name,sr_no) values('office',10);

select*from elevate_dep;----automaticallu null values inserted--

commit;

create table emp_sal
(sr_no number(10), name_e varchar2(20), salary number(10) default 10000);

insert into emp_sal values (10,'Sachin',20000);
insert into emp_sal(sr_no,name_e) values (20,'salinke');---by default 10000 inserted

select*from emp_sal;

update emp_sal

set name_e='salunkhe'
where sr_no=20;

commit;

------nul values handling using general functions----------------

select employee_id,salary,commission_pct,nvl(commission_pct,0)
from employees;

select employee_id,salary,commission_pct,
nvl2(commission_pct,'has commission','no commision')
from employees;






