with cte as(
select 
 a.Product,
 a.Category,
 a.Brand,
 a.Description,
 a.Sale_Price,
 a.Cost_Price,
 a.Image_url,
 b.Date,
 b.Customer_Type,
 b.Discount_Band,
 b.Country,
 b.Units_Sold,


(a.Sale_Price * b.Units_Sold) AS revenue,
        (a.Cost_Price * b.Units_Sold) AS total_cost,
        FORMAT(b.Date, 'MMMM') AS month,
        FORMAT(b.Date, 'yyyy') AS year

from Product_data a
 join [product_sales.new] b
 ON a.Product_ID = b.Product

 )

 select *,(
1-discount*1.0/100)* revenue as discount_revenue
from cte a
join discount_data b
on a.Discount_Band = b.Discount_Band and a.month = b.Month