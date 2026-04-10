SELECT * FROM yaya_solo_project.`nyserda_new_york_offshore_wind_supply_chain_dataset (1)`;

create table supply_chain_dataset like yaya_solo_project.`nyserda_new_york_offshore_wind_supply_chain_dataset (1)`;

select *
from supply_chain_dataset;
insert into supply_chain_dataset
select*
from yaya_solo_project.`nyserda_new_york_offshore_wind_supply_chain_dataset (1)`;

-- remove duplicate
select *,
row_number() over(partition by 'organization name','organization type(main category)',Website,country)as row_numb
from supply_chain_dataset;

with remove_dupplicate as
(select *,
row_number() over(partition by 'organization name','organization type(main category)',Website,country,Email,
'Contact First Name')as row_numb
from supply_chain_dataset)
select *
from remove_dupplicate
where row_numb >1;
select *
from supply_chain_dataset
where `organization name`= 'Cold spring construction Co.';

select distinct `organization name`
from supply_chain_dataset
order BY `organization name` ASC ;

SELECT *
FROM supply_chain_dataset
WHERE `organization name`= 'Notias construction Inc.';

with remove_dupplicate as
(select *,
row_number() over(partition by 'organization name','organization type(main category)',Website,country,Email,
'Contact First Name')as row_numb
from supply_chain_dataset)
DELETE
from remove_dupplicate
where row_numb >1;

CREATE TABLE `supply_chain_dataset2` (
  `Organization Name` text,
  `Organization Type (Main Category)` text,
  `Organization Type (Sub-categories)` text,
  `Website` text,
  `Country` text,
  `State or Province` text,
  `City` text,
  `Street Address 1` text,
  `Street Address 2` text,
  `Postal Code` int DEFAULT NULL,
  `Contact First Name` text,
  `Contact Last Name` text,
  `Email` text,
  `Phone_1` text,
  `Organization Bio` text,
  `Certified MWBE` text,
  `Certified_SDVOB` text,
  `US_Steel` text,
  `Georeference` text,
  `row_numb` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
select *
from supply_chain_dataset2;

insert into supply_chain_dataset2
select *,
row_number() over(partition by 'organization name','organization type(main category)',Website,country,Email,
'Contact First Name')as row_numb
from supply_chain_dataset;
DELETE
from supply_chain_dataset2
where row_numb >1;
select *
from supply_chain_dataset2
where row_numb >1;
-- standadize
select distinct Country
from supply_chain_dataset2;
update supply_chain_dataset2
set country= 'USA'
WHERE COUNTRY= 'united states';

select *
from supply_chain_dataset2;

select distinct  city
from supply_chain_dataset2
order by city desc;
update  supply_chain_dataset2
set `State or Province`= 'New York'
where `State or Province` = 'Ny' or `State or Province`='NY - New York' ;

update  supply_chain_dataset2
set `State or Province`= 'New Jersey'
where`State or Province`='NJ';

update  supply_chain_dataset2
set city= 'Brooklyn'
where city='Brooklym';
update  supply_chain_dataset2
set city= 'New York'
where city = 'NY' or  city = 'NewYork';
select *
from supply_chain_dataset2
;

-- removing null values
update supply_chain_dataset2
set  `Organization Type (Main Category)`= 'Not Provided'
where `Organization Type (Main Category)`='';
select *
from supply_chain_dataset2
;
update supply_chain_dataset2
set website = 'Not provided'
where website='' or website='No website' or website='none'or website='n/a';

select *
from supply_chain_dataset2
where `Contact First Name`='';
update supply_chain_dataset2
set Email= ''
where Email='No Email';
update supply_chain_dataset2
set `Contact First Name` =''
where `Contact First Name`='Not Provided';
update supply_chain_dataset2
set `Contact Last Name` =''
where `Contact Last Name`='Not Provided';


select *
from supply_chain_dataset2;

delete
from supply_chain_dataset2
where `Contact First Name` ='' and Email= '';
alter table 
supply_chain_dataset2
drop column Phone_1;
alter table 
supply_chain_dataset2
drop column `Street Address 2`;

select *
from supply_chain_dataset2
where `Certified MWBE`=''and `Certified_SDVOB`='';
delete 
from supply_chain_dataset2
where `Contact Last Name`='';
select *
from supply_chain_dataset2;
update supply_chain_dataset2
set  `Organization Type (Sub-categories)` = 'Not Provided'
where `Organization Type (Sub-categories)`='';
delete
from supply_chain_dataset2
where `Certified MWBE`=''and `Certified_SDVOB`='';
select *
from supply_chain_dataset2;
alter table supply_chain_dataset2
drop column `Certified_SDVOB`;
alter table supply_chain_dataset2
drop column US_Steel;
alter table supply_chain_dataset2
drop column row_numb;
select *
from supply_chain_dataset2;
select *
from supply_chain_dataset2
where Georeference= ''
;
update supply_chain_dataset2
set `Street Address 1`='Not Provided'
where `Street Address 1`= '';
update supply_chain_dataset2
set Georeference= 'Not Provided'
where Georeference= '';





select `Organization Name`,
  `Organization Type (Main Category)`,
  `Organization Type (Sub-categories)`,
  `Website`,
  `Country` ,
  `State or Province`,
  `City`,
  `Street Address 1` ,
  `Postal Code` ,`Contact First Name`,`Contact Last Name`,
  `Email`,`Organization Bio`,`Certified MWBE`,`Georeference`
from supply_chain_dataset2
union all
select *
from supply_chain_dataset2
into outfile '/var/libr/mysql-files/supply_chain_dataset2.csv'
fields terminated by','
enclosed by '"'
lines terminated by'\n';


select*
from supply_chain_dataset2















