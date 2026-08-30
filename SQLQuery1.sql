create table tempperson (
   pid int,
   FirstNmae varchar(20),
   lastname varchar(20),
   city varchar(10),
   dob DATE,
   salary Float 
   );

   create table person(
   pid int,
   FirstNmae varchar(20),
   lastname varchar(20),
   city varchar(10),
   dob DATE,
   salary decimal(10,2)

   );

   insert into person values 
   (101,'Amal',' Biswas', 'Asansol', '1972-08-12',9000.00),
   (102, 'Tamal', 'Choudhury', 'Kolkata', '1992-02-15', 40000.58),
(103, 'Rita', 'Sen', 'Durgapur', '1986-08-12', 60000.36);

select * from person;

select * into dummyperson from person;

select * from dummyperson;


select * from sys.tables;

DROP table dummyperson;
