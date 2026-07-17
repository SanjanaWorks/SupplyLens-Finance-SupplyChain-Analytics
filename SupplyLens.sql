--Title: SupplyLens: Finance & Supply Chain Analytics
--Finance & Supply Chain Analytics Database Project for AtliQ Hardware.

--Task 1 : Create Database
Create Database SupplyChainFinanceManagement_db;
Use SupplyChainFinanceManagement_db;

--Creating 9 Tables:
--1. Dim_Customer
Create Table Dim_Customer
(
   Customer_Code int Primary Key,
   Customer varchar(150),
   Platform varchar(45),
   Channel varchar(45),
   Market varchar(45),
   Sub_Zone varchar(45),
   Region varchar(45)
);
Select * from Dim_Customer;

--2. Dim_Product
Create Table Dim_Product
(
   Product_Code varchar(45) Primary Key,
   Division varchar(45),
   Segment varchar(45),
   Category varchar(45),
   Product varchar(200),
   Variant varchar(45)
);
Select * from Dim_Product;

--3. Fact_Gross_Price
Create Table Fact_Gross_Price
(
   Product_Code varchar(45),
   Fiscal_Year int,
   Gross_Price decimal(15,4),
   Primary Key (Product_Code,Fiscal_Year),
   Foreign Key (Product_Code)
   references Dim_Product (Product_Code)
);
Select * from Fact_Gross_Price;

--4. Fact_Manufacturing_Cost
Create Table Fact_Manufacturing_Cost
(
   Product_Code varchar(45),
   Cost_Year int,
   Manufacturing_Cost decimal(15,4),
   Primary Key (Product_Code,Cost_Year),
   Foreign Key (Product_Code)
   references Dim_Product (Product_Code)
);
Select * from Fact_Manufacturing_Cost;

--5. Fact_Freight_Cost
Create Table Fact_Freight_Cost
(
   Market varchar(45),
   Fiscal_Year int,
   Freight_Pct decimal(15,4),
   Other_Cost_Pct decimal(15,4),
   Primary Key (Market,Fiscal_Year)
);
Select * from Fact_Freight_Cost;

--6. Fact_Pre_Invoice_Deductions
Create Table Fact_Pre_Invoice_Deductions
(
   Customer_Code int,
   Fiscal_Year int,
   Pre_Invoice_Discount_Pct decimal(15,4),
   Primary Key (Customer_Code,Fiscal_Year),
   Foreign Key (Customer_Code)
   references Dim_Customer (Customer_Code)
);
Select * from Fact_Pre_Invoice_Deductions;

--7. Fact_Post_Invoice_Deductions
Create Table Fact_Post_Invoice_Deductions
(
   Customer_Code int,
   Product_Code varchar(45),
   Date Date,
   Discount_Pct decimal(15,4),
   Other_Deductions_Pct decimal(15,4),
   Primary Key (Customer_Code,Product_Code,Date),
   Foreign Key (Customer_Code)
   references Dim_Customer (Customer_Code),
   Foreign Key (Product_Code)
   references Dim_Product (Product_Code)
);
Select * from Fact_Post_Invoice_Deductions;

--8. Fact_Forecast_Monthly
Create Table Fact_Forecast_Monthly
(
   Date Date,
   Fiscal_Year int,
   Product_Code varchar(45),
   Customer_Code int,
   Forecast_Quantity int,
   Primary Key (Date,Product_Code,Customer_Code),
   Foreign Key (Product_Code)
   references Dim_Product (Product_Code),
   Foreign Key (Customer_Code)
   references Dim_Customer (Customer_Code)
);
Select * from Fact_Forecast_Monthly;

--9. Fact_Sales_Monthly
Create Table Fact_Sales_Monthly
(
   Date Date,
   Product_Code varchar(45),
   Customer_Code int,
   Sold_Quantity int,
   Primary Key (Date, Product_Code,Customer_Code),
   Foreign Key (Product_Code)
   references Dim_Product (Product_Code),
   Foreign Key (Customer_Code)
   references Dim_Customer (Customer_Code) 
);
Select * from Fact_Sales_Monthly;


--Task 2 : Data Loading for all 9 Tables
--1. Dim_Customer
Insert into Dim_Customer values
(70020104,'Atliq e Store','E-Commerce','Direct','Austria','NE','EU'),
(70021096,'Atliq e Store','E-Commerce','Direct','United Kingdom','NE','EU'),
(70022084,'Atliq Exclusive','Brick & Mortar','Direct','USA','NA','NA'),
(70022085,'Atliq e Store','E-Commerce','Direct','USA','NA','NA'),
(70023031,'Atliq Exclusive','Brick & Mortar','Direct','Canada','NA','NA'),
(70023032,'Atliq e Store','E-Commerce','Direct','Canada','NA','NA'),
(70026206,'Atliq e Store','E-Commerce','Direct','Mexico','LATAM','LATAM'),
(70027208,'Atliq e Store','E-Commerce','Direct','Brazil','LATAM','LATAM'),
(80001019,'Neptune','Brick & Mortar','Distributor','China','ROA','APAC'),
(80006154,'Synthetic','Brick & Mortar','Distributor','Philippines','ROA','APAC'),
(80006155,'Novus','Brick & Mortar','Distributor','Philippines','ROA','APAC');
Select * from Dim_Customer;

--2. Dim_Product
Insert into Dim_Product values
('A0118150101', 'P & A', 'Peripherals', 'MotherBoard', 'AQ MB Lito', 'Plus 2'),
('A0118150102', 'P & A', 'Peripherals', 'MotherBoard', 'AQ MB Lito', 'Premium'),
('A0118150103', 'P & A', 'Peripherals', 'MotherBoard', 'AQ MB Lito 2', 'Standard'),
('A0118150104', 'P & A', 'Peripherals', 'MotherBoard', 'AQ MB Lito 2', 'Plus 1'),
('A0118150105', 'P & A', 'Peripherals', 'MotherBoard', 'AQ MB Lito 2', 'Plus 2'),
('A0118150106', 'P & A', 'Peripherals', 'MotherBoard', 'AQ MB Lito 2', 'Premium'),
('A0118150107', 'P & A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Standard 1'),
('A0118150108', 'P & A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Standard 2'),
('A0118150109', 'P & A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Plus 1'),
('A0118150110', 'P & A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Plus 2'),
('A0118150111', 'P & A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Premium 1'); 
Select * from Dim_Product;   

--3. Fact_Gross_Price
Insert into Fact_Gross_Price values
('A0118150101', 2018, 15.3952),
('A0118150102', 2019, 14.4392),
('A0118150103', 2020, 16.2323),
('A0118150104', 2021, 19.0573),
('A0118150105', 2018, 19.5875),
('A0118150106', 2019, 18.5595),
('A0118150107', 2020, 19.8577),
('A0118150108', 2021, 21.4565),
('A0118150109', 2018, 19.3630),
('A0118150110', 2019, 19.3442),
('A0118150111', 2020, 22.1317);
Select * from Fact_Gross_Price;

--4. Fact_Manufacturing_Cost
Insert into Fact_Manufacturing_Cost values
('A0118150101', 2018, 4.6190),
('A0118150102', 2019, 4.2033),
('A0118150103', 2020, 5.0207),
('A0118150104', 2021, 5.5172),
('A0118150105', 2018, 5.6036),
('A0118150106', 2019, 5.3235),
('A0118150107', 2020, 5.7180),
('A0118150108', 2021, 6.2835),
('A0118150109', 2018, 5.9469),
('A0118150110', 2019, 5.5306),
('A0118150111', 2020, 6.3264);
Select * from Fact_Manufacturing_Cost;

--5. Fact_Freight_Cost
Insert into Fact_Freight_Cost values
('Germany',2020,0.0226,0.0060),
('Germany',2021,0.0226,0.0060),
('Germany',2022,0.0226,0.0060),
('India',2018,0.0244,0.0026),
('India',2019,0.0219,0.0057),
('India',2020,0.0309,0.0029),
('India',2021,0.0309,0.0029),
('India',2022,0.0309,0.0029),
('Indonesia',2018,0.0190,0.0042),
('Indonesia',2019,0.0187,0.0052),
('Indonesia',2020,0.0195,0.0023);
Select * from Fact_Freight_Cost;

--6. Fact_Pre_Invoice_Deductions
Insert into Fact_Pre_Invoice_Deductions values
(70020104, 2018, 0.0824),
(70021096, 2019, 0.0777),
(70022084, 2020, 0.0731),
(70022085, 2021, 0.0703),
(70023031, 2018, 0.2964),
(70023032, 2019, 0.2578),
(70026206, 2020, 0.2386),
(70027208, 2021, 0.2264),
(80001019, 2018, 0.0514),
(80006154, 2019, 0.0514),
(80006155, 2020, 0.0514);
Select * from Fact_Pre_Invoice_Deductions;

--7. Fact_Post_Invoice_Deductions
Insert into Fact_Post_Invoice_Deductions values
(70020104, 'A0118150101', '2017-09-01', 0.0200, 0.0100),
(70021096, 'A0118150102', '2017-09-01', 0.0300, 0.0150),
(70022084, 'A0118150103', '2017-09-01', 0.0250, 0.0120),
(70022085, 'A0118150104', '2017-09-01', 0.0220, 0.0110),
(70023031, 'A0118150105', '2017-09-01', 0.0180, 0.0090),
(70023032, 'A0118150106', '2017-09-01', 0.0210, 0.0100),
(70026206, 'A0118150107', '2017-09-01', 0.0270, 0.0130),
(70027208, 'A0118150108', '2017-09-01', 0.0240, 0.0120),
(80001019, 'A0118150109', '2017-09-01', 0.0190, 0.0090),
(80006154, 'A0118150110', '2017-09-01', 0.0200, 0.0100),
(80006155, 'A0118150111', '2017-09-01', 0.0230, 0.0110);
Select * from Fact_Post_Invoice_Deductions;

--8. Fact_Forecast_Monthly
Insert into Fact_Forecast_Monthly values
('2017-09-01', 2018, 'A0118150101', 70020104, 18),
('2017-09-01', 2018, 'A0118150102', 70021096, 11),
('2017-09-01', 2018, 'A0118150103', 70022084, 9),
('2017-09-01', 2018, 'A0118150104', 70022085, 6),
('2017-09-01', 2018, 'A0118150105', 70023031, 5),
('2017-09-01', 2018, 'A0118150106', 70023032, 6),
('2017-09-01', 2018, 'A0118150107', 70026206, 4),
('2017-09-01', 2018, 'A0118150108', 70027208, 7),
('2017-09-01', 2018, 'A0118150109', 80001019, 7),
('2017-09-01', 2018, 'A0118150110', 80006154, 8),
('2017-09-01', 2018, 'A0118150111', 80006155, 5);
Select * from Fact_Forecast_Monthly;

--9. Fact_Sales_Monthly
Insert into Fact_Sales_Monthly values
('2017-09-01','A0118150101',70020104,51),
('2017-09-01','A0118150102',70021096,77),
('2017-09-01','A0118150103',70022084,17),
('2017-09-01','A0118150104',70022085,6),
('2017-09-01','A0118150105',70023031,5),
('2017-09-01','A0118150106',70023032,7),
('2017-09-01','A0118150107',70026206,29),
('2017-09-01','A0118150108',70027208,34),
('2017-09-01','A0118150109',80001019,22),
('2017-09-01','A0118150110',80006154,5),
('2017-09-01','A0118150111',80006155,10);
Select * from Fact_Sales_Monthly;


--Task 3
/*
Q1. Determine Fiscal Year
Problem: AtliQ's Fiscal Year starts in September and ends in August.
Example:
Fiscal Year 2018
01-Sep-2017 → 31-Aug-2018
*/
--Query:
Declare @InputDate Date='2023-07-15';
Select 
@InputDate as Input_Date,
Case
When Month(@InputDate)>=9
Then Year(@InputDate)+1
Else Year(@InputDate)
End as Fiscal_Year;

--Q2) Monthly Product Transaction Report
/*
Show:
Date
Product Code
Product Name
Variant
Sold Quantity
Gross Price
Total Gross Sales
*/
--Query:
Select 
s.Date,
s.Product_Code,
p.Product,
p.Variant,
s.Sold_Quantity,
g.Gross_Price,
(s.Sold_Quantity * g.Gross_Price) as Total_Gross_Sales
from Fact_Sales_Monthly s
join Dim_Product p
on s.Product_Code = p.Product_Code
join Fact_Gross_Price g
on s.Product_Code = g.Product_Code
Order by s.Date;


--Task 4: BUSINESS ANALYTICS

--1. Sales Trend Analysis
--Business Question: Analyze the sales trend of products based on sold quantity.
--Query:
Select 
   p.Product,
   Sum(s.Sold_Quantity) as Total_Sales
from Fact_Sales_Monthly s
join Dim_Product p
on s.Product_Code = p.Product_Code
Group by p.Product
Order by Total_Sales desc;

--2. Customer Segmentation
--Business Question: Identify customers based on market and channel.
--Query:
Select
   Market,
   Channel,
   Count(Customer_Code) as Customer_Count
from Dim_Customer
Group by Market,Channel
Order by Customer_Count desc;

--3. Product Performance Comparison
--Business Question: Compare products based on sales quantity.
--Ouery: Compares individual products and ranks them.
Select
   p.Product_Code,
   p.Product,
   Sum(s.Sold_Quantity) as Total_Sold
from Fact_Sales_Monthly s
join Dim_Product p
on s.Product_Code = p.Product_Code
Group by
   p.Product_Code,
   p.Product
Order by Total_Sold desc;

--4. Market Expansion Opportunities
--Business Question: Find markets with fewer customers.
--Query: Markets with low customer count may offer growth opportunities.
Select 
   Market,
   Count(Customer_Code) as Customer_Count
from Dim_Customer
Group by Market
Order by Customer_Count asc;

--5. Cost Analysis
--Business Question: Analyze manufacturing cost of products.
--Query: Shows products with highest manufacturing cost.
Select 
   p.Product,
   m.Manufacturing_Cost
from Fact_Manufacturing_Cost m
join Dim_Product p
on m.Product_Code = p.Product_Code
Order by Manufacturing_Cost desc;

--6. Discount Impact Analysis
--Business Question: Analyze the impact of Pre-Invoice Discounts offered to customers.
--Query:
Select 
   c.Customer,
   p.Fiscal_Year,
   p.Pre_Invoice_Discount_Pct
from Fact_Pre_Invoice_Deductions p
join Dim_Customer c
on p.Customer_Code = c.Customer_Code
Order by p.Pre_Invoice_Discount_Pct desc;

--7. Market-Specific Freight Cost Analysis
--Business Question: Which market incurs the highest transportation cost?
--Query:
Select
   Market,
   Fiscal_Year,
   Freight_Pct
from Fact_Freight_Cost
Order by Freight_Pct desc;

--8. Seasonal Sales Pattern Analysis
--Business Question: Analyze sales trends by month to identify seasonal demand patterns.
--Query:
Select 
   Month(Date) as Sales_Month,
   Sum(SOld_Quantity) as Total_Sales
from Fact_Sales_Monthly
Group by Month(Date)
Order by Sales_Month;

--9. Customer Loyalty Analysis
--Business Question: Identify customers with the highest purchase quantities.
--Query:
Select
   c.Customer,
   Sum(s.Sold_Quantity) as Total_Purchases
from Fact_Sales_Monthly s
join Dim_Customer c
on s.Customer_Code = c.Customer_Code
Group by c.Customer
Order by Total_Purchases desc;

--10. Forecast Accuracy Evaluation
--Business Question: Compare forecasted quantity against actual sold quantity.
--Query:
Select 
   f.Product_Code,
   f.Forecast_Quantity,
   s.Sold_Quantity,
   Round(
      (Cast(s.Sold_Quantity as Float) /
      f.Forecast_Quantity) * 100,
      2
   )as Forecast_Accuracy_Percentage
from Fact_Forecast_Monthly f
join Fact_Sales_Monthly s
on f.Product_Code = s.Product_Code
and f.Customer_Code = s.Customer_Code;

--11. Channel Performance Assessment
--Business Question: Evaluate the performance of different sales channels and identify which channel generates the highest sales.
--Query: 
Select 
   c.Channel,
   Sum(s.Sold_Quantity) as Total_Sales
from Fact_Sales_Monthly s
join Dim_Customer c
on s.Customer_Code = c.Customer_Code
Group by c.Channel
Order by Total_Sales desc;

--12. Geographical Sales Distribution
--Business Question: Analyze sales distribution across different regions.
--Query:
Select 
   c.Region,
   Sum(s.Sold_Quantity) as Total_Sales
from Fact_Sales_Monthly s
join Dim_Customer c
on s.Customer_Code = c.Customer_Code
Group by c.Region
Order by Total_Sales desc;

--13. Customer Acquisition Cost (CAC) Analysis
--Create Table: Customer_Acquisition_Cost
Create Table Customer_Acquisition_Cost
(
   Customer_Code int Primary Key,
   Acquisition_Cost decimal(10,2),
   Foreign Key (Customer_Code)
   references Dim_Customer (Customer_Code)
);
Select * from Customer_Acquisition_Cost;

--Insert Data:
Insert into Customer_Acquisition_Cost values
(70020104,1200),
(70021096,1500),
(70022084,1800),
(70022085,1600),
(70023031,2000),
(70023032,1700),
(70026206,1400),
(70027208,1300),
(80001019,2200),
(80006154,1900),
(80006155,2100);
Select * from Customer_Acquisition_Cost;

--Business Question: Which customers cost the most to acquire?
--Query:
Select
   c.Customer,
   cac.Acquisition_Cost
from Customer_Acquisition_Cost cac
join Dim_Customer c
on cac.Customer_Code = c.Customer_Code
Order by Acquisition_Cost desc;

--14. Product Mix Optimization
--Business Question: Analyze the contribution of each product category to total sales and identify which product mix should be prioritized.
--Query:
Select
    p.Category,
    Sum(s.Sold_Quantity) as Total_Sales
from Fact_Sales_Monthly s
join Dim_Product p
on s.Product_Code = p.Product_Code
Group by p.Category
Order by Total_Sales desc;

--15. Customer Lifetime Value (CLV) Calculation
--Business Question: Estimate the lifetime value generated by each customer based on sales revenue.
--Query:
Select 
   c.Customer,
   Sum(s.Sold_Quantity * g.Gross_Price) as Customer_Lifetime_Value
from Fact_Sales_Monthly s
join Dim_Customer c
on s.Customer_Code = c.Customer_Code
join Fact_Gross_Price g
on s.Product_Code = g.Product_Code
Group by c.Customer
Order by Customer_Lifetime_Value desc;

--16. Inventory Management Analysis
--Business Question: Compare Forecast Quantity with Actual Sold Quantity to identify inventory planning efficiency.
--Query:
Select
   p.Product,
   f.Forecast_Quantity,
   s.Sold_Quantity,
   (s.Sold_Quantity - f.Forecast_Quantity) as Inventory_Variance
from Fact_Forecast_Monthly f
join Fact_Sales_Monthly s
on f.Product_Code = s.Product_Code 
and f.Customer_Code = s.Customer_Code
join Dim_Product p
on p.Product_Code = f.Product_Code
Order by Inventory_Variance desc;

--17. Competitor Benchmarking
--Create Table: Competitor_Sales
Create Table Competitor_Sales
(
   Competitor_Name varchar(100),
   Region varchar(50),
   Sales_Quantity int 
);
Select * from Competitor_Sales;

--Insert Data:
Insert into Competitor_Sales values
('TechNova','EU',180),
('TechNova','NA',120),
('MegaTech','EU',140),
('MegaTech','LATAM',80),
('DataCore','APAC',100);
Select * from Competitor_Sales;

--Business Question: How does AtliQ perform compared to competitors?
--Query:
Select 
   'AtliQ' as Company,
    Sum(Sold_Quantity) as Sales
from Fact_Sales_Monthly

Union All

Select
   Competitor_Name,
   Sum(Sales_Quantity)
from Competitor_Sales
Group by Competitor_Name;

--18. Price Elasticity Estimation
--Create Table: Product_Price_History
Create Table Product_Price_History
(
   Product_Code varchar(45),
   Old_Price decimal(10,2),
   New_Price decimal(10,2),
   Foreign Key (Product_Code)
   references Dim_Product (Product_Code)
);
Select * from Product_Price_History;

--Insert Data:
Insert into Product_Price_History values
('A0118150101',14,15.39),
('A0118150102',13,14.44),
('A0118150103',15,16.23),
('A0118150104',17,19.05),
('A0118150105',18,19.58);
Select * from Product_Price_History;

--Business Question: How much has product pricing changed?
--Query:
Select 
   Product_Code,
   Old_Price,
   New_Price,
   Round(
   ((New_Price - Old_Price) / Old_Price) * 100,2)
   as Price_Change_Percentage
from Product_Price_History;

--19. Customer Satisfaction Analysis
--Create Table: Customer_Feedback
Create Table Customer_Feedback
(
   Feedback_ID int identity(1,1),
   Customer_Code int,
   Rating int,
   Foreign Key (Customer_Code)
   references Dim_Customer (Customer_Code)
);
Select * from Customer_Feedback;

--Insert Data:
Insert into Customer_Feedback values
(70020104,5),
(70021096,4),
(70022084,5),
(70022085,3),
(70023031,4),
(70023032,5),
(70026206,4),
(70027208,5),
(80001019,3),
(80006154,4),
(80006155,5);
Select * from Customer_Feedback;

--Business Question: Which customers are most satisfied?
--Query:
Select
   c.Customer,
   Avg(f.Rating) as Avg_Rating 
from Customer_Feedback f
join Dim_Customer c
on f.Customer_Code = c.Customer_Code
Group by c.Customer
Order by Avg_Rating desc;

--20. Marketing Campaign Effectiveness
--Create Table: Marketing_Campaign
Create Table Marketing_Campaign
(
   Campaign_ID int Primary Key,
   Campaign_Name varchar(100),
   Campaign_Cost decimal(10,2),
   Leads_Generated int
);
Select * from Marketing_Campaign;

--Insert Data:
Insert into Marketing_Campaign values
(1,'Summer Sale',5000,120),
(2,'Festive Offer',7000,180),
(3,'Online Promotion',4000,90),
(4,'Referral Program',3000,75);
Select * from Marketing_Campaign;

--Business Question: Which marketing campaign generated the most leads?
--Query:
Select 
   Campaign_Name,
   Campaign_Cost,
   Leads_Generated,
   Round
   (Campaign_Cost / Leads_Generated,2)
   as Cost_Per_Lead
from Marketing_Campaign
Order by Leads_Generated desc;


--TASK 5 – ADVANCED SQL FEATURES

--Question 1: User Defined Function (UDF)
--Business Requirement: Create a scalar-valued function that 
--returns the total forecast quantity from the Fact_Forecast_Monthly table.
--Query:
Select * from Fact_Forecast_Monthly;
Create Function fn_TotalForecastQuantity()
Returns int
as 
Begin
   Declare @TotalForecast int;
   Select 
      @TotalForecast = Sum(Forecast_Quantity)
   from Fact_Forecast_Monthly;
   Return @TotalForecast;
End;

Select dbo.fn_TotalForecastQuantity() AS Total_Forecast;

--Business Insight: The company forecasted a total demand of 86 units for the period.

--Question 2: Customers Exceeding Average Monthly Sales
--Business Requirement: Identify customers whose sales exceed the average monthly sales quantity.
--Query:
Select 
   c.Customer_Code,
   c.Customer,
   s.Sold_Quantity
from Fact_Sales_Monthly s
join Dim_Customer c
on s.Customer_Code = c.Customer_Code
where s.Sold_Quantity >
(
   Select Avg(Sold_Quantity) from Fact_Sales_Monthly
);

--Verification:
Select Avg(Sold_Quantity) as AveragesSales from Fact_Sales_Monthly;
--Business Insight: These customers generate above-average sales and should be prioritized for retention strategies.

--Question 3: Stored Procedure to Update Gross Price
--Business Requirement: Create a stored procedure to update product gross prices.
--Query:
Select * from Fact_Gross_Price;

Create Procedure sp_UpdateGrossPrice
(
   @Product_Code varchar(45),
   @New_Price decimal(15,4)
)
As
Begin
   Update Fact_Gross_Price
   set Gross_Price = @New_Price
   where Product_Code = @Product_Code;
End;   

--Execute the Procedure: Update Product A0118150101 price from 15.3952 to 18.5000
Exec sp_UpdateGrossPrice
     @Product_Code = 'A0118150101',
     @New_Price = 18.5000;
--Verify Updated Record
Select * from Fact_Gross_Price where Product_Code = 'A0118150101';

--Question 4: Audit Trigger for Sales Table
--Business Requirement: Create an audit trigger that records all new sales transactions.
--Query:
--Step 1: Create Audit Table
Create Table Sales_Audit
(
   Audit_ID int identity(1,1),
   Product_Code varchar(45),
   Customer_Code int,
   Sold_Quantity int,
   Inserted_On Datetime
);
Select * from Sales_Audit;

--Step 2: Create Trigger
Create Trigger trg_SalesAudit
on Fact_Sales_Monthly
After Insert
As
Begin
   Insert into Sales_Audit
   (
      Product_Code,
      Customer_Code,
      Sold_Quantity,
      Inserted_On
   )
   Select 
      Product_Code,
      Customer_Code,
      Sold_Quantity,
      GetDate()
   from Inserted;
 End;

 --Test Trigger:
 Insert Into Fact_Sales_Monthly values
 ('2018-01-01','A0118150101',70020104,25);
 Select * from Sales_Audit;

 --Business Insight: Provides transaction tracking and audit compliance.

 --Question 5: Rank Products Using Window Function
--Business Requirement: Rank products according to total sales quantity using a window function
--Query:
Select 
   p.Product,
   Sum(Sold_Quantity) as Total_Sales,
   Rank() Over
   (
      Order by Sum(s.Sold_Quantity) desc
   ) as Product_Rank
from Fact_Sales_Monthly s
join Dim_Product p
on p.Product_Code = s.Product_Code
Group by p.Product;
--Verification:
Select * from Fact_Sales_Monthly;
--Business Insight: Ranking helps identify top-performing products and supports inventory, pricing, and marketing decisions.

--Question 6: Find Top 3 Customers Based on Sales Revenue
--Business Requirement: Identify the top 3 customers who generated the highest revenue.
--Query:
Select Top 3
   c.Customer,
   Sum(s.Sold_Quantity * g.Gross_Price) as Revenue
from Fact_Sales_Monthly s
join Dim_Customer c
     on s.Customer_Code = c.Customer_Code
join Fact_Gross_Price g
     on s.Product_Code = g.Product_Code
Group by c.Customer
Order by Revenue desc;
--Verification:
Select * from Fact_Sales_Monthly;
Select * from Fact_Gross_Price;
--Business Insight: Atliq e Store contributes the highest revenue and should be prioritized for retention.

--Question 7: Calculate Running Total of Sales
--Business Requirement: Calculate cumulative sales quantity over time.
--Query:
Select 
   Date,
   Product_Code,
   Sold_Quantity,
   Sum(Sold_Quantity)
   Over
   (
   Order by Date
   ) as Running_Total
from Fact_Sales_Monthly;
--Verification:
Select * from Fact_Sales_Monthly;
--Business Insight: Helps management monitor cumulative sales growth.

--Question 8: Display Previous Sales Using LAG()
--Business Requirement: Compare current sales with previous sales.
--Query:
Select 
   Product_Code,
   Sold_Quantity,
   Lag(Sold_Quantity,1)
   Over
   (
   Order by Product_Code
   ) as Previous_Sales
from Fact_Sales_Monthly;
--Verification:
Select * from Fact_Sales_Monthly;
--Business Insight: Shows whether sales are increasing or decreasing compared to the previous product.

--Question 9: Display Next Sales Using LEAD()
--Business Requirement: View upcoming sales values.
--Query:
Select 
   Product_Code,
   Sold_Quantity,
   Lead(Sold_Quantity,1)
   Over
   (
   Order by Product_Code
   ) as Next_Sales
from Fact_Sales_Monthly;
--Verification:
Select * from Fact_Sales_Monthly;
--Business Insight: Helps compare current and upcoming sales records.

--Question 10: Dense Rank Products Based on Sales
--Business Requirement: Assign dense rankings to products based on total sales.
--Query:
Select 
   p.Product,
   Sum(s.Sold_Quantity) as Total_Sales,
   Dense_Rank() Over
   (
      Order by Sum(s.Sold_Quantity) desc
   ) as Dense_Rank
from Fact_Sales_Monthly s
join Dim_Product p
on s.Product_Code = p.Product_Code
Group by p.Product;
--Verification:
Select * from Fact_Sales_Monthly;
--Business Insight: Dense ranking helps identify best-performing products without gaps in ranking numbers.


--Question 11: Find the Highest Manufacturing Cost Product
--Business Requirement: Identify the product having the highest manufacturing cost.
--Query:
Select Top 1
   p.Product_Code,
   p.Product,
   m.Manufacturing_Cost
from Fact_Manufacturing_Cost m
join Dim_Product p
on m.Product_Code = p.Product_Code
Order by m.Manufacturing_Cost desc;
--Verification:
Select * from Fact_Manufacturing_Cost Order by Manufacturing_Cost desc;
--Business Insight: This product has the highest production cost and should be monitored for profitability.

--Question 12: Calculate Profit Margin for Each Product
--Business Requirement: Calculate estimated profit margin using:
--Profit Margin = Gross Price - Manufacturing Cost
--Query:
Select 
   p.Product_Code,
   p.Product,
   g.Gross_Price,
   m.Manufacturing_Cost,
   (g.Gross_Price - m.Manufacturing_Cost)
   as Profit_Margin
from Dim_Product p
join Fact_Gross_Price g
on p.Product_Code = g.Product_Code
join Fact_Manufacturing_Cost m
on p.Product_Code = m.Product_Code
Order by Profit_Margin desc;
--Verification:
Select * from Fact_Gross_Price;
Select * from Fact_Manufacturing_Cost;
--Business Insight: Products with higher margins contribute more profit and deserve marketing focus.

--Question 13: Create a View for Customer Sales Summary
--Business Requirement: Create a reusable view showing customer-wise sales.
--Query:
Create View vw_CustomerSalesSummary
as
   Select
      c.Customer_Code,
      c.Customer,
      Sum(s.Sold_Quantity) as Total_Sales
from Fact_Sales_Monthly s
join Dim_Customer c
on s.Customer_Code = c.Customer_Code
Group by c.Customer_Code, c.Customer;

Select * from vw_CustomerSalesSummary;
--Verification:
Select * from Fact_Sales_Monthly;
--Business Insight: Views simplify reporting and can be reused by dashboards.

--Question 14: Identify Products Sold Above Average Quantity
--Business Requirement: Find products whose sold quantity exceeds the average sold quantity.
--Query: Uses a subquery to calculate average sales.
Select 
   Product_Code,
   Sold_Quantity
from Fact_Sales_Monthly
where Sold_Quantity >
(
   Select Avg(Sold_Quantity) from Fact_Sales_Monthly
);
--Verification:
Select Avg(Sold_Quantity) as AverageSales from Fact_Sales_Monthly;
--Business Insight: These products perform above average and deserve inventory priority.

--Question 15: Customer-wise Revenue Analysis
--Business Requirement: Calculate revenue generated by each customer.
--Query: Revenue is calculated using:
--Revenue = Quantity Sold × Gross Price
--Customer totals are then aggregated.
Select 
   c.Customer,
   Sum
   (
   s.Sold_Quantity * g.Gross_Price
   ) as Revenue
from Fact_Sales_Monthly s
join Dim_Customer c
on s.Customer_Code = c.Customer_Code
join Fact_Gross_Price g
on s.Product_Code = g.Product_Code
Group by c.Customer
Order by Revenue desc;
--Verification:
Select * from Fact_Sales_Monthly;
Select * from Fact_Gross_Price;
--Business Insight: High-revenue customers should receive loyalty programs and targeted promotions.

--Question 16: Find Customers with Maximum Discount
--Business Requirement: Identify customers receiving the highest Pre-Invoice Discount.
--Query:
Select 
   c.Customer_Code,
   c.Customer,
   p.Pre_Invoice_Discount_Pct
from Fact_Pre_Invoice_Deductions p
join Dim_Customer c
on p.Customer_Code = c.Customer_Code
where p.Pre_Invoice_Discount_Pct = 
(
   Select Max(Pre_Invoice_Discount_Pct)
   from Fact_Pre_Invoice_Deductions
);
--Verification:
Select * from Fact_Pre_Invoice_Deductions Order by Pre_Invoice_Discount_Pct desc;
--Business Insight: Atliq Exclusive receives the highest discount (29.64%), indicating a strategic or high-volume customer.

--Question 17: Display Year-wise Gross Price Analysis
--Business Requirement: Analyze average gross price across fiscal years.
--Query:Groups data by fiscal year, Calculates average gross price.
Select
   Fiscal_Year,
   Avg(Gross_Price) as Avg_Gross_Price
from Fact_Gross_Price
Group by Fiscal_Year
Order by Fiscal_Year;
--Verification:
Select * from Fact_Gross_Price;
--Business Insight: Average gross price shows an increasing trend over the years.

--Question 18: Find Product-wise Manufacturing Cost Percentage
--Business Requirement: Calculate manufacturing cost as a percentage of gross price.
--Formula: Manufacturing Cost % = (Manufacturing Cost / Gross Price) × 100
--Query:
Select 
   p.Product_Code,
   p.Product,
   g.Gross_Price,
   m.Manufacturing_Cost,
   Round
   ((m.Manufacturing_Cost / g.Gross_Price) * 100,2)
   as Manufacturing_Cost_Pct
from Dim_Product p
join Fact_Gross_Price g
on p.Product_Code = g.Product_Code
join Fact_Manufacturing_Cost m
on p.Product_Code = m.Product_Code;
--Verification:
Select * from Fact_Gross_Price;
Select * from Fact_Manufacturing_Cost;
--Business Insight: Lower manufacturing cost percentage generally indicates better profitability.

--Question 19: Create a Stored Procedure for Customer Sales Report
--Business Requirement: Create a stored procedure that generates sales information for a given customer.
--Query:
Create Procedure sp_CustomerSalesReport
(
   @CustomerCode int
)
As
Begin
      Select
         c.Customer_Code,
         c.Customer,
         Sum(s.Sold_Quantity) as Total_Sales
      from Fact_Sales_Monthly s
      join Dim_Customer c
      on s.Customer_Code = c.Customer_Code
      where c.Customer_Code = @CustomerCode
      Group by
         c.Customer_Code, c.Customer;
End;

--Excute Procedure:
Exec sp_CustomerSalesReport @CustomerCode = 70020104;

--Verification:
Select * from Fact_Forecast_Monthly where Customer_Code = 70020104;
--Business Insight: Allows management to quickly generate customer-specific sales reports.

--Question 20: Create a Trigger to Prevent Negative Sales Quantity
--Business Requirement: Prevent insertion of invalid sales records where Sold Quantity is negative.
--Query:
Create Trigger trg_PreventNegativeSales
on Fact_Sales_Monthly
Instead of Insert
As
Begin
      If Exists
      (
         Select * from inserted where Sold_Quantity < 0 
      )
      Begin
          Raiserror
          ('Negative Sales Qunatity Not Allowed',16,1);
          Return;
     End
     Insert into Fact_Sales_Monthly
     (Date,Product_Code,Customer_Code,Sold_Quantity)
     Select Date,Product_Code,Customer_Code,Sold_Quantity from inserted;
End;

--Test Query:
Insert into Fact_Sales_Monthly values
('2018-01-01','A0118150101',70020104,-10);
--Verification:
Select * from Fact_Sales_Monthly where Sold_Quantity < 0;


--TASK 6 – Monthly Forecast Accuracy Analysis
/*
Question:
Analyze the monthly forecast accuracy for a specific product over multiple fiscal years.
Write a SQL query that calculates the forecast accuracy for a given product over different fiscal years. 
Utilize Pivot table functionality to present the forecast quantity and actual sold quantity 
side by side for each month within a fiscal year.
Calculate forecast accuracy as the percentage of actual sold quantity compared to forecast quantity. 
Interpret the results and identify months with high or low forecast accuracy.


1. Business Objective
The purpose is to compare:
   Forecast Quantity (Predicted Demand)
   Actual Sold Quantity (Real Demand)
and determine how accurate the forecasting process is.

2. Forecast Accuracy Formula
Forecast Accuracy (%) =
(Actual Sold Quantity
/
Forecast Quantity)
× 100

3. Query – Forecast vs Actual Sales
For Product: A0118150101
*/
--Query:
Select 
      f.Fiscal_Year,
      Month(f.Date) as Sales_Month,
      f.Product_Code,
      Sum(f.Forecast_Quantity) as Forecast_Qty,
      Sum(isnull(s.Sold_Quantity,0)) as Actual_Qty,
      Round(
      (
      Sum(isnull(s.Sold_Quantity,0))*100.0
      /
      Sum(f.Forecast_Quantity)
      ),2
      ) as Forecast_Accuracy_Percentage
from Fact_Forecast_Monthly f
left join Fact_Sales_Monthly s
on f.Product_Code = s.Product_Code
and f.Customer_Code = s.Customer_Code
and f.Date = s.Date
where f.Product_Code = 'A0118150101'
Group by
      f.Fiscal_Year,
      Month(f.Date),
      f.Product_Code;
--Verification:
Select * from Fact_Forecast_Monthly  where Product_Code = 'A0118150101';
Select * from Fact_Sales_Monthly where Product_Code = 'A0118150101';

--4. Pivot Table Query
--Display Forecast Quantity and Actual Quantity side-by-side using Pivot functionality.
--Query:
Select *
from
(
   Select
         Month(f.Date) as Month_No,
         'Forecast_Qty' as Measure,
         f.Forecast_Quantity as Qty
   from Fact_Forecast_Monthly f
   where Product_Code = 'A0118150101'

   Union All

   Select
         Month(s.Date),
         'Actaul_Qty',
         s.Sold_Quantity
   from Fact_Sales_Monthly s
   where Product_Code = 'A0118150101'
) src
Pivot
(
   Sum(Qty)
   for Measure in 
   ( 
      [Forecast_Qty],
      [Actual_Qty]
   )
) pvt;

--5. Forecast Accuracy Classification
--Query:
Select
      f.Product_Code,
      f.Forecast_Quantity,
      s.Sold_Quantity,

      Round(
      (s.Sold_Quantity * 100.0)
      / f.Forecast_Quantity,
      2
      ) As Accuracy_Pct,

      Case
           When ((s.Sold_Quantity * 100.0)
                 / f.Forecast_Quantity) >= 100
           Then 'High Accuracy'

           When ((s.Sold_Quantity * 100.0)
                 / f.Forecast_Quantity) Between 80 and 99
           Then 'Moderate Accuracy'

           Else 'Low Accuracy'
      End As Accuracy_Status

from Fact_Forecast_Monthly f
join Fact_Sales_Monthly s
on f.Product_Code = s.Product_Code
and f.Customer_Code = s.Customer_Code
and f.Date = s.Date;








        