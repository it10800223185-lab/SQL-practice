CREATE TABLE ITEMM(

I_NO INT PRIMARY KEY CHECK(I_NO BETWEEN 1 AND 1000),
I_NAME VARCHAR(20) NOT NULL CHECK (I_NAME=UPPER(I_NAME)),
I_PRICE DECIMAL(5,2) CHECK (I_PRICE BETWEEN 1.00 AND 25.95),
I_QTY INT CHECK(I_QTY>=1)
);

create table dummy_item1(
   i_no int primary key check (i_no between 1 and 1000),
   i_name varchar(20) not null check (i_name=upper(i_name)),
   i_price decimal(5,2) check (i_price between 1.00 and 25.95),
   i_qty int check (i_qty >=1)

);

CREATE TABLE DUMMY_ITEM2 (
    Item_no INT PRIMARY KEY CHECK (Item_no BETWEEN 1 AND 1000),

    Item_name VARCHAR(20) NOT NULL
    CHECK (Item_name = UPPER(Item_name)),

    Item_price DECIMAL(5,2)
    CHECK (Item_price BETWEEN 1.00 AND 25.95),

    Item_quantity INT
    CHECK (Item_quantity >= 1)
);

EXEC sp_help ITEM;


SELECT name
FROM sys.key_constraints
WHERE type = 'PK'
AND parent_object_id = OBJECT_ID('ITEM');

ALTER TABLE ITEM
DROP CONSTRAINT PK__ITEM__BB7CCBCC8C797958 ;


alter table item
add primary key(i_no);


select * from ITEMM;

create table customerr(
     cust_no int unique  not null ,
	 cust_name varchar(20) not null check (cust_name=upper(cust_name)),
	 state varchar(2) check (state in ('wb','up','ap')) default 'wb'

);

insert into itemm values
(1,'sword',2.25,50),
(2, 'NUT', 5.00, 110),
(3, 'BOLT', 3.99, 75),
(4, 'HAMMER', 9.99, 125),
(5, 'WASHER', 1.99, 100),
(6, 'NAIL', 1.00, 300),
(7,'Axe',3.55,25),
(8,'Scissor',2.19,15);

select * from itemm;

insert into customerR values
(1001,'PRAKASH','UP'),
(1002,'MUKESH','AP'),
(1003,'MURTI','UP'),
(1004,'RANJAN','WB');

insert into dummy_item2 
select 
i_no,
i_name,
i_price,
i_qty
from itemm; 

select * from dummy_item2;