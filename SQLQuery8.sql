select count(*) as total_emp , 
avg(sal) as total_sal from employee
where deptno=20;

select ename,
sal,
sal*0.1 as pf
from employee;

select ename from employee
where datediff(year,hiredate,getdate())>2;

select * from employee
order by sal asc;

select ename,hiredate 
from employee order by hiredate desc;

select ename,
sal * 0.10 as pf,
sal * 0.50 as hra,
sal * 0.30 as da,
sal+(sal * 0.30)+(sal * 0.50) as gross
from employee
order by sal asc;


SELECT DEPTNO,
       COUNT(*) AS Total_Employees
FROM EMPLOYEE
GROUP BY DEPTNO;

select deptno,
sum(sal) as total_sal from employee 
group by deptno;

select job ,
count(*) as total_emp
from employee
group by job 
order by total_emp desc;

select job,sum(sal) as total_sal,
max(sal) as max_sal,
avg(sal) as avg_sal
from employee group by job;

select sum(sal) as total_sal,
max(sal) as max_sal,
avg(sal) as avg_sal
from employee where deptno=20;

select job,
sum(sal) as total_sal,
max(sal) as max_sal,
min(sal) as min_sal,
avg(sal) as avg_sal
from employee 
where deptno=20
group by job
having  avg(sal)>1000;




