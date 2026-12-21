create database food;
use food;
create table fd(OrderID int primary key,CustomerName char(50),Restaurant char(40),Amount int,DeliveryFee int,Status char(15),Rating float);
INSERT INTO fd(OrderID, CustomerName, Restaurant, Amount, DeliveryFee, Status, Rating)
VALUES
    (301, 'Arun', 'Pizza Hub', 850, 40, 'Delivered', 4.5),
    (302, 'Priya', 'Burger King', 450, 30, 'Delivered', 4.2),
    (303, 'Kavin', 'Spice Kitchen', 1200, 50, 'Cancelled', NULL),
    (304, 'Divya', 'Pizza Hub', 950, 40, 'Delivered', 4.8),
    (305, 'Ravi', 'Royal Biryani', 650, 35, 'Pending', NULL),
    (306, 'Meena', 'Burger King', 300, 25, 'Delivered', 3.8),
    (307, 'Suresh', 'Spice Kitchen', 1500, 60, 'Delivered', 4.9),
    (308, 'Kavya', 'Royal Biryani', 750, 35, 'Cancelled', NULL),
    (309, 'Rajesh', 'Pizza Hub', 1800, 70, 'Delivered', 4.7),
    (310, 'Anitha', 'Spice Kitchen', 550, 30, 'Pending', NULL);
select * from fd where Amount between 500 and 1500 
and Status="Delivered" and Rating>=4.5 
and not Restaurant="Burger king";
select CustomerName,Restaurant,(Amount+DeliveryFee) 
as Total_Payable from fd 
order by Total_Payable desc limit 3;
select * from fd where RestaurantName like "p%" or "%Kitchen" 
and not rating=null and DeliveryFee>30 
order by Rating desc,Amount asc;
delete from fd where Status="Cancelled" and Rating=NULL and Amount<1000;