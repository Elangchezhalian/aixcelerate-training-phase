create database Movie;
use Movie;
Create table MovieBookings(BookingId int primary key,MovieName varchar(40),Genre varchar(50),Tickets int,TicketsPrice int,PaymentMethod varchar(8),Status varchar(15),Rating float);
INSERT INTO MovieBookings VALUES
(401, 'Leo', 'Action', 4, 250, 'UPI', 'Confirmed', 4.5),
(402, 'Jailer', 'Action', 2, 300, 'Card', 'Confirmed', 4.7),
(403, 'Good Night', 'Comedy', 3, 180, 'Cash', 'Cancelled', NULL),
(404, 'Vikram', 'Action', 5, 280, 'UPI', 'Confirmed', 4.9),
(405, 'Love Today', 'Romance', 2, 200, 'UPI', 'Pending', NULL),
(406, 'Doctor', 'Comedy', 6, 220, 'Card', 'Confirmed', 4.3),
(407, 'Master', 'Action', 1, 250, 'Cash', 'Confirmed', 4.1),
(408, 'Dada', 'Romance', 4, 190, 'Card', 'Pending', NULL),
(409, 'Don', 'Comedy', 3, 210, 'UPI', 'Confirmed', 4.2),
(410, 'Kaithi', 'Thriller', 5, 260, 'UPI', 'Confirmed', 4.8);
select * from MovieBookings where Status="Confirmed" 
and Genre="Thriller" or "Action" 
and Tickets between 2 and 5 
and TicketPrice>200 and not PaymentMode="Cash";
select MovieName,Tickets,TicketPrice as Total_Amt from MovieBookings order by Total_amt desc limit 3;
select MovieName where not Ratings=null 
and not Genre="Romance" and 
MovieName like "%a%" and "___";
Insert into MovieBookings values(411,"Amaran","Action",3,280,"UPI","Pending",null);