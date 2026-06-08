
select *
from stores
where Store_City='Guadalajara'
select
p.Product_Name ,
p.Product_Category ,
sum(s.units ) as total_units
from products p join sales s
on p.product_id=s.Product_ID
group by p.Product_Name,p.Product_Category
order by total_units desc

select top 10
store_name,
store_city,
sum   (units) as total_units
from  stores st join sales s
on    st.Store_ID = s.Store_ID
where year(convert(date,s.Date,103))=2022
group by st.Store_Name,st.Store_City
order by  total_units desc  

select p.product_name ,
       p.product_category,
       sum(units) as total_units,
       count(s.sale_id) as total_count
from   products p join sales s
on     p.product_id = s.Product_ID
group by p.product_name ,
       p.product_category
order by total_units desc

select store_name,
       store_city,
       store_location,
       sum(units) as total_units,
       count(distinct st.Store_ID) as count_store
from   stores st join sales s
on     st.Store_ID = s.Store_ID 
group by  store_name, store_city, store_location 
order by  total_units  desc   
        
select st.store_name,
       p.product_name,
       v.stock_on_hand
from stores st join inventory v
on   st.Store_ID = v.store_id
     join products p
on   v.Product_ID = p.Product_ID
order by v.Stock_On_Hand
       
SELECT
    p.Product_Category,
    SUM(CASE
             WHEN MONTH(CONVERT(DATE, s.Date, 103)) IN (1,2,3) 
             THEN s.Units 
             ELSE 0 
        END)AS sales_Q1,
    SUM(CASE 
             WHEN MONTH(CONVERT(DATE, s.Date, 103)) IN (10,11,12) 
             THEN s.Units 
             ELSE 0 
             END) AS sales_Q4
FROM sales s
     JOIN products p ON s.Product_ID = p.Product_ID
WHERE YEAR(CONVERT(DATE, s.Date, 103)) = 2022
GROUP BY p.Product_Category
ORDER BY sales_Q1 DESC;

WITH monthly_sales AS (
    SELECT
        MONTH(CONVERT(DATE, s.Date, 103)) AS nu_ofthe_month,
        DATENAME(MONTH, CONVERT(DATE, s.Date, 103)) AS name_of_the_month,
        SUM(s.Units) AS total_units
    FROM sales s
    WHERE YEAR(CONVERT(DATE, s.Date, 103)) = 2022
    GROUP BY
        MONTH(CONVERT(DATE, s.Date, 103)),
        DATENAME(MONTH, CONVERT(DATE, s.Date, 103))
)
SELECT
    nu_ofthe_month,
    name_of_the_month,
    total_units,
    LAG(total_units) OVER (ORDER BY   nu_ofthe_month) AS sales_last_month,
    ROUND(
        (total_units - LAG(total_units) OVER (ORDER BY   nu_ofthe_month)) * 100.0
        / LAG(total_units) OVER (ORDER BY   nu_ofthe_month),
    1) AS persnt_of_gross
FROM monthly_sales
ORDER BY nu_ofthe_month ;
     


