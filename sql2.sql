create table EMP(
empno int unique not null,
ename varchar,
job varchar,
hiredate date,
mgr numeric,
salary numeric,
depno numeric
)

SELECT *
FROM EMP

insert into EMP values(7367,'SMITH','CLARK','17-DEC-80','7902','800','20');
insert into EMP values(7499,'ALLEN','SALESMAN','20-FEB-81','7128','1600','30');
insert into EMP values(7521,'WARD','SALESMAN','22-FEB-81','7698','300','30');
insert into EMP values(7566,'JONES','MANAGER','02-APR-81','7839','1400','20');
insert into EMP values(7654,'MARTIN','SALESMAN','28-SEP-81','7698','1260','30');
insert into EMP values(7698,'BLAKE','MANAGER','01-MAY-81','7839','2850','20');
insert into EMP values(7782,'CLARK','MANAGER','14-APR-82','7839','2450','20');
insert into EMP values(7788,'SCOTT','ANALYST','19-APR-87','7566','3000','20');
insert into EMP values(7839,'KING','PRESIDENT','17-NOV-81','7830','5000','10');
insert into EMP values(7844,'TURNER','SALESMAN','18-SEP-81','7777','1500','30')


select *
from emp
where depno != 10

select ename, salary, salary+salary*0.2 as hike_salary
from emp

select ename, job, empno,salary, hiredate
from emp

select ename, salary
from emp

select ename, job, salary, salary*6 as half_term
from emp

SELECT ename, salary, salary - salary * 10 / 100 AS "SAL_AFTER_DEDUCTION"
FROM EMP

select ename, salary, salary -salary * 20/100 as salary_ded_20
from emp

select ename, job, salary -salary * 100/100 as penality_of_salary
from emp

select ename, empno, job, hiredate, salary, salary + salary * 0.5 as salary_increment, salary - salary * 0.15 as salary_deduction
from emp

select ename, salary
from emp
where salary > (select salary from emp where ename = 'BLAKE')

select ename, salary
from emp
where salary < (select salary from emp where ename = 'KING')

select ename, depno
from emp
where depno = (select depno from emp where ename = 'JONES')

select ename, job
from emp
where job = (select job from emp where ename = 'CLARK')

select ename, empno, salary * 12 as annual_salary
from emp
where salary * 12 > (select salary * 12 from emp where ename = 'CLARK')

select ename, hiredate
from emp
where hiredate < (select hiredate from emp where ename = 'SCOTT')

select ename, hiredate
from emp
where hiredate > (select hiredate from emp where ename = 'KING')

SELECT ename, salary
FROM emp
WHERE salary < (SELECT salary FROM emp WHERE empno = 7839);


select ename
from emp
where hiredate < (select hiredate from emp where ename = 'MILLER')

select ename, empno
from emp
where salary > (select salary from emp where ename = 'ALLEN')

select ename, depno
from emp
where depno = (select depno from emp where ename = 'JONES')

select ename, job
from emp
where job = (select job from emp where ename = 'BLAKE')


select ename
from emp
where depno = (select depno from emp where ename = 'SCOTT')

SELECT ename, salary
FROM emp
WHERE ename IN ('TURNER', 'JONES');


select ename, salary 
from emp
where salary > (select salary from emp where ename = 'TURNER') 
AND salary < (select salary from emp where ename = 'SCOTT')


SELECT *
FROM EMP
WHERE DEPNO = 20
AND JOB = (SELECT JOB FROM EMP WHERE ENAME = 'SMITH');


select * 
from emp
where job = (select job from emp where ename = 'TURNER')


select ename, salary, salary * 12 as annual_salary
from emp
where salary < (select salary from emp where ename = 'BLAKE') and salary > 1500;

select *
from emp
where salary > (select salary from emp where ename = 'CLARK') 
and salary < (select salary from emp where ename = 'KING')



select ename
from emp
where ename like 'S%' AND DEPNO = (SELECT DEPNO FROM EMP WHERE ENAME = 'BLAKE')


SELECT ENAME
FROM emp
WHERE ename LIKE '%A%'


SELECT ENAME
FROM emp
WHERE ename LIKE '%A%'


select *
from emp
where job = 'SALESMAN' and depno = 30

SELECT *
FROM EMP
WHERE MGR IS NULL;


select ENAME,job
from emp
where job = 'SALESMAN' AND DEPNO = 30 AND SALARY > 1000

SELECT *
FROM EMP
WHERE ENAME LIKE 'J%' AND ENAME LIKE '%S';

SELECT * 
FROM EMP

SELECT *
FROM EMP
WHERE DEPNO NOT IN (10,20)

SELECT *
FROM EMP
WHERE ENAME NOT LIKE 'B%'

SELECT ENAME
FROM EMP
WHERE JOB = 'SALESMAN' AND DEPNO = 30 AND SALARY > 800

SELECT ENAME
FROM EMP
WHERE ENAME LIK '%M' OR 'J%'


select ename
from emp
where salary >  all (select salary from emp where depno =20)


SELECT * 
FROM EMP

select ename
from emp
where salary >  any (select salary from emp where depno =20)


SELECT *
FROM EMP
WHERE HIREDATE > ALL
      (SELECT HIREDATE
       FROM EMP
       WHERE JOB = 'CLERK');

SELECT ENAME, SALARY,job
FROM EMP
WHERE SALARY < ANY
      (SELECT SALARY
       FROM EMP
       WHERE JOB = 'MANAGER');


SELECT ENAME, HIREDATE,JOB
FROM EMP
WHERE HIREDATE < ALL
      (SELECT HIREDATE
       FROM EMP
       WHERE JOB = 'MANAGER');



SELECT ENAME
FROM EMP
WHERE HIREDATE > ALL
      (SELECT HIREDATE
       FROM EMP
       WHERE JOB = 'MANAGER')
AND SALARY > ALL
      (SELECT SALARY
       FROM EMP
       WHERE JOB = 'CLERK');


SELECT *
FROM EMP
WHERE JOB = 'CLARK'
AND HIREDATE < ANY
    (SELECT HIREDATE
     FROM EMP
     WHERE JOB = 'MANAGER')

select depno, count(*)
from emp 
where depno=20
group by depno

select job, count(*)
from emp 
group by job



select job, count(*)
from emp 
where job = 'MANAGER'
group by job


SELECT DEPNO, COUNT(*) AS EMP_COUNT
FROM EMP
WHERE JOB <> 'PRESIDENT'
GROUP BY DEPNO;

SELECT JOB, SUM(SALARY) AS TOTAL_SAL
FROM EMP
GROUP BY JOB;

SELECT DEPNO, COUNT(*) AS EMP_COUNT
FROM EMP
WHERE JOB = 'MANAGER'
GROUP BY DEPNO;

select salary, count(*)
from emp
group by salary


SELECT JOB, SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY JOB;

SELECT DEPNO, COUNT(*) AS EMP_COUNT
FROM EMP
WHERE JOB = 'MANAGER'
GROUP BY DEPNO;

SELECT DEPNO, AVG(SALARY) AS AVG_SALARY
FROM EMP
WHERE DEPNO <> 20
GROUP BY DEPNO

SELECT JOB, COUNT(*)
FROM EMP
WHERE ENAME LIKE '%A%'
GROUP BY JOB;


SELECT DEPNO,
COUNT(*), AVG(SALARY)
FROM EMP
WHERE SALARY > 2000
GROUP BY DEPNO

SELECT JOB,
       COUNT(*) AS EMP_COUNT,
       SUM(SALARY) AS TOTAL_SAL
FROM EMP
WHERE SALARY > 1200
GROUP BY JOB
HAVING SUM(SALARY) > 3800;

SELECT DEPNO, COUNT(*) AS EMP_COUNT
FROM EMP
WHERE JOB = 'SALESMAN'
GROUP BY DEPNO
HAVING COUNT(*) = 4;

SELECT * 
FROM EMP

SELECT JOB, MAX(SALARY)
FROM EMP
GROUP BY JOB
HAVING MAX(SALARY) > 2600;

SELECT SALARY
FROM EMP
GROUP BY SALARY
HAVING COUNT(SALARY) > 1;


SELECT HIREDATE
FROM EMP
GROUP BY HIREDATE
HAVING COUNT(HIREDATE) > 1;

SELECT DEPNO, AVG(SALARY)
FROM EMP
GROUP BY DEPNO
HAVING AVG(SALARY) < 3000


SELECT DEPNO
FROM EMP
WHERE ENAME LIKE '%A%'
   OR ENAME LIKE '%S%'
GROUP BY DEPNO
HAVING COUNT(*) >= 3

SELECT JOB, MIN(SALARY), MAX(SALARY)
FROM EMP
GROUP BY JOB
HAVING MIN(SALARY) > 1000
   AND MAX(SALARY) < 5000


select depno, count(*)
from emp
group by depno
having count(*) > 3


select job, sum(salary)
from emp
group by job
having sum(salary) > 5000

select depno, avg(salary)
from emp
group by depno
having avg(salary) > 2000

select job, count(*)
from emp
group by job
having count(*) >= 2

select depno, max(salary) from emp
group by depno
having max(salary) > 2500

select salary, count(*) from emp
group by salary
having count(*) > 1

select job, count(*) from emp
group by job
having count(*) > 2

select depno, max(salary) from emp
group by depno
having max(salary) > 1000

select job, avg(salary) from emp
group by job
having avg(salary) < 3000


select depno, sum(salary) from emp
group by depno
having sum(salary) between 5000 and 10000

select job, count(*) from emp
where salary > 1500
group by job
having count(*) >=2

select depno, count(*) from emp
where ename like '%A%'
group by depno
having count(*) >2

select job, count(salary) from emp group by job having count(salary)>1

select hiredate, count(hiredate) from emp group by hiredate having count(hiredate) >1

