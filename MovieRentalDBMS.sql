create database movieRentalAssign; 
use movieRentalAssign; 

#Creating Movie, Customer, Rent tables and DueDateCalc, LateFeeCalc Procedures + Inserting data
Create table Movie (								
	MovieID varchar(10) PRIMARY KEY, 
    Title varchar(75), 
    Year YEAR(4), 
    Genre varchar(50)); 
insert into Movie values 
	("M001", "Zindagi Na Milegi Dobara", 2011, "Comedy/Drama"), 
    ("M002", "Karwaan", 2018, "Comedy/Drama"), 
    ("M003", "The Intern", 2015, "Comedy/Drama"), 
    ("M004", "The Martian", 2015, "Sci-fi/Adventure"), 
    ("M005", "CODA", 2021, "Musical/Comedy"); 
insert into Movie values 
	("M006", "Arrival", 2016, "Sci-fi/Thriller"), 
    ("M007", "Hamilton", 2020, "Musical/Drama"), 
    ("M008", "La La Land", 2016, "Musical/Romance"), 
    ("M009", "Inception", 2010, "Sci-fi/Action"),
    ("M010", "Whiplash", 2014, "Drama/Indie"); 
select * from Movie; 

Create table Customer(								
	CustomerID varchar(10) PRIMARY KEY, 
    Name varchar(50), 
    ContactNo varchar(15),
    JoinDate DATE); 
insert into Customer values 			
	("CE001", "Chinmay Ellil", "9828346578", "2023-10-15"),
    ("C002", "Rick Novak", "8017123450", "2023-03-24"),
    ("C003", "Susan Connor", "9901345787", "2023-09-12"),
    ("C004", "Margaret Adelman", "7018932375", "2023-09-02"), 
    ("HK005", "Harshita Kedia", "765498345", "2023-09-22"),
    ("C006", "Marie Broadbet", "8975768402", "2023-04-16"),
    ("C007", "Shreya Sundaram", "6893574821", "2024-09-15"), 
    ("C008", "Wahiq Iqbal", "98572957641", "2024-08-05"), 
    ("C009", "Sparsh Makharia", "8674027648", "2024-06-25"), 
    ("C010", "Shreya Agarwal", "6528596748", "2024-02-09"); 
select * from Customer; 

delimiter //
create procedure DueDateCalc (IN RentDate DATE, OUT DueDate DATE) 
	begin 
		set DueDate = DATE_ADD(RentDate, INTERVAL 14 DAY); 
	end //

delimiter // 
create procedure LateFeeCalc (IN DueDate DATE, IN ReturnDate DATE, OUT LateFee INT)
	begin 
		if ReturnDate > DueDate and ReturnDate IS NOT NULL then 
			set LateFee = DATEDIFF(ReturnDate, DueDate) * 5; 
		else
			set LateFee = 0; 
        end if; 
    end // 

Create table Rent (								
	RentID varchar(10) PRIMARY KEY, 
    MovieID varchar(10), 
    CustomerID varchar(10), 
    RentDate DATE, 
    DueDate DATE, 
    ReturnDate DATE,												
    LateFee INT Default(0),
	FOREIGN KEY (MovieID) REFERENCES Movie (MovieID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)); 

set @DueDate = "1000-01-01"; 
call DueDateCalc("2024-01-01", @DueDate); 
set @LateFee = 0; 
call LateFeeCalc(@DueDate, "2024-01-15", @LateFee); 
insert into Rent values ("R001", "M001", "CE001", "2024-01-01", @DueDate, "2024-01-15", @LateFee); 

set @DueDate = "1000-01-01"; call DueDateCalc("2024-02-01", @DueDate); 
set @LateFee = 0; call LateFeeCalc(@DueDate, "2024-02-15", @LateFee); 
insert into Rent values ("R002", "M002", "C002", "2024-02-01", @DueDate, "2024-02-15", @LateFee); 

set @DueDate = "1000-01-01"; call DueDateCalc("2024-03-01", @DueDate); 
set @LateFee = 0; call LateFeeCalc(@DueDate, "2024-03-15", @LateFee); 
insert into Rent values ("R003", "M003", "C003", "2024-03-01", @DueDate, "2024-03-15", @LateFee); 

set @DueDate = "1000-01-01"; call DueDateCalc("2024-04-01", @DueDate); 
set @LateFee = 0; call LateFeeCalc(@DueDate, "2024-04-15", @LateFee); 
insert into Rent values ("R004", "M004", "C004", "2024-04-01", @DueDate, "2024-04-15", @LateFee); 

set @DueDate = "1000-01-01"; call DueDateCalc("2024-05-01", @DueDate); 
set @LateFee = 0; call LateFeeCalc(@DueDate, "2024-05-15", @LateFee); 
insert into Rent values ("R005", "M005", "HK005", "2024-05-01", @DueDate, "2024-05-15", @LateFee);  

set @DueDate = "1000-01-01"; call DueDateCalc("2024-06-01", @DueDate); 
set @LateFee = 0; call LateFeeCalc(@DueDate, "2024-09-15", @LateFee); 
insert into Rent values ("R006", "M005", "C006", "2024-09-01", @DueDate, "2024-09-15", @LateFee); 

set @DueDate = "1000-01-01"; call DueDateCalc("2024-07-01", @DueDate); 
set @LateFee = 0; call LateFeeCalc(@DueDate, "2024-07-15", @LateFee); 
insert into Rent values ("R007", "M007", "C007", "2024-07-01", @DueDate, "2024-07-15", @LateFee); 

set @DueDate = "1000-01-01"; call DueDateCalc("2024-09-08", @DueDate); 
set @LateFee = 0; call LateFeeCalc(@DueDate, "2024-09-24", @LateFee); 
insert into Rent values ("R008", "M008", "C008", "2024-09-08", @DueDate, "2024-09-24", @LateFee); 

set @DueDate = "1000-01-01"; call DueDateCalc("2024-08-28", @DueDate); 
set @LateFee = 0; call LateFeeCalc(@DueDate, "2024-09-20", @LateFee); 
insert into Rent values ("R009", "M009", "C008", "2024-08-28", @DueDate, "2024-09-20", @LateFee); 

set @DueDate = "1000-01-01"; call DueDateCalc("2024-09-19", @DueDate); 
set @LateFee = 0; call LateFeeCalc(@DueDate, NULL, @LateFee); 
insert into Rent values ("R010", "M010", "C010", "2024-09-19", @DueDate, NULL, @LateFee); 

set @DueDate = "1000-01-01"; call DueDateCalc("2024-01-01", @DueDate); 
set @LateFee = 0; call LateFeeCalc(@DueDate, NULL, @LateFee); 
insert into Rent values ("R011", "M001", "HK005", "2024-09-26", @DueDate, NULL, @LateFee); 

set @DueDate = "1000-01-01"; call DueDateCalc("2024-09-09", @DueDate); 
set @LateFee = 0; call LateFeeCalc(@DueDate, NULL, @LateFee); 
insert into Rent values ("R012", "M001", "C007", "2024-09-09", @DueDate, NULL, @LateFee); 

set @DueDate = "1000-01-01"; call DueDateCalc("2024-08-09", @DueDate); 
set @LateFee = 0; call LateFeeCalc(@DueDate, "2024-08-29", @LateFee); 
insert into Rent values ("R013", "M001", "C007", "2024-08-09", @DueDate, "2024-08-29", @LateFee);

select * from Rent; 


#Q10: View for Rental History of Movies & Customers
create view RentHistMovieCust as 
	select r.RentID, r.MovieID, m.Title, r.CustomerID, c.Name
    from Rent r 
    left join Customer c on r.CustomerID = c.CustomerID
    left join Movie m on r.MovieID = m.MovieID; 																				
select * from RentHistMovieCust;  

#Q11: grouping movies by Genre 
select MovieID, Title, Genre
	from Movie
	group by MovieID, Genre, Title;
    
#Q12: Rental History of person who has borrowed > 1 movie 
select CustomerID, Name, count(MovieID) AS MovieCount																		
	from RentHistMovieCust
	group by CustomerID, Name
	having MovieCount > 1; 

#Q13: Popular Movies 
select MovieID, Title, count(CustomerID) AS CustRentCount															
	from RentHistMovieCust
	group by MovieID, Title
	having CustRentCount > 1; 

#Q14: Movie which hasn't been rented 
select m.MovieID, m.Title, m.Year, m.Genre 
	from Movie m left join Rent r 
    on m.MovieID = r.MovieID
    where RentID IS NULL; 

#Q15: particular movie rented by a customer multiple times 
create view Temp as 
	select MovieID, Title, CustomerID, Name, count(CustomerID) AS CustRentCount															
		from RentHistMovieCust
		group by MovieID, Title, CustomerID, Name
		having CustRentCount > 1;
        
select MovieID, Title, CustomerID, Name, CustRentCount
	from Temp
    where MovieID = "M001"; 