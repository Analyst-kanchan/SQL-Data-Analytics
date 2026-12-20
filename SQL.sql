create table emp(
empno int unique not null,
ename varchar,
job varchar,
hiredate date,
mgr numeric,
salary numeric,
depno numeric
)

SELECT *
FROM emp

insert into employeedata values(7369,'SMITH','CLARK','17-DEC-80','7902','800','20');
insert into employeedata values(7499,'ALLEN','SALESMAN','20-FEB-81','7128','1600','30');
insert into employeedata values(7521,'WARD','SALESMAN','22-FEB-81','7698','300','30');
insert into employeedata values(7566,'JONES','MANAGER','02-APR-81','7839','1400','20');
insert into employeedata values(7654,'MARTIN','SALESMAN','28-SEP-81','7698','1260','30');
insert into employeedata values(7698,'BLAKE','MANAGER','01-MAY-81','7839','2850','20');
insert into employeedata values(7782,'CLARK,'MANAGER','09-JUN-81','7839','2450','20');



