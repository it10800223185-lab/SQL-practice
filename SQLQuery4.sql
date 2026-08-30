update itemm
set i_qty =75
where i_no=1;

select * from itemm;

UPDATE itemm
set I_PRICE =6
where i_name ='nut';


update itemm
set i_price=i_price+(i_price*0.10);

select * from itemm;

delete  from itemm 
where i_qty=500;

delete from itemm
where i_price between 0.1 AND 1.00;

alter table customerr
add phn_no varchar(10);

select * from customer;



alter table customerr
alter column phn_no varchar(15);

select * from customerr;
