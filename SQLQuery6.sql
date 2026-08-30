select * from employee;
select * from departmentt;

select e.ename,e.job,e.deptno,d.dname
from employee E
inner join departmentt D
on E.deptno=D.deptno
where d.loc='DALLAS';

select e.ename,e.empno,m.ename,m.empno
from employee e
inner join employee m
on m.empno=e.mgr;

select e.ename as employeename,
e.empno as employeeno,
m.ename as managername,
m.empno as managerno
from employee e
left join employee m
on e.mgr=m.empno;

select e.ename,e.job,d.dname,e.sal
from employee e
inner join departmentt d
on e.deptno=d.deptno;

select ename,hiredate
from employee 
where hiredate>(select hiredate from employee where ename='blake');

select e.ename,e.hiredate,
m.ename,m.hiredate
from employee e
inner join employee m
on m.empno=e.mgr
where e.hiredate<m.hiredate;

SELECT ENAME
FROM EMPLOYEE
WHERE DEPTNO =
(
    SELECT DEPTNO
    FROM EMPLOYEE
    WHERE ENAME = 'SMITH'
);

select max(sal) from employee 
where sal< ( select max(sal) from employee );

SELECT DISTINCT SAL
FROM EMPLOYEE
ORDER BY SAL DESC
OFFSET 4 ROWS
FETCH NEXT 1 ROW ONLY;


