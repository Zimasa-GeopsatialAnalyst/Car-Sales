select *
from car_sales.sales.cars;

SELECT SaleDate,
DAYNAME(TRY_TO_TIMESTAMP_NTZ(saledate, 'DY MON DD YYYY HH24:MI:SS')) AS day_name,
YEAR(TRY_TO_TIMESTAMP_NTZ(saledate, 'DY MON DD YYYY HH24:MI:SS')) AS Year_Of_Sales,
CAST(TRY_TO_TIMESTAMP_NTZ(saledate, 'DY MON DD YYYY HH24:MI:SS') AS DATE) AS sale_date,
TO_CHAR(TRY_TO_TIMESTAMP_NTZ(saledate, 'DY MON DD YYYY HH24:MI:SS')::TIME) AS sale_time,


------Replacing null on Transmition column

COALESCE(transmission,'No Model' ) AS transmission,
Ifnull (make,'Audi'),
ifnull(model,'None'),
ifnull(trim,'Not Specified'),
ifnull(body,'Not Specified'),

------Groupby
sum(sellingprice) as Sum_of_sales,
make,
model,
group by make,model,


-----Additional columns to be included 
make,trim,state,odometer,seller,sellingprice,year
FROM car_sales.sales.cars;