create database datacleaning;
use datacleaning;
-- This is Unorganised Dataset
select * from data_cleaning_dataset;

-- From here I am going to convert the Unorganised Dataset to Organised Dataset
create table clean_sales_data as select * from data_cleaning_dataset;
select * from clean_sales_data;

-- Find Duplicates Sales -id
select *,row_number() over(partition by sale_id) as duplicates from clean_sales_data order by duplicates;
set sql_safe_updates=0;

-- To Modify the date format here 
update clean_sales_data set order_date=replace(order_date,'/','-');
update clean_sales_data set order_date=str_to_date(order_date,'%Y-%m-%d');
update clean_sales_data set order_date=date_format(str_to_date(order_date,'%Y-%m-%d'),'%d-%m-%Y');


-- To Modify Customer names as Sandeiah K in null values
select customer_name from clean_sales_data where customer_name='';
update clean_sales_data set customer_name='Sandeiah K' where customer_name='';
select * from clean_sales_data;

-- To Modify product name
select distinct product_name from clean_sales_data order by product_name;

-- To Modify Quantity
select * from clean_sales_data;
update clean_sales_data set quantity=(
case 
when quantity in ('one','one0') then 1
when quantity = 'two' then 2
else quantity
end
);

-- To Recalcualte the total amount 
select * from clean_sales_data;
alter table clean_sales_data
add Total_Revenue decimal(10,2) after Total_Amount;
update clean_sales_data set Total_Revenue = (Quantity*Unit_Price);
alter table clean_sales_data drop column Total_Amount;
alter table clean_sales_data rename column Total_Revenue to Total_Amount;


-- To Modify Payment Method
select * from clean_sales_data;
update clean_sales_data set payment_method=(
case
when payment_method='' then 'Wallet'
when payment_method in ('Cash','Cahs') then 'Cash'
else payment_method
end
);

-- To Modify Delivery Status
update clean_sales_data set delivery_status='Processing' where delivery_status='';
update clean_sales_data set delivery_status=(
case
when delivery_status='Canceled' then 'Cancelled'
when delivery_status='Pending' then 'Pending'
when delivery_status in ('delivered','Delivereed') then 'Delivered'
when delivery_status='Processing' then 'Processing'
end
);

-- To Modify City 
select city from clean_sales_data order by city;
update clean_sales_data set city=(
case
when city in ('Ahemdabad','Ahmedabad','Ahmedabad City') then 'Ahemdabad'
when city in ('Bangalore','Banglore','bengaluru') then 'Bengaluru'
when city in ('Bezawada','Vijay wada','Vijayawada') then 'Vijayawada'
when city in ('Bho pal','Bhopal','Bhopal City') then 'Bhopal'
when city in ('Chen nai','Chennai','City') then 'Chennai'
when city in ('Coimba tore','Coimbatore') then 'Coimbatore'
when city in ('Delhi','Delhi NCR','New Delhi') then 'New Delhi'
when city in ('Gun tur','Guntur','Guntur City') then 'Guntur'
when city in ('Hyd','Hyderabad') then 'Hyderabad'
when city in ('Indo re','Indore','Indore City') then 'Indore'
when city in ('Jai pur','Jaipur','Jaipur City') then 'Jaipur'
when city in ('Kochi','Kochi City','Kochin','cochin') then 'Kochi'
when city in ('Kolk ata','Kolkata','Calcutta') then 'Kolkata'
when city in ('Kovai') then 'Kovai'
when city in ('madura i','Madurai','Madurai City') then 'Madurai'
when city in ('Mum bai','Mumbai','Mumbai City') then 'Mumbai'
when city in ('Nag pur','Nagpur','Nagpur City') then 'Nagpur'
when city in ('Orugallu','Wara ngal','Warangal') then 'Warangal'
when city in ('Poona','Pune','Pune City') then 'Pune'
when city in ('Tiruchirapalli','Tri chy','Trichy') then 'Trichy'
when city in ('Visakha patnam','Visakhapatnam','Vizag') then 'Visakhapatnam'
else city
end
);

-- To Modify Pincode 
select * from clean_sales_data;
update clean_sales_data
set pincode =
case 
    when city='hyderabad' and pincode='' or city='hyderabad' then 500001
    when city='chennai'   and pincode='' or city='chennai' then 600001
    when city='bengaluru' and pincode='' or city='bengaluru' then 560001
    when city='mumbai'    and pincode='' or city='mumbai' then 400001
    when city='new delhi' and pincode='' or city='new delhi' then 110001
    when city='pune'      and pincode='' or city='pune' then 411001
    when city='kolkata'   and pincode='' or city='kolkata' then 700001
    when city='ahmedabad' and pincode='' or city='ahmedabad'then 380001
    when city='jaipur'    and pincode='' or city='jaipur' then 302001
    when city='kochi'     and pincode='' or city='kochi' then 682001
    when city='indore'    and pincode='' or city='indore'then 452001
    when city='bhopal'    and pincode='' or city='bhopal' then 462001
    when city='nagpur'    and pincode='' or city='nagpur' then 440001
    when city='coimbatore' and pincode='' or city='coimbatore' then 641001
    when city='vijayawada' and pincode='' or city='vijayawada' then 520001
    when city='visakhapatnam' and pincode='' or city='visakhapatnam' then 530001
    when city='trichy' and pincode='' or city='trichy' then 620001
    when city='madurai' and pincode='' or city='madurai' then 625001
    when city='warangal' and pincode='' or city='warangal' then 506001
    when city='guntur' and pincode='' or city='guntur' then 522001
    else pincode
end;

update clean_sales_data set pincode ='380001' where city ='Ahemdabad';


-- To Modify Region
update clean_sales_data
set region =
case
    when city in (
        'hyderabad','chennai','bengaluru',
        'visakhapatnam','vijayawada',
        'guntur','warangal','kochi',
        'coimbatore','kovai','madurai','trichy'
    ) then 'South'
    
    when city in (
        'mumbai','pune',
        'nagpur','ahemdabad','indore','bhopal'
    ) then 'West'
    
    when city in (
        'new delhi','jaipur'
    ) then 'North'

    when city in (
        'kolkata'
    ) then 'East'

    else 'Unknown'
end;


desc clean_sales_data;

-- To Modify the Architecture of the table

alter table clean_sales_data
modify Sale_ID int,
modify order_date date,
modify Customer_Name varchar(100),
modify Region varchar(20),
modify Product_Name varchar(100),
modify Quantity int,
modify Unit_Price decimal(10,2),
modify Total_Amount decimal(10,2),
modify Payment_Method varchar(20),
modify Delivery_Status varchar(30),
modify City varchar(100),
modify Pincode int;

desc clean_sales_data;
select * from clean_sales_data;

-- To Modify the Sale ID
alter table clean_sales_data add sales_ids int primary key auto_increment first;

alter table clean_sales_data
drop column sale_id;

alter table clean_sales_data
rename column sales_ids to Sale_ID;
