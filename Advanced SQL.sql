use pwskills;
CREATE TABLE Products (ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2));

INSERT INTO Products VALUES
(1, 'Keyboard', 'Electronics', 1200),
(2, 'Mouse', 'Electronics', 800),
(3, 'Chair', 'Furniture', 2500),
(4, 'Desk', 'Furniture', 5500);

select * from products;

use pwskills;
CREATE TABLE Sales__ (SaleID INT PRIMARY KEY,
    ProductID INT,
    Quantity INT,
    SaleDate DATE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID));

INSERT INTO Sales__ VALUES
(1, 1, 4, '2024-01-05'),
(2, 2, 10, '2024-01-06'),
(3, 3, 2, '2024-01-10'),
(4, 4, 1, '2024-01-11');

select * from sales__;

## Question 6  Write a CTE to calculate the total revenue for each product (Revenues = Price × Quantity), and return only products where  revenue > 3000.

with total_revenue as( select
p.productID, p.productname, p.price, s.quantity,
(p.price*s.quantity) as Revenue 
from products p
join sales__ s 
on p.productid = s.productid)
select productid,
productname,
revenue
from total_revenue
where revenue >3000;

##Question 7 Create a view named vw_category summary that shows: Category, TotalProducts, AveragePrice.

create view vw_categorysummary as
select category, count(productid) as totalproducts,
(avg(price)) as avg_price
from products 
group by category;

select * from vw_categorysummary;

## Question 8  Create an updatable view containing ProductID, ProductName, and Price. Then update the price of ProductID = 1 using the view.
create view product_id as
select 
productid,
productname,
price
from products;

update product_id
set price = 1500 
where productid = 1;

select * from product_id;

## Question 9 Create a stored procedure that accepts a category name and returns all products belonging to that category.
delimiter $$

create procedure Products_category(in category_name varchar (50))
begin 
select 
productid,
productname,
category,
price
from products
where category =category_name;
end$$

delimiter ;

call products_category("furniture");

##Question 10 Create an AFTER DELETE trigger on the products table that archives deleted product rows into a new table productarchive. The archive should store ProductID, ProductName, Category, Price, and DeletedAttimestamp.

 CREATE TABLE ProductArchive (
    ProductID INT,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    DeletedAt TIMESTAMP);
    
Delimiter &&

Create trigger trg_after_delete_products
after delete ON Products
For each row
BEGIN
INSERT INTO ProductArchive
(ProductID, ProductName, Category, Price, DeletedAt)
VALUES
(OLD.ProductID, OLD.ProductName, OLD.Category, OLD.Price, NOW());
END &&

DELIMITER ;



