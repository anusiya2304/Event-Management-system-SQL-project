create database EMS
use EMS

--Organizer---
CREATE TABLE Organizers (
    OrganizerID INT PRIMARY KEY AUTO_INCREMENT,
    OrganizerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(15),
    Address VARCHAR(200)
);
INSERT INTO Organizers (OrganizerName, Email, Phone, Address) VALUES
('EventX Co.', 'contact1@eventx.com', '9000000001', 'Chennai'),
('Star Events', 'contact2@star.com', '9000000002', 'Bangalore'),
('Mega Events', 'contact3@mega.com', '9000000003', 'Mumbai'),
('Pro Events', 'contact4@pro.com', '9000000004', 'Delhi'),
('Elite Organizers', 'contact5@elite.com', '9000000005', 'Hyderabad'),
('Fun Times', 'contact6@funtimes.com', '9000000006', 'Pune'),
('Creative Minds', 'contact7@creative.com', '9000000007', 'Kolkata'),
('Happy Events', 'contact8@happy.com', '9000000008', 'Chennai'),
('Infinity Events', 'contact9@infinity.com', '9000000009', 'Bangalore'),
('NextGen Organizers', 'contact10@nextgen.com', '9000000010', 'Mumbai'),
('Premier Events', 'contact11@premier.com', '9000000011', 'Delhi'),
('Vibrant Events', 'contact12@vibrant.com', '9000000012', 'Hyderabad'),
('Sunshine Events', 'contact13@sunshine.com', '9000000013', 'Pune'),
('Starline Events', 'contact14@starline.com', '9000000014', 'Kolkata'),
('BlueSky Events', 'contact15@bluesky.com', '9000000015', 'Chennai'),
('Golden Events', 'contact16@golden.com', '9000000016', 'Bangalore'),
('Alpha Organizers', 'contact17@alpha.com', '9000000017', 'Mumbai'),
('Omega Events', 'contact18@omega.com', '9000000018', 'Delhi'),
('Dynamic Events', 'contact19@dynamic.com', '9000000019', 'Hyderabad'),
('Aurora Events', 'contact20@aurora.com', '9000000020', 'Pune'),
('Radiant Events', 'contact21@radiant.com', '9000000021', 'Kolkata'),
('Spark Events', 'contact22@spark.com', '9000000022', 'Chennai'),
('Peak Events', 'contact23@peak.com', '9000000023', 'Bangalore'),
('Fusion Events', 'contact24@fusion.com', '9000000024', 'Mumbai'),
('NextLevel Events', 'contact25@nextlevel.com', '9000000025', 'Delhi');

---Venue---

CREATE TABLE Venues (
    VenueID INT PRIMARY KEY AUTO_INCREMENT,
    VenueName VARCHAR(100) NOT NULL,
    Location VARCHAR(150),
    Capacity INT NOT NULL
);
INSERT INTO Venues (VenueName, Location, Capacity) VALUES
('Grand Hall', 'Chennai', 500),
('City Convention Center', 'Bangalore', 800),
('Mega Auditorium', 'Mumbai', 1000),
('Royal Banquet', 'Delhi', 400),
('Sunshine Hall', 'Hyderabad', 300),
('Lotus Arena', 'Pune', 600),
('Galaxy Center', 'Kolkata', 700),
('Star Plaza', 'Chennai', 500),
('Infinity Dome', 'Bangalore', 900),
('Aurora Hall', 'Mumbai', 350),
('Emerald Hall', 'Delhi', 450),
('Sapphire Center', 'Hyderabad', 550),
('Diamond Arena', 'Pune', 650),
('Opal Hall', 'Kolkata', 700),
('Ruby Plaza', 'Chennai', 500),
('Topaz Dome', 'Bangalore', 800),
('Citrine Hall', 'Mumbai', 400),
('Amethyst Center', 'Delhi', 600),
('Pearl Arena', 'Hyderabad', 500),
('Jade Hall', 'Pune', 350),
('Onyx Center', 'Kolkata', 450),
('Quartz Dome', 'Chennai', 600),
('Garnet Hall', 'Bangalore', 700),
('Turquoise Center', 'Mumbai', 500),
('Opal Dome', 'Delhi', 400);


--Catageroies-
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY AUTO_INCREMENT,
    CategoryName VARCHAR(100) NOT NULL UNIQUE,
    Description TEXT
);
INSERT INTO Categories (CategoryName, Description) VALUES
('Music', 'Live music concerts and festivals'),
('Sports', 'Sports events and tournaments'),
('Technology', 'Tech talks, workshops, and expos'),
('Education', 'Seminars, workshops and academic events'),
('Food & Drink', 'Food festivals and tasting events'),
('Art & Culture', 'Art exhibitions and cultural programs'),
('Business', 'Conferences, networking, and trade shows'),
('Health & Fitness', 'Marathons, yoga sessions and wellness events'),
('Comedy', 'Stand-up comedy and shows'),
('Theatre', 'Drama and stage performances'),
('Dance', 'Dance competitions and shows'),
('Film', 'Film screenings and festivals'),
('Fashion', 'Fashion shows and expos'),
('Charity', 'Fundraising and social service events'),
('Gaming', 'E-sports and gaming conventions'),
('Literature', 'Book fairs and author talks'),
('Travel', 'Travel meetups and expos'),
('Photography', 'Photography workshops and exhibitions'),
('Science', 'Science fairs and innovation events'),
('Religious', 'Religious and spiritual gatherings'),
('Kids', 'Events specially for children'),
('Motivational', 'Talks and personal development'),
('Government', 'Official and public service events'),
('Environment', 'Eco-awareness and sustainability events'),
('Other', 'Miscellaneous categories');


--events--
CREATE TABLE Events(
    EventID INT PRIMARY KEY AUTO_INCREMENT,
    EventName VARCHAR(100) NOT NULL,
    EventDate DATE NOT NULL,
    EventTime TIME NOT NULL,
    OrganizerID INT,
    VenueID INT,
    CategoryID INT,
    Description TEXT,
    FOREIGN KEY (OrganizerID) REFERENCES Organizers(OrganizerID),
    FOREIGN KEY (VenueID) REFERENCES Venues(VenueID),
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);
INSERT INTO Events (EventName, EventDate, EventTime, OrganizerID, VenueID, CategoryID) VALUES
('Tech Summit 2025', '2025-01-10', '10:00:00', 1, 1, 1),
('Music Fiesta', '2025-02-15', '18:00:00', 2, 2, 2),
('AI Workshop', '2025-03-12', '14:00:00', 3, 3, 3),
('City Marathon', '2025-04-05', '06:00:00', 4, 4, 4),
('Art Expo', '2025-04-20', '12:00:00', 5, 5, 5),
('Startup Meetup', '2025-05-02', '16:00:00', 6, 6, 9),
('Health Camp 2025', '2025-05-18', '08:00:00', 7, 7, 21),
('Food Festival', '2025-06-10', '11:00:00', 8, 8, 22),
('Webinar on Cybersecurity', '2025-06-25', '15:00:00', 9, 9, 7),
('Corporate Awards', '2025-07-05', '19:00:00', 10, 10, 12),
('Photography Expo 2025', '2025-07-20', '10:30:00', 11, 11, 25),
('Dance Night', '2025-08-01', '20:00:00', 12, 12, 15),
('Book Fair 2025', '2025-08-15', '09:30:00', 13, 13, 17),
('Gaming Fest', '2025-09-02', '13:00:00', 14, 14, 23),
('Seminar on AI', '2025-09-20', '11:00:00', 15, 15, 6),
('Marathon 2.0', '2025-10-05', '06:30:00', 16, 16, 4),
('Startup Pitch Day', '2025-10-15', '14:00:00', 17, 17, 20),
('Music Night', '2025-11-01', '19:30:00', 18, 18, 2),
('Conference on Health', '2025-11-18', '09:00:00', 19, 19, 1),
('Art Festival', '2025-11-25', '12:00:00', 20, 20, 18),
('Corporate Meetup', '2025-12-02', '16:00:00', 21, 21, 12),
('Tech Talk', '2025-12-10', '11:00:00', 22, 22, 19),
('Food Fest 2', '2025-12-18', '13:30:00', 23, 23, 22),
('Workshop on Python', '2025-12-25', '10:00:00', 24, 24, 3),
('Charity Music Show', '2025-12-30', '18:00:00', 25, 25, 11);


--attendes--
CREATE TABLE Attendees (
    AttendeeID INT PRIMARY KEY AUTO_INCREMENT,
    AttendeeName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(15)
);
INSERT INTO Attendees (AttendeeName, Email, Phone) VALUES
('Arun Kumar', 'arun1@mail.com', '8000000001'),
('Priya Sharma', 'priya2@mail.com', '8000000002'),
('Ravi Teja', 'ravi3@mail.com', '8000000003'),
('Sneha R', 'sneha4@mail.com', '8000000004'),
('Vikram S', 'vikram5@mail.com', '8000000005'),
('Asha Devi', 'asha6@mail.com', '8000000006'),
('Rohit Jain', 'rohit7@mail.com', '8000000007'),
('Meena L', 'meena8@mail.com', '8000000008'),
('Arjun Das', 'arjun9@mail.com', '8000000009'),
('Kavya R', 'kavya10@mail.com', '8000000010'),
('Vishal T', 'vishal11@mail.com', '8000000011'),
('Lakshmi P', 'lakshmi12@mail.com', '8000000012'),
('Sanjay D', 'sanjay13@mail.com', '8000000013'),
('Kiran V', 'kiran14@mail.com', '8000000014'),
('Divya M', 'divya15@mail.com', '8000000015'),
('Naveen K', 'naveen16@mail.com', '8000000016'),
('Anjali S', 'anjali17@mail.com', '8000000017'),
('Bharath G', 'bharath18@mail.com', '8000000018'),
('Deepika R', 'deepika19@mail.com', '8000000019'),
('Gopal R', 'gopal20@mail.com', '8000000020'),
('Harini K', 'harini21@mail.com', '8000000021'),
('Imran S', 'imran22@mail.com', '8000000022'),
('Jyoti P', 'jyoti23@mail.com', '8000000023'),
('Kishore L', 'kishore24@mail.com', '8000000024'),
('Lavanya T', 'lavanya25@mail.com', '8000000025');


--booking--
CREATE TABLE Bookings (
  BookingID INT PRIMARY KEY AUTO_INCREMENT,
  EventID INT,
  AttendeeID INT,
  BookingDate DATETIME DEFAULT CURRENT_TIMESTAMP,
  Status VARCHAR(20) DEFAULT 'CONFIRMED',
  FOREIGN KEY (EventID) REFERENCES Events(EventID),
  FOREIGN KEY (AttendeeID) REFERENCES Attendees(AttendeeID)
);
INSERT INTO Bookings (EventID, AttendeeID, BookingDate) VALUES
(1, 1, '2025-01-01'),
(2, 2, '2025-01-15'),
(3, 3, '2025-02-01'),
(4, 4, '2025-02-20'),
(5, 5, '2025-03-01'),
(6, 6, '2025-03-15'),
(7, 7, '2025-04-01'),
(8, 8, '2025-04-10'),
(9, 9, '2025-04-25'),
(10, 10, '2025-05-01'),
(11, 11, '2025-05-15'),
(12, 12, '2025-06-01'),
(13, 13, '2025-06-10'),
(14, 14, '2025-06-20'),
(15, 15, '2025-07-01'),
(16, 16, '2025-07-15'),
(17, 17, '2025-08-01'),
(18, 18, '2025-08-10'),
(19, 19, '2025-08-20'),
(20, 20, '2025-09-01'),
(21, 21, '2025-09-15'),
(22, 22, '2025-10-01'),
(23, 23, '2025-10-15'),
(24, 24, '2025-11-01'),
(25, 25, '2025-11-10');


--payment--
C-- payment
CREATE TABLE Payments (
  PaymentID INT PRIMARY KEY AUTO_INCREMENT,
  BookingID INT,
  PaymentDate DATE,
  Amount DECIMAL(10,2) NOT NULL,
  PaymentMethod VARCHAR(50),
  Status VARCHAR(20) DEFAULT 'PAID',
  FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID)
);


INSERT INTO Payments (BookingID, Amount, PaymentDate, PaymentMethod) VALUES
(1, 500, '2025-01-02', 'Credit Card'),
(2, 300, '2025-01-16', 'UPI'),
(3, 400, '2025-02-02', 'Net Banking'),
(4, 200, '2025-02-21', 'Credit Card'),
(5, 600, '2025-03-02', 'UPI'),
(6, 450, '2025-03-16', 'Net Banking'),
(7, 250, '2025-04-02', 'UPI'),
(8, 350, '2025-04-11', 'Credit Card'),
(9, 500, '2025-04-26', 'UPI'),
(10, 300, '2025-05-02', 'Net Banking'),
(11, 400, '2025-05-16', 'Credit Card'),
(12, 250, '2025-06-02', 'UPI'),
(13, 600, '2025-06-11', 'Net Banking'),
(14, 450, '2025-06-21', 'Credit Card'),
(15, 300, '2025-07-02', 'UPI'),
(16, 500, '2025-07-16', 'Net Banking'),
(17, 350, '2025-08-02', 'Credit Card'),
(18, 400, '2025-08-11', 'UPI'),
(19, 250, '2025-08-21', 'Credit Card'),
(20, 600, '2025-09-02', 'UPI'),
(21, 450, '2025-09-16', 'Net Banking'),
(22, 300, '2025-10-02', 'Credit Card'),
(23, 500, '2025-10-16', 'UPI'),
(24, 350, '2025-11-02', 'Credit Card'),
(25, 400, '2025-11-11', 'UPI');



--BASICS QUERIES--
select EventName,EventDate from Events 
select  OrganizerName,Email from Organizers
select* from Venues where Location="chennai"
select VenueName, Capacity from Venues where  Capacity>=600
select*from  Categories where CategoryName like"tech%"
select*from  Categories where CategoryName like"music%"
select AttendeeID, Phone from Attendees limit 10
select  CategoryName, Description from Categories
delete from Events where EventName='Corporate Meetup'

----aggregate Queries----
select count(EventID) from Events
select count(AttendeeID) from Attendees
select sum(amount) from Payments
select avg(amount) from Payments
select min(Capacity) from Venues
select max(Capacity) from Venues
select count(EventID) as event, OrganizerID from Events GROUP BY OrganizerID

---joins---
select e.EventName,o.OrganizerName,v.VenueName from Events as e inner join Organizers as o
 on e.OrganizerID=o.OrganizerID left join  Venues as v  on e.VenueID=v.VenueID
 
select e.EventName,c.CategoryName from Events as e inner join Categories as c on e.CategoryID=c.CategoryID

select a.AttendeeName, e.EventName from Attendees as a left join Bookings as b ON a.AttendeeID = b.AttendeeID
left join Events AS e ON b.EventID = e.EventID

select a.AttendeeName, e.EventName, p.PaymentMethod, p.Amount from Payments AS p
inner join Bookings AS b ON p.BookingID = b.BookingID inner join Attendees AS a ON b.AttendeeID = a.AttendeeID
inner join Events AS e ON b.EventID = e.EventID

select e.EventName, o.OrganizerName, c.CategoryName, v.VenueName from  Events AS e
inner join Organizers AS o ON e.OrganizerID = o.OrganizerID inner join Categories AS c ON e.CategoryID = c.CategoryID
inner join Venues AS v ON e.VenueID = v.VenueID

select a.AttendeeName, e.EventName, b.BookingDate, p.Status AS PaymentStatus from Attendees AS a left join Bookings
 AS b ON a.AttendeeID = b.AttendeeID left join Events AS e ON b.EventID = e.EventID
left join Payments AS p ON b.BookingID = p.BookingID

select c.CategoryName, SUM(p.Amount) AS TotalPayments from Categories AS c left join Events AS e ON c.CategoryID = e.CategoryID
left join Bookings AS b ON e.EventID = b.EventID left join Payments AS p ON b.BookingID = p.BookingID
GROUP BY c.CategoryName

select e.EventName, e.EventDate from Events AS e left join Bookings AS b ON e.EventID = b.EventID
where b.BookingID is Null


--Viewes---
create view demoview1 as select c.CategoryName, SUM(p.Amount) AS TotalPayments from Categories AS c left join Events AS e ON c.CategoryID = e.CategoryID
left join Bookings AS b ON e.EventID = b.EventID left join Payments AS p ON b.BookingID = p.BookingID
GROUP BY c.CategoryName

select * from demoview1



