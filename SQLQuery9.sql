select *
from employee 
where comm=null;

select ename, sal+isnull(comm,0) as total_salary
from employee ;

select ename,sal,
sal+(sal*0.20) as inc_sal
from employee
where job ='manager';

select 'mr.' + ename + '''s total earning is' +
cast(sal+isnull(comm,0) as varchar)
as earning from employee
where job='salesman';

select 'today''s date is'+
datename(day,getdate())+' '+
datename(month,getdate())+','+
datename(year,getdate())
as today_date;


select 
min(sal) as mini_sal,
max(sal) as max_sal
from employee;

select e.*, d.dname from employee e
inner join departmentt d
on e.deptno=d.deptno
order by hiredate asc;

select min(sal) as m_s,
max(sal) as ma_s,
avg(sal) as a_s,
sum(sal) as t_s
from employee e
inner join departmentt d
on e.deptno=d.deptno
group by dname 
order by dname asc;

select d.dname,
count(*) as emp
from employee e
inner join departmentt d
on d.deptno=e.deptno
group by d.dname
having count(*) >=4;


select ename from employee
where sal>
(
select avg(sal) from employee
where  len(ename)=5);

select e.* from employee e
inner join departmentt d
on d.deptno=e.deptno 
where d.dname in('sale','hrd');

select * from employee
where deptno in
(   select deptno from departmentt where
    dname in ('sale','hrd'));


	SELECT D.LOC
FROM DEPARTMENTT D
INNER JOIN EMPLOYEE E
ON E.DEPTNO = D.DEPTNO
WHERE E.ENAME = 'WONG';

SELECT TOP 3 *
FROM EMPLOYEE
ORDER BY SAL DESC;


SELECT E.ENAME AS Employee_Name,
       M.ENAME AS Manager_Name
FROM EMPLOYEE E
INNER JOIN EMPLOYEE M
ON E.MGR = M.EMPNO;


select e.ename as emp_name,
m.ename as mng_name
from employee e
left join employee m
on e.mgr=m.empno;







