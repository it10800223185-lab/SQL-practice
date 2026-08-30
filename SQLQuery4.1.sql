select * from customerr;

EXEC sp_rename 
'CUSTOMERR.Phn_no',
'Ph_number',
'COLUMN';

alter table customerr
drop column Ph_number;

exec sp_rename
'customerr',
'customerr_subho';

select * from customerr_subho;

select * from itemm;

exec sp_rename
'itemm',
'itemm_subho';


select * from itemm_subho;

select * from 
information_schema.TABLE_CONSTRAINTS
where TABLE_NAME='itemm_subho';

truncate table customerr_subho;

select * from customerr_subho;

DROP TABLE CUSTOMERR_SUBHO;
DROP TABLE ITEMM_SUBHO;
DROP TABLE DUMMY_ITEM_1;


select * from customerr_subho;
