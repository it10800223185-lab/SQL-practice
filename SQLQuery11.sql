select * from customerr
where city not in('new york' )and
grade<=100;

select * from orders 
where 
(
ord_date <> '2012-09-10' and
salesman_id <= 5005 
)
or purch_amt<=1000;

select salesman_id,
name,city,comm from salesman
where comm >0.10 
and comm<0.12;

select * from orders where
purch_amt<200 or not
(
ord_date>='2012-02-10' and
customer_id<3009);

select * from orders
where not
(
(ord_date='2012-08-17' AND purch_amt<1000)
OR
(customer_id >3005 And purch_amt<1000)
);

select * from salesman
where city in ('paris','rome');

select salesman_id,
name,
city,
comm
from salesman
where city not in ('paris','rome');

select * from customerr;

select * from customerr
where customer_id in(3007,3008,3009);

select * from salesman
where comm between 0.12 and 0.14;

SELECT *
FROM SALESMAN
WHERE NAME LIKE '[A-L]%';

select * from customerr
where cust_name like 'b%'; 

select * from salesman
where name like 'N__l%';

select * from customerr 
where grade is null;

select * from customerr 
where grade is not null;

select * from orders
where purch_amt between 500 and 4000
and 
purch_amt not in(948.50,1983.43);



