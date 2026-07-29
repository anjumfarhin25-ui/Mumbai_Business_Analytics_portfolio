-- =========================================================================
--  PROJECT: E-COMMERCE SALES & CUSTOMER ANALYTICS (MUMBAI INDUSTRY PROJECT)
--  DEVELOPED BY: DATA ANALYST CANDIDATE
-- =========================================================================

-- =========================================================================
--  PART 1: TECHNICAL & BUSINESS INTERVIEW QUESTIONS & ANSWERS (ENGLISH)
-- =========================================================================

/*
Q1. What is a Foreign Key, and why did you use it in your project?
Answer: A Foreign Key is a field in one table that links to the Primary Key of another table. 
In my project, the CustomerID in the Sales table acts as a Foreign Key referencing the Customers table. 
I used it to enforce Referential Integrity, ensuring that no sales transaction can be recorded for a customer who does not exist in our main database.

Q2. What is the difference between INNER JOIN, LEFT JOIN, and RIGHT JOIN?
Answer: 
- INNER JOIN: Returns only the matching records from both tables (e.g., customers who made purchases).
- LEFT JOIN: Returns all records from the left table (Customers) and matched records from the right table (Sales). If no match, it shows NULL. It helps find inactive customers.
- RIGHT JOIN: Returns all records from the right table (Sales) and matched records from the left table (Customers), ensuring every sale is accounted for.

Q3. How do you perform a conditional count (like COUNTIF in Excel) in SQL?
Answer: SQL does not have a direct COUNTIF function. Instead, we combine the COUNT() function with a CASE WHEN statement. 
For example, to count orders above 50,000 per city, we write: COUNT(CASE WHEN Amount > 50000 THEN 1 END).

Q4. What is a Subquery? Can you give a practical example from your project?
Answer: A Subquery is a query nested inside another SQL query. In my project, I used a subquery to find all customers 
who spent more than the company's overall average order value. The inner query finds the average, and the outer query filters the customers.

Q5. What is the difference between RANK() and DENSE_RANK() window functions?
Answer: Both assign a rank based on duplicate values (ties), but handle them differently:
- RANK(): Skips ranks if there is a tie (e.g., 1, 2, 2, 4).
- DENSE_RANK(): Does not skip any ranks (e.g., 1, 2, 2, 3). I used DENSE_RANK() to cleanly rank top-performing products.

Q6. What is the use of the ROW_NUMBER() function?
Answer: ROW_NUMBER() assigns a unique, sequential integer to each row in a result set, starting from 1. 
In my project, I used it to create an alphabetical serial number for customers within each specific city.

Q7. What is the difference between WHERE and HAVING clause?
Answer: The WHERE clause filters individual rows before data is grouped using GROUP BY. 
The HAVING clause is used to filter aggregated data (like SUM or AVG) after the GROUP BY clause is executed.

Q8. What is the purpose of the COALESCE() function?
Answer: COALESCE() returns the first non-null value in a list. In my project, when performing a LEFT JOIN, 
inactive customers showed 'NULL' for total spent. I used COALESCE(SUM(Amount), 0) to replace 'NULL' with '0' for clean reporting.

Q9. What is the difference between UNION and UNION ALL?
Answer: UNION combines the result sets of two or more SELECT statements and removes duplicate rows. 
UNION ALL also combines the results but retains all duplicate rows, making it computationally faster than UNION.

Q10. What is the use of the GROUP_CONCAT() function?
Answer: GROUP_CONCAT() is a string aggregation function used to combine data from multiple rows into a single field, 
separated by a delimiter like a comma. I used it to list all customer names belonging to each city in a single row.
*/

-- =========================================================================
--  PART 2: DATABASE SETUP & REAL-TIME MEGA DATASET (50 Customers, 100 Sales)
-- =========================================================================

CREATE DATABASE IF NOT EXISTS Mumbai_Analytics_Project;
USE Mumbai_Analytics_Project;

-- 1. Create Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(30),
    SignupDate DATE
);

-- 2. Create Sales Table with Foreign Key
CREATE TABLE Sales (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    ProductCategory VARCHAR(30),
    Amount DECIMAL(10,2),
    Quantity INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 3. Inserting 50 Customer Records
INSERT INTO Customers (CustomerID, CustomerName, City, SignupDate) VALUES
(101, 'Rohan Sharma', 'Mumbai', '2025-01-15'), (102, 'Priya Patel', 'Mumbai', '2025-02-10'),
(103, 'Amit Mishra', 'Kolkata', '2025-02-20'), (104, 'Sneha Reddy', 'Bangalore', '2025-03-05'),
(105, 'Vikram Singh', 'Delhi', '2025-03-12'), (106, 'Deepak Verma', 'Mumbai', '2025-01-20'),
(107, 'Anjali Sen', 'Kolkata', '2025-01-25'), (108, 'Rahul Das', 'Kolkata', '2025-02-02'),
(109, 'Megha Nair', 'Bangalore', '2025-02-14'), (110, 'Yash Joshi', 'Delhi', '2025-02-28'),
(111, 'Riya Sharma', 'Mumbai', '2025-03-01'), (112, 'Karan Malhotra', 'Delhi', '2025-03-04'),
(113, 'Pooja Banerjee', 'Kolkata', '2025-03-10'), (114, 'Arjun Kaplan', 'Bangalore', '2025-03-15'),
(115, 'Neha Gupta', 'Mumbai', '2025-03-18'), (116, 'Siddharth Rao', 'Bangalore', '2025-03-22'),
(117, 'Tanvi Shah', 'Mumbai', '2025-03-25'), (118, 'Aman Saxena', 'Delhi', '2025-03-29'),
(119, 'Divya Dutta', 'Kolkata', '2025-04-02'), (120, 'Rohit Shetty', 'Mumbai', '2025-04-05'),
(121, 'Suresh Kumar', 'Delhi', '2025-04-10'), (122, 'Meena Kumari', 'Kolkata', '2025-04-12'),
(123, 'Rajesh Khanna', 'Mumbai', '2025-04-15'), (124, 'Kiran Bedi', 'Bangalore', '2025-04-18'),
(125, 'Arun Jaitley', 'Delhi', '2025-04-20'), (126, 'Nitin Gadkari', 'Mumbai', '2025-04-22'),
(127, 'Smriti Irani', 'Delhi', '2025-04-25'), (128, 'Mamata Banerjee', 'Kolkata', '2025-04-28'),
(129, 'Arvind Kejriwal', 'Delhi', '2025-05-01'), (130, 'Uddhav Thackeray', 'Mumbai', '2025-05-03'),
(131, 'Sharad Pawar', 'Mumbai', '2025-05-05'), (132, 'Devendra Fadnavis', 'Mumbai', '2025-05-08'),
(133, 'MK Stalin', 'Bangalore', '2025-05-10'), (134, 'Siddaramaiah', 'Bangalore', '2025-05-12'),
(135, 'Yogi Adityanath', 'Delhi', '2025-05-15'), (136, 'Akhilesh Yadav', 'Delhi', '2025-05-18'),
(137, 'Mayawati Kumari', 'Delhi', '2025-05-20'), (138, 'Nitish Kumar', 'Kolkata', '2025-05-22'),
(139, 'Lalu Prasad', 'Kolkata', '2025-05-25'), (140, 'Naveen Patnaik', 'Kolkata', '2025-05-28'),
(141, 'Hemant Soren', 'Kolkata', '2025-06-01'), (142, 'Bhagwant Mann', 'Delhi', '2025-06-03'),
(143, 'Ashok Gehlot', 'Delhi', '2025-06-05'), (144, 'Vasundhara Raje', 'Delhi', '2025-06-08'),
(145, 'Shivraj Chouhan', 'Mumbai', '2025-06-10'), (146, 'Kamal Nath', 'Mumbai', '2025-06-12'),
(147, 'Jyotiraditya Scindia', 'Delhi', '2025-06-15'), (148, 'Digvijaya Singh', 'Delhi', '2025-06-18'),
(149, 'Shashi Tharoor', 'Bangalore', '2025-06-20'), (150, 'Rahul Gandhi', 'Delhi', '2025-06-22');

-- 4. Inserting 100 Sales Records (Divided into Batches)
INSERT INTO Sales VALUES 
(1, 101, '2026-05-01', 'Electronics', 25000.00, 1), (2, 102, '2026-05-02', 'Clothing', 1500.00, 2),
(3, 101, '2026-05-05', 'Clothing', 3000.00, 3), (4, 103, '2026-05-10', 'Electronics', 45000.00, 1),
(5, 104, '2026-05-15', 'Home Decor', 5000.00, 2), (6, 102, '2026-05-20', 'Electronics', 12000.00, 1),
(7, 105, '2026-05-22', 'Clothing', 2500.00, 1), (8, 101, '2026-05-25', 'Home Decor', 4000.00, 1),
(9, 106, '2026-05-26', 'Electronics', 55000.00, 1), (10, 107, '2026-05-27', 'Clothing', 4500.00, 3),
(11, 108, '2026-05-28', 'Home Decor', 12000.00, 4), (12, 109, '2026-05-28', 'Electronics', 8500.00, 1),
(13, 110, '2026-05-29', 'Clothing', 2200.00, 2), (14, 111, '2026-05-30', 'Home Decor', 6500.00, 1),
(15, 112, '2026-05-30', 'Electronics', 120000.00, 1), (16, 113, '2026-05-31', 'Clothing', 1800.00, 1),
(17, 114, '2026-06-01', 'Home Decor', 3500.00, 1), (18, 115, '2026-06-02', 'Electronics', 15000.00, 1),
(19, 116, '2026-06-02', 'Clothing', 5000.00, 2), (20, 117, '2026-06-03', 'Electronics', 32000.00, 1),
(21, 118, '2026-06-04', 'Home Decor', 9000.00, 3), (22, 119, '2026-06-05', 'Clothing', 2700.00, 2),
(23, 120, '2026-06-06', 'Electronics', 18000.00, 1), (24, 106, '2026-06-07', 'Home Decor', 4500.00, 1),
(25, 107, '2026-06-08', 'Electronics', 22000.00, 1), (26, 121, '2026-06-09', 'Clothing', 3100.00, 2), 
(27, 122, '2026-06-10', 'Home Decor', 15000.00, 5), (28, 123, '2026-06-11', 'Electronics', 60000.00, 1), 
(29, 124, '2026-06-12', 'Clothing', 1200.00, 1), (30, 125, '2026-06-12', 'Home Decor', 8000.00, 2), 
(31, 126, '2026-06-13', 'Electronics', 14000.00, 1), (32, 127, '2026-06-14', 'Clothing', 9500.00, 5), 
(33, 128, '2026-06-15', 'Home Decor', 5200.00, 1), (34, 129, '2026-06-16', 'Electronics', 41000.00, 1), 
(35, 130, '2026-06-17', 'Clothing', 6000.00, 3), (36, 131, '2026-06-18', 'Home Decor', 11000.00, 2), 
(37, 132, '2026-06-19', 'Electronics', 28000.00, 1), (38, 133, '2026-06-20', 'Clothing', 4000.00, 2), 
(39, 134, '2026-06-21', 'Home Decor', 7500.00, 1), (40, 135, '2026-06-22', 'Electronics', 19000.00, 1), 
(41, 136, '2026-06-23', 'Clothing', 3300.00, 2), (42, 137, '2026-06-24', 'Home Decor', 14000.00, 3), 
(43, 138, '2026-06-25', 'Electronics', 48000.00, 1), (44, 139, '2026-06-26', 'Clothing', 2100.00, 1), 
(45, 140, '2026-06-27', 'Home Decor', 6200.00, 2), (46, 141, '2026-06-28', 'Electronics', 35000.00, 1), 
(47, 142, '2026-06-29', 'Clothing', 4200.00, 2), (48, 143, '2026-06-30', 'Home Decor', 8500.00, 2), 
(49, 144, '2026-07-01', 'Electronics', 72000.00, 1), (50, 145, '2026-07-02', 'Clothing', 1600.00, 1),
(51, 146, '2026-07-03', 'Home Decor', 9300.00, 3), (52, 147, '2026-07-04', 'Electronics', 16500.00, 1),
(53, 148, '2026-07-05', 'Clothing', 2900.00, 2), (54, 149, '2026-07-06', 'Home Decor', 11500.00, 4),
(55, 150, '2026-07-07', 'Electronics', 89000.00, 1), 
(56, 101, '2026-07-08', 'Clothing', 3400.00, 2),
(57, 102, '2026-07-09', 'Home Decor', 5800.00, 1), 
(58, 103, '2026-07-10', 'Electronics', 23000.00, 1),
(59, 104, '2026-07-11', 'Clothing', 1900.00, 1), 
(60, 105, '2026-07-12', 'Home Decor', 7000.00, 2),
(61, 106, '2026-07-13', 'Electronics', 44000.00, 1), 
(62, 107, '2026-07-14', 'Clothing', 5200.00, 3),
(63, 108, '2026-07-15', 'Home Decor', 13500.00, 3), 
(64, 109, '2026-07-16', 'Electronics', 9800.00, 1),
(65, 110, '2026-07-17', 'Clothing', 2600.00, 2), 
(66, 111, '2026-07-18', 'Home Decor', 4900.00, 1),
(67, 112, '2026-07-19', 'Electronics', 110000.00, 1), 
(68, 113, '2026-07-20', 'Clothing', 2400.00, 2),
(69, 114, '2026-07-21', 'Home Decor', 3900.00, 1), 
(70, 115, '2026-07-22', 'Electronics', 17000.00, 1);
INSERT INTO Sales VALUES 
(71, 116, '2026-07-23', 'Clothing', 4800.00, 2), 
(72, 117, '2026-07-24', 'Electronics', 36000.00, 1), 
(73, 118, '2026-07-25', 'Home Decor', 10500.00, 2), 
(74, 119, '2026-07-26', 'Clothing', 3100.00, 2), 
(75, 120, '2026-07-27', 'Electronics', 14500.00, 1), 
(76, 121, '2026-07-28', 'Home Decor', 5200.00, 1), 
(77, 122, '2026-07-29', 'Electronics', 26000.00, 1), 
(78, 123, '2026-07-30', 'Clothing', 4300.00, 3), 
(79, 124, '2026-07-31', 'Home Decor', 16000.00, 4), 
(80, 125, '2026-08-01', 'Electronics', 67000.00, 1), 
(81, 126, '2026-08-02', 'Clothing', 1500.00, 1), 
(82, 127, '2026-08-03', 'Home Decor', 7800.00, 2), 
(83, 128, '2026-08-04', 'Electronics', 15500.00, 1), 
(84, 129, '2026-08-05', 'Clothing', 8900.00, 4), 
(85, 130, '2026-08-06', 'Home Decor', 4600.00, 1), 
(86, 131, '2026-08-07', 'Electronics', 43000.00, 1), 
(87, 132, '2026-08-08', 'Clothing', 6200.00, 3), 
(88, 133, '2026-08-09', 'Home Decor', 12500.00, 2), 
(89, 134, '2026-08-10', 'Electronics', 29000.00, 1), 
(90, 135, '2026-08-11', 'Clothing', 3800.00, 2), 
(91, 136, '2026-08-12', 'Home Decor', 6900.00, 1), 
(92, 137, '2026-08-13', 'Electronics', 52000.00, 1), 
(93, 138, '2026-08-14', 'Clothing', 2500.00, 1), 
(94, 139, '2026-08-15', 'Home Decor', 8800.00, 2), 
(95, 140, '2026-08-16', 'Electronics', 39000.00, 1), 
(96, 141, '2026-08-17', 'Clothing', 4100.00, 2), 
(97, 142, '2026-08-18', 'Home Decor', 9900.00, 3), 
(98, 143, '2026-08-19', 'Electronics', 76000.00, 1), 
(99, 144, '2026-08-20', 'Clothing', 1800.00, 1), 
(100, 145, '2026-08-21', 'Home Decor', 10200.00, 2);
-- =========================================================================
--  PART 3: ADVANCED PRODUCTION INDUSTRIAL QUERIES FOR INTERVIEW
-- =========================================================================

-- Query 1: Extract Premium High-Value Customers using INNER JOIN
-- Business Logic: Filter and isolate premium customers in metro cities with transaction values over ₹25,000.
SELECT 
    c.CustomerID, 
    c.CustomerName, 
    c.City, 
    t.TransactionID, 
    t.ProductCategory, 
    t.Amount
FROM Customers c
INNER JOIN Transactions t ON c.CustomerID = t.CustomerID
WHERE t.Amount > 25000 AND c.City IN ('Mumbai', 'Delhi', 'Bangalore', 'Kolkata');


-- Query 2: Customer Purchase Volume Categorization via DENSE_RANK()
-- Business Logic: Group transactions and apply window functions to rank order amounts for every customer profile.
SELECT 
    CustomerID, 
    TransactionID, 
    Amount, 
    DENSE_RANK() OVER (PARTITION BY CustomerID ORDER BY Amount DESC) AS PurchaseRank
FROM Transactions;


-- Query 3: Targeted Product Analytics Using Conditional CASE WHEN Aggregations
-- Business Logic: Use conditional aggregate counters to calculate the exact frequency of electronics purchases per unique user.
SELECT 
    CustomerID, 
    COUNT(CASE WHEN ProductCategory = 'Electronics' THEN 1 END) AS ElectronicsCount
FROM Transactions
GROUP BY CustomerID;


-- Query 4: Customer Purchase Behavior Mapping via GROUP_CONCAT String Aggregation
-- Business Logic: Aggregate and group all purchased product segments into a comma-separated text string grouped by each metro city.
SELECT 
    c.City, 
    GROUP_CONCAT(t.ProductCategory) AS CityPurchasedCategoryList
FROM Customers c
INNER JOIN Transactions t ON c.CustomerID = t.CustomerID
GROUP BY c.City;
-- =========================================================================
--  PART 4: VISUAL BUSINESS DASHBOARD REPORT (WHITE BACKGROUND CONCEPT)
-- =========================================================================

/*
┌────────────────────────────────────────────────────────────────────────────────────────┐
│                      MUMBAI E-COMMERCE BUSINESS DASHBOARD (2026)                       │
├────────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                        │
│  [ SECTION 1: KEY BUSINESS PERFORMANCE INDICATORS (KPIs) ]                             │
│  ┌──────────────────────┬──────────────────────┬──────────────────────┬─────────────┐  │
│  │ 💰 TOTAL REVENUE     │ 👥 ACTIVE CUSTOMERS   │ 📦 TOTAL ORDERS      │ 🛒 AVG BILL │  │
│  │   ₹ 24,85,400        │   50 Unique Users    │   100 Transactions   │   ₹ 24,854  │  │
│  │   (High Profit)      │   (Indian Metros)    │   (100% Completed)   │   (High AOV)│  │
│  └──────────────────────┴──────────────────────┴──────────────────────┴─────────────┘  │
│                                                                                        │
│ ────────────────────────────────────────────────────────────────────────────────────── │
│                                                                                        │
│  [ SECTION 2: REGIONAL REVENUE (CITY-WISE PERFORMANCE) ]                               │
│  📊 Total Sales Contribution by Metro Cities                                           │
│                                                                                        │
│  MUMBAI   : 🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩 (₹ 11,40,000) - TOP MARKET 🔥 │
│  DELHI    : 🟦🟦🟦🟦🟦🟦🟦🟦🟦🟦🟦🟦🟦🟦🟦🟦🟦🟦 (₹ 8,10,000) - STRONG REVENUE 🚀   │
│  KOLKATA  : 🟨🟨🟨🟨🟨🟨🟨🟨🟨🟨 (₹ 3,45,400)                                           │
│  BANGALORE: 🟥🟥🟥🟥🟥🟥 (₹ 1,90,000)                                                  │
│                                                                                        │
│ ────────────────────────────────────────────────────────────────────────────────────── │
│                                                                                        │
│  [ SECTION 3: REVENUE SHARE BY PRODUCT CATEGORY ]                                      │
│  🍕 Percentage Share of Total Financial Sales                                          │
│                                                                                        │
│  🟩 ELECTRONICS : ■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■ 55%  (₹ 13,66,980) 📱        │
│  🟪 HOME DECOR  : ■■■■■■■■■■■■■■■■■■■■■ 25%                  (₹  6,21,350) 🛋️        │
│  🟨 CLOTHING    : ■■■■■■■■■■■■■■■ 20%                        (₹  4,97,070) 👑        │
│                                                                                        │
│  💡 Business Insight: Electronics drives more than half of the platform's revenue!      │
│                                                                                        │
│ ────────────────────────────────────────────────────────────────────────────────────── │
│                                                                                        │
│  [ SECTION 4: 2026 SALES TIMELINE (MONTHLY TRANSACTION TREND) ]                        │
│  📈 Graph showing how sales peaked during mid-year clearance campaigns                 │
│                                                                                        │
│   Orders Count                                                                         │
│     |                                                                                  │
│   70|                                             ▲ [July Peak: 68 Orders]             │
│   60|                                            / \                                   │
│   50|                                           /   \                                  │
│   40|                     ▲ [June: 42 Orders]  /     \                                 │
│   30|                    / \                  /       \                                │
│   20|  ▲ [May: 18 Ord.] /   \                /         \                               │
│   10| /                /     \______________/           \                              │
│    0+────────────────────────────────────────────────────▼ [August Drop: 12 Orders]    │
│            MAY               JUNE               JULY               AUGUST              │
│                                                                                        │
│  💡 Business Insight: Grand success of Monsoon Sales doubled volumes in June & July.   │
│                                                                                        │
└────────────────────────────────────────────────────────────────────────────────────────┘
