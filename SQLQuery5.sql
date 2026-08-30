Create table employee
(
empno int primary key,
ename varchar(10),
job varchar(9),
mgr int,
hiredate date,
sal decimal(7,2),
comm decimal(7,2),
deptno int
);

create table departmentt(

deptno int not null, 
dname varchar(14) not null,
loc varchar(13) not null
);

alter table departmentt
add primary key (deptno);

select * from
INFORMATION_SCHEMA.TABLE_CONSTRAINTS
where TABLE_NAME='employee';

alter table employee
add constraint fk_emp
foreign key (deptno)
references departmentt(deptno);


INSERT INTO DEPARTMENTT VALUES
(10,'HRD','HOUSTON'),
(20,'RESEARCH','DALLAS'),
(30,'SALES','CHICAGO'),
(40,'OPERATION','BOSTON');

INSERT INTO EMPLOYEE VALUES
(7369,'SMITH','CLERK',7902,'1988-12-17',1000,NULL,20),

(7499,'ALLEN','SALESMAN',7698,'1989-02-20',1600,300,30),

(7521,'WARD','SALESMAN',7698,'1989-02-22',1250,500,30),

(7566,'JONES','MANAGER',7839,'1989-04-02',2975,NULL,20),

(7654,'MARTI','SALESMAN',7698,'1989-09-28',1250,1400,30),

(7698,'BLAKE','MANAGER',7839,'1989-05-01',2850,NULL,30),

(7782,'CLARK','MANAGER',7839,'1989-06-09',2450,NULL,10),

(7788,'WONG','ANALYST',7566,'1987-04-19',3000,NULL,20),

(7839,'KING','PRESIDENT',NULL,'1989-11-17',5000,NULL,10),

(7844,'TURN','SALESMAN',7698,'1989-09-08',1500,0,30),

(7876,'ADAM','CLERK',7788,'1987-05-23',1100,NULL,20),

(7900,'JAMES','CLERK',7698,'1989-12-03',950,NULL,30),

(7902,'FORD','ANALYST',7566,'1989-12-03',3000,NULL,20),

(7934,'MILLE','CLERK',7782,'1986-01-23',1300,NULL,10);

select * from departmentt;
select * from employee;

select e.ename,e.deptno,d.dname
from employee E
inner join departmentt D
on E.deptno=D.deptno;

select distinct e.job,
e.deptno
from employee E
INNER JOIN departmentt D
on e.deptno=d.deptno
where e.deptno=30;


SELECT E.ENAME,
       D.DNAME,
       D.LOC
FROM EMPLOYEE E
INNER JOIN DEPARTMENTT D
ON E.DEPTNO = D.DEPTNO
WHERE E.COMM IS NOT NULL
AND E.COMM > 0;


SELECT E.ENAME,D.DNAME
FROM EMPLOYEE E
INNER JOIN DEPARTMENTT D
ON E.DEPTNO=D.DEPTNO
WHERE E.ENAME LIKE '%A%';

