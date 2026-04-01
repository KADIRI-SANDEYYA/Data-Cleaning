create database dataset_cleaning;
use dataset_cleaning;
select * from Uncleaned_Dateset;
create table Cleaned_Dateset as select * from Uncleaned_Dateset;


-- Find the Duplicate Records
select *, row_number() over(partition by country,location,industry,total_laid_off,percentage_laid_off,date,stage,country,funds_raised) duplicates from Cleaned_Dataset;

select distinct country from Cleaned_Dataset order by 1;
select distinct company,trim(company) from Cleaned_Dataset order by 1;
select distinct company,location,industry,country,stage from Cleaned_Dataset order by company,location,industry,country,stage asc;
alter table Cleaned_Dataset modify industry text after location;
alter table Cleaned_Dataset modify percentage_laid_off text after total_laid_off;
alter table Cleaned_Dataset drop column date_added;
alter table Cleaned_Dataset modify country text after stage;
select total_laid_off from Cleaned_Dataset where total_laid_off ='null';
select total_laid_off from Cleaned_Dataset where total_laid_off is null;
update Cleaned_Dataset set total_laid_off=0 where total_laid_off='null';
update Cleaned_Dataset set percentage_laid_off=0 where percentage_laid_off='null';
update Cleaned_Dataset set date=date_format(date,'%d-%m-%Y');
update Cleaned_Dataset set date =str_to_date(date,'%d-%m-%Y');
update Cleaned_Dataset set date=date_format(str_to_date(date,'%Y-%m-%d'),'%d-%m-%Y');
alter table Cleaned_Dataset
modify column company varchar(100),
modify column location varchar(255),
modify column industry varchar(100),
modify column total_laid_off decimal(10,2),
modify column percentage_laid_off decimal(10,2),
modify column date date,
modify column stage varchar(50),
modify column country varchar(100),
modify column funds_raised int;

-- Dataset After Cleaning 
select * from Cleaned_Dataset;




