
CREATE database Amazon_Dataset;
use Amazon_Dataset;

alter table amazon_dataset.order_details
add constraint fk_order_detail_product
foreign key (productID) references products(productID);

alter table reviews 
add constraint fk_reviews_productId
foreign key (productId)
references products (productId)
on delete restrict
on update cascade;

alter table amazon_dataset.products 
add constraint fk_products_supplierId
foreign key (SupplierId)
references amazon_dataset.suppliers (supplierId)
on delete restrict
on update cascade;

-- Task 3 
SELECT City, COUNT(*) AS NumberOfCustomers
FROM Customers
GROUP BY City
ORDER BY NumberOfCustomers DESC; 
-- a)
select * from amazon_dataset.customers
where city = "East Ronald"; 
-- b)
select * from amazon_dataset.products
where Category = "Fruits";

-- Task 4
create table amazon_dataset.customer4(
CustomerID varchar(150) primary key,
name varchar(100) unique,
age int check (age>18) not null
);	
select * from amazon_dataset.customer4;

-- Task 5 
select * from amazon_dataset.products;
INSERT INTO amazon_dataset.products 
(ProductID, productName, Category, SubCategory, Priceperunit, stockquantity, SupplierID)
VALUES
("00AH2-FNKI-EITRH","Organic","Healthy","Sub-Healthy-3",390.00,490.00,"90JBF-IUEJM-DOJE068"),
("0mho-89iu-gvb6-lio","Dark Chocolate","Diary","Sub-Diary-4",400.00,450.00,"2RTHUI-45D-RTFF-890ed"),
("0REY-5Y-WBG7Y4Y-VE","Tea-Leaf","Snacks","Sub-snacks-2",200.00,245.00,"5RER-UEC-400d-ft-utyu-965");

-- Task 6
update amazon_dataset.products set StockQuantity = 550.00 where productId = "00AH2-FNKI-EITRH";
select * from amazon_dataset.products;

-- Task 7
select * from AMAZON_DATASET.suppliers;
delete from amazon_dataset.suppliers where city = "South Ana";
set sql_safe_updates = 0;

-- Task 8
-- a) 
select * from amazon_dataset.reviews;
Alter table amazon_dataset.reviews 
add constraint rating_limit
check (rating between 1 and 5);

-- b) 
select * from amazon_dataset.customers;
Alter  table amazon_dataset.customers
alter column primemember set default "No";

-- Task 9
-- a) WHERE CLAUSE:
select * from amazon_dataset.orders
where orderdate > "2024-01-01";

-- b) HAVING CLAUSE:
Select * from amazon_dataset.reviews;
select productId ,
avg(rating) as avg_rating from amazon_dataset.reviews
group by ProductID
having avg(rating) > 4;

-- c) ORDERBY AND GROUPBY CLAUSE:
SELECT PRODUCTID,
Sum(quantity) as Totalsales from amazon_dataset.order_details
group by ProductID
order by totalsales desc;

-- Task 10 
select c.customerId,c.name,
sum(o.OrderAmount) as TotalSpending,
rank() over(order by sum(o.orderamount) desc) as Rank_spended
from amazon_dataset.customers   as c inner join amazon_dataset.orders o on c.CustomerID = o.CustomerID 
group by c.customerid , c.Name
having sum(o.OrderAmount) > 5000
order by totalspending desc;

-- Task 11
select * from order_details;
-- i)
select od.orderid, 
sum(od.quantity * od.UnitPrice) as TotalRevenue
from amazon_dataset.order_details od
group by od.OrderID;

-- ii)
select c.customerid, c.name, 
count(o.orderid) as TotalOrders
from amazon_dataset.customers c 
join amazon_dataset.orders o on c.CustomerID = o.CustomerID
where o.orderdate between "2025-01-01" and "2025-12-31"
group by c.CustomerID,c.Name
order by TotalOrders desc 
limit 1;

-- iii)
SELECT supplierid, sum(stockquantity) as totalqunty from amazon_dataset.products
group by supplierid order by totalqunty desc limit 1;

-- Task 12
-- Normalization:
 select productid,category,subcategory from amazon_dataset.products;
select * from amazon_dataset.normalize_table;

-- Task 13
select * from products;
-- i)
select productId,productname,TotalRevenue
from (
select p.productid, p.productname, 
sum(od.quantity * od.unitprice) as TotalRevenue
from amazon_dataset.order_details od
join amazon_dataset.products p on od.productid = p.productid
group by p.productId, p.productname
order by totalrevenue desc) as productRevenue
LIMIT 3;
 
 -- ii)
Select customerid, name
from amazon_dataset.customers
where  customerid not in (
select customerid from amazon_dataset.orders);
 
 -- Task 14
 -- i)
 select city, 
 count(case when PrimeMember = "yes" then primemember end) as PrimeMember_Count,
 count(*)  as Total_Customers,
 100 * count(case when PrimeMember = "yes" then PrimeMember end) / count(*) as Prime_Percentage
 from amazon_dataset.customers group by city
 order by Prime_Percentage DESC; 
 
-- ii)
select p.Category,
count(od.productid) as TotalOrder
from amazon_dataset.products p 
Inner join amazon_dataset.order_details od on  p.productid = od.productid
group by p.category order by TotalOrder desc
limit 3;

