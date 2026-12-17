create database blinkit_db;
use blinkit_db;
select * from blinkit_data;
select count(*) as data_count from blinkit_data;

ALTER TABLE blinkit_data
RENAME COLUMN `Item Fat Content` TO Item_Fat_Content;

ALTER TABLE blinkit_data
RENAME COLUMN `Item Identifier` TO Item_Identifier;

ALTER TABLE blinkit_data
RENAME COLUMN `Item Type` TO Item_Type;

ALTER TABLE blinkit_data
RENAME COLUMN `Outlet Establishment Year` TO Outlet_Establishment_Year;

ALTER TABLE blinkit_data
RENAME COLUMN `Outlet Identifier` TO Outlet_Identifier;

ALTER TABLE blinkit_data
RENAME COLUMN `Outlet Location Type` TO Outlet_Location_Type;

ALTER TABLE blinkit_data
RENAME COLUMN `Outlet Size` TO Outlet_Size;

ALTER TABLE blinkit_data
RENAME COLUMN `Outlet Type` TO Outlet_Type;

ALTER TABLE blinkit_data
RENAME COLUMN `Item Visibility` TO Item_Visibility;

ALTER TABLE blinkit_data
RENAME COLUMN `Item Weight` TO Item_Weight;

alter table blinkit_data 
rename column `sales` to total_sales;

set sql_safe_updates = 0;
update blinkit_data
set Item_Fat_Content =
case
when Item_Fat_Content in ('LF','low fat') then 'LOW FAT' # HERE IS TWO VALUE  FOR CHANGE SO THAT WHY WE PUT IN
when Item_Fat_Content = 'reg' then 'REGULAR'
ELSE Item_Fat_Content
END;

select * from blinkit_data;
select sales from blinkit_data;

select cast(sum(total_sales)/100000 as decimal(10,2)) as total_sales from blinkit_data;

select cast(sum(total_sales)/100000 as decimal(10,2)) as total_sales from blinkit_data
where Item_Fat_Content = "LOW FAT";

select cast(sum(total_sales)/100000 as decimal(10,2)) as total_sales from blinkit_data
where Item_Fat_Content = "Regular";

select cast(avg(total_sales) as decimal(10,0)) as  average_sales from blinkit_data;
select count(*) as total_items from blinkit_data;

select cast(avg(rating) as decimal(10,2)) as average_rating from blinkit_data;

select Item_Fat_Content,
   cast(avg(total_sales) as decimal(10,0)) as  average_sales,
   count(*) as total_items,
   cast(avg(rating) as decimal(10,2)) as average_rating,
   cast(sum(total_sales) as decimal(10,2)) total_sales 
   from blinkit_data 
   where Outlet_Establishment_Year = 2022
   group by item_fat_content order by total_sales desc
   limit 5; 
   
SELECT 
    Outlet_Location_Type,
    CAST(COALESCE(SUM(CASE WHEN Item_Fat_Content = 'Low Fat' THEN total_sales ELSE 0 END), 0) AS DECIMAL(10,2)) AS Low_Fat,
    CAST(COALESCE(SUM(CASE WHEN Item_Fat_Content = 'Regular' THEN total_sales ELSE 0 END), 0) AS DECIMAL(10,2)) AS Regular
FROM blinkit_data
GROUP BY Outlet_Location_Type
ORDER BY Outlet_Location_Type;

select Outlet_Establishment_Year,
cast(sum(total_sales) as decimal(10,2)) as total_sales,
cast(count(*) as decimal (10,2)) as total_count,
cast(avg(rating) as decimal(10,2)) as average_rating
from blinkit_data
group by Outlet_Establishment_Year 
order by Outlet_Establishment_Year asc;

select 
outlet_size,
cast(sum( total_sales) as decimal(10,2)) as total_sales,
cast((sum(total_sales) * 100.1 / sum(sum(total_sales)) over()) as decimal(10,2)) as sales_percentage
from blinkit_data
group by outlet_size 
order by total_sales desc;

select outlet_location_type,
cast(sum(total_sales) as decimal(10,2)) as total_sales,
cast(avg(total_sales) as decimal(10,2)) as total_average,
cast(count(*) as decimal (10,2)) as total_count,
cast((sum(total_sales) * 100.0 / sum(sum(total_sales)) over()) as decimal(10,2)) as sales_percentage
from blinkit_data
where outlet_establishment_year = 2020
group by outlet_location_type
order by total_sales desc;

select outlet_type,
cast(sum(total_sales) as decimal(10,2)) as total_sales,
cast(avg(total_sales) as decimal(10,2)) as total_average,
cast(count(*) as decimal (10,2)) as total_count,
cast((sum(total_sales) * 100.1 / sum(sum(total_sales)) over()) as decimal(10,2)) as sales_percentage
from blinkit_data
group by outlet_type
order by total_sales desc;