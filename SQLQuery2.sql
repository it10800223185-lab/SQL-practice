select * from itemm;

select * from customerr 
where state = 'UP';

select * from customerr 
where cust_name ='Prakash';

select * from customer 
where state = 'AP' or state='wb' ;


SELECT * FROM CUSTOMER
WHERE State IN ('AP', 'WB');

select * from customerr
where state <> 'up';

select * from  itemm 
where i_name ='nail';

select * from itemm 
where i_price between 2 and 6;

select * from itemm 
where i_price NOT between 2 and 6;


select * from itemm
where  i_price > 1.00 AND i_qty<200;

select  * from itemm 
where i_name like '%o%';

select * from item
where i_name like 'a%';

select * from itemm 
where i_name like '%r';

select * from customer
order by state desc;