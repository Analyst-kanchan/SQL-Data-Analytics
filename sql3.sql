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


select employee.ename, manager.ename
from emp employee join emp manager
on employee.mgr=manager.empno


SELECT e.ename
FROM emp e
JOIN emp m ON e.mgr = m.empno
WHERE e.salary > m.salary;

SELECT e.ename
FROM emp e
JOIN emp m ON e.mgr = m.empno
WHERE e.salary < m.salary;

SELECT e.ename
FROM emp e
JOIN emp m ON e.mgr = m.empno
WHERE e.salary = m.salary;

SELECT e.ename
FROM emp e
JOIN emp m ON e.mgr = m.empno
WHERE e.hiredate < m.hiredate;


SELECT e.ename
FROM emp e
JOIN emp m ON e.mgr = m.empno
WHERE e.hiredate > m.hiredate;


SELECT e.ename
FROM emp e
JOIN emp m ON e.mgr = m.empno
WHERE m.hiredate < DATE '1981-01-01';


SELECT e.ename
FROM emp e
JOIN emp m ON e.mgr = m.empno
WHERE m.salary > 2000
  AND m.depno = 30;

SELECT e.ename AS employee_name,
       e.salary AS employee_salary,
       m.ename AS manager_name,
       m.salary AS manager_salary
FROM emp e
JOIN emp m ON e.mgr = m.empno
ORDER BY e.salary DESC;



SELECT e.ename
FROM emp e
JOIN emp m ON e.mgr = m.empno
WHERE m.job = 'ANALYST';

select ename from emp where salary > all (select salary from emp where depno = 20)

select ename from emp where salary > any (select salary from emp where depno = 20)

SELECT ENAME FROM EMP WHERE SALARY > ALL (SELECT SALARY FROM EMP WHERE JOB = 'SALESMAN');

SELECT * FROM EMP WHERE HIREDATE > ALL (SELECT HIREDATE FROM EMP WHERE JOB = 'CLARK')

select ename, salary from emp  where salary < any (select salary from emp where job = 'MANAGER')

SELECT ENAME, HIREDATE FROM EMP WHERE HIREDATE < ALL (SELECT HIREDATE FROM EMP WHERE JOB = 'MANAGER')

SELECT ENAME FROM EMP WHERE HIREDATE > ALL (SELECT HIREDATE FROM EMP WHERE JOB = 'MANAGER') AND 
SALARY > ALL (SELECT SALARY FROM EMP WHERE JOB = 'CLARK')

SELECT * FROM EMP WHERE JOB = 'CLERK' AND HIREDATE < ANY (SELECT HIREDATE FROM EMP
    WHERE JOB = 'SALESMAN');

select ename from emp where hiredate = (select max(hiredate) from emp)


select ename, length(ename)
from emp