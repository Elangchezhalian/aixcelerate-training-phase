use products;
CREATE TABLE Products(
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Price DECIMAL(10, 2) NOT NULL,
    Stock INT NOT NULL,
    Rating DECIMAL(2, 1),
    Discount INT
);
INSERT INTO Products (ProductID, ProductName, Category, Price, Stock, Rating, Discount) VALUES
    (101, 'Samsung Phone', 'Electronics', 25000, 15, 4.5, 10),
    (102, 'Nike Shoes', 'Fashion', 3500, 25, 4.2, 15),
    (103, 'Apple iPhone', 'Electronics', 75000, 8, 4.8, NULL),
    (104, 'Puma T-Shirt', 'Fashion', 1200, 40, 3.9, 20),
    (105, 'Dell Laptop', 'Electronics', 55000, 5, 4.6, 5),
    (106, 'Wooden Chair', 'Furniture', 4500, 12, 4.1, NULL),
    (107, 'Samsung TV', 'Electronics', 42000, 0, 4.3, 12),
    (108, 'Office Table', 'Furniture', 8500, 10, 4.0, 8),
    (109, 'Adidas Shoes', 'Fashion', 5000, 18, 4.7, 10),
    (110, 'HP Laptop', 'Electronics', 48000, 7, 4.4, NULL);
select * from Products where Category = "Electronics" or "Fashion" and Price between 3000 and 60000 and Rating > 4.2 and Stock > 0;
select * from Products where Stock>1 order by Price desc limit 3; 
SELECT
    min(Price) AS MinPrice,
    max(Price) AS MaxPrice,
    round(AVG(Price), 2) AS AvgPrice,
    sum(Stock) AS TotalStock
FROM Products
WHERE Category = 'Electronics' AND Discount IS NOT NULL;
select * from Products where Products like "%S" and "%Laptop" and stock!=0;
update products
set price = price * 1.10 where category = 'Electronics' and rating > 4.4 and (discount is null or discount < 10);
delete from products where stock = 0 or (rating < 4.0 and price < 1500);