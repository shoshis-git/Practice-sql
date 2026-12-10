/* =====================================================================
   SQL Practice Test (T-SQL / SQL Server)
   =====================================================================

   הוראות:
   1. הריצי את כל החלק הראשון (יצירת מסד הנתונים, הטבלאות והנתונים).
   2. ענו על 17 השאלות שבסוף הקובץ. כתבי כל פתרון מתחת לשאלה.
  
   3. כלל חשוב: "הכנסות" / "סכום" = SUM(Quantity * UnitPrice),
      ורק מהזמנות בסטטוס 'Completed' – אלא אם כתוב אחרת בשאלה.

   ===================================================================== */

CREATE DATABASE SqlPractice;
GO
USE SqlPractice;
GO

/* ---------------------------- Tables ---------------------------- */

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    Name         VARCHAR(50) NOT NULL
);

CREATE TABLE Employees (
    EmployeeID   INT PRIMARY KEY,
    FirstName    VARCHAR(50) NOT NULL,
    LastName     VARCHAR(50) NOT NULL,
    DepartmentID INT NOT NULL REFERENCES Departments(DepartmentID),
    ManagerID    INT NULL REFERENCES Employees(EmployeeID),
    HireDate     DATE NOT NULL,
    Salary       DECIMAL(10,2) NOT NULL
);

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FullName   VARCHAR(100) NOT NULL,
    City       VARCHAR(50) NOT NULL,
    JoinDate   DATE NOT NULL
);

CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    Name       VARCHAR(50) NOT NULL
);

CREATE TABLE Products (
    ProductID  INT PRIMARY KEY,
    Name       VARCHAR(100) NOT NULL,
    CategoryID INT NOT NULL REFERENCES Categories(CategoryID),
    Price      DECIMAL(10,2) NOT NULL
);

CREATE TABLE Orders (
    OrderID    INT PRIMARY KEY,
    CustomerID INT NOT NULL REFERENCES Customers(CustomerID),
    EmployeeID INT NOT NULL REFERENCES Employees(EmployeeID),
    OrderDate  DATE NOT NULL,
    Status     VARCHAR(20) NOT NULL   -- 'Completed' / 'Pending' / 'Cancelled'
);

CREATE TABLE OrderItems (
    OrderID   INT NOT NULL REFERENCES Orders(OrderID),
    ProductID INT NOT NULL REFERENCES Products(ProductID),
    Quantity  INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,  -- המחיר בפועל בהזמנה (יכול להיות שונה מ-Products.Price)
    PRIMARY KEY (OrderID, ProductID)
);
GO

/* ---------------------------- Data ---------------------------- */

INSERT INTO Departments VALUES
(1, 'Sales'), (2, 'Support'), (3, 'Logistics'), (4, 'IT');

INSERT INTO Employees VALUES
(1,  'Avraham',  'Katz',     1, NULL, '2020-03-01', 18000),
(5,  'Shimon',   'Friedman', 2, NULL, '2019-11-20', 15000),
(8,  'Natan',    'Klein',    3, NULL, '2021-01-01', 14000),
(10, 'Reuven',   'Stern',    4, NULL, '2025-01-01', 16000),
(2,  'Moshe',    'Levi',     1, 1,    '2021-06-15', 12000),
(3,  'Yosef',    'Cohen',    1, 1,    '2022-01-10', 12000),
(4,  'David',    'Mizrahi',  1, 1,    '2023-09-01',  9500),
(6,  'Eli',      'Rosen',    2, 5,    '2022-04-04',  9000),
(7,  'Yaakov',   'Weiss',    2, 5,    '2024-02-01',  8500),
(9,  'Binyamin', 'Gross',    3, 8,    '2023-05-05',  8000);

INSERT INTO Customers VALUES
(1, 'Galil Bakery',        'Jerusalem',    '2024-01-15'),
(2, 'Hadar Market',        'Bnei Brak',    '2024-05-20'),
(3, 'Or Print',            'Jerusalem',    '2025-02-01'),
(4, 'Shefa Foods',         'Beit Shemesh', '2025-03-10'),
(5, 'Tal Office Supplies', 'Bnei Brak',    '2025-07-07'),
(6, 'Ziv Books',           'Elad',         '2025-09-01'),
(7, 'Neve Pharmacy',       'Beit Shemesh', '2025-11-11'),
(8, 'Ramot Hardware',      'Jerusalem',    '2026-05-01');

INSERT INTO Categories VALUES
(1, 'Office'), (2, 'Food'), (3, 'Electronics');

INSERT INTO Products VALUES
(1, 'Paper A4 Box',         1, 120),
(2, 'Ballpoint Pens (50)',  1,  45),
(3, 'Stapler',              1,  35),
(4, 'Coffee 1kg',           2,  80),
(5, 'Tea Box',              2,  25),
(6, 'Sugar 5kg',            2,  30),
(7, 'Keyboard',             3, 150),
(8, 'Monitor 24 inch',      3, 750),
(9, 'USB Cable',            3,  20);

INSERT INTO Orders VALUES
(1,  1, 2, '2026-01-05', 'Completed'),
(2,  2, 3, '2026-01-12', 'Completed'),
(3,  3, 2, '2026-01-20', 'Completed'),
(4,  1, 4, '2026-02-03', 'Completed'),
(5,  4, 3, '2026-02-14', 'Cancelled'),
(6,  2, 2, '2026-02-25', 'Completed'),
(7,  5, 6, '2026-03-02', 'Completed'),
(8,  1, 2, '2026-03-18', 'Completed'),
(9,  3, 4, '2026-03-30', 'Completed'),
(10, 6, 3, '2026-04-04', 'Completed'),
(11, 2, 2, '2026-04-10', 'Completed'),
(12, 1, 3, '2026-04-22', 'Completed'),
(13, 4, 6, '2026-05-05', 'Completed'),
(14, 2, 4, '2026-05-13', 'Completed'),
(15, 1, 2, '2026-05-27', 'Completed'),
(16, 7, 3, '2026-06-01', 'Completed'),
(17, 2, 2, '2026-06-09', 'Completed'),
(18, 1, 4, '2026-06-15', 'Pending'),
(19, 5, 6, '2026-06-20', 'Completed'),
(20, 3, 3, '2026-06-28', 'Cancelled');

INSERT INTO OrderItems VALUES
(1, 1, 5, 120), (1, 2, 10, 45),
(2, 4, 10, 80), (2, 5, 20, 25),
(3, 8, 2, 750), (3, 7, 2, 150),
(4, 1, 3, 120), (4, 3, 4, 35),
(5, 6, 10, 30),
(6, 4, 8, 80),  (6, 6, 5, 30),
(7, 2, 6, 45),  (7, 1, 2, 120),
(8, 8, 1, 750),
(9, 7, 5, 150), (9, 1, 4, 115),
(10, 1, 6, 120), (10, 2, 3, 45),
(11, 4, 12, 80),
(12, 3, 10, 35), (12, 5, 5, 25),
(13, 6, 20, 30), (13, 4, 5, 80),
(14, 5, 30, 25),
(15, 8, 2, 750), (15, 7, 1, 150),
(16, 2, 8, 45),  (16, 5, 10, 25),
(17, 4, 6, 80),  (17, 6, 10, 30),
(18, 1, 10, 120),
(19, 3, 2, 35),  (19, 7, 1, 150),
(20, 8, 1, 750);
GO


/* =====================================================================
   השאלות
   ===================================================================== */

/* ---------------- רמה 1 – JOIN (עד 5 דקות לשאלה) ---------------- */

-- שאלה 1:
-- הציגי את כל ההזמנות: מספר הזמנה, תאריך, סטטוס, שם הלקוח
-- ושם העובד המלא (שם פרטי + שם משפחה בעמודה אחת). מיון לפי תאריך.
select o.OrderID,o.OrderDate,o.Status,c.FullName,e.FirstName+' '+e.LastName as EmployeeName
from Orders o 
join Customers c on o.CustomerID=c.CustomerID
join Employees e on o.EmployeeID=e.EmployeeID
order by O.OrderDate;


-- שאלה 2:
-- הציגי את כל הלקוחות – כולל לקוחות שלא הזמינו אף פעם –
-- ולצד כל לקוח את מספר ההזמנות שלו (בכל סטטוס). לקוח בלי הזמנות יציג 0.
select FullName,count(o.CustomerID) as amount_orders
from Customers c
left join Orders o on c.CustomerID=o.CustomerID
group by c.CustomerID, C.FullName;

-- שאלה 3:
-- הציגי את המוצרים שלא הוזמנו אף פעם (באף הזמנה, בכל סטטוס).
select ProductID,Name
from Products p
where not EXISTS (select oi.ProductID from [dbo].[OrderItems]oi  where p.ProductID=oi.ProductID );



-- שאלה 4:
-- הציגי כל עובד ולצידו את שם המנהל שלו.
-- עובד בלי מנהל יופיע עם הטקסט 'No Manager'.
select e1.FirstName+' '+e1.LastName as Worker,IsNull(e2.FirstName+' '+e2.LastName,'No manager')  as Manager 
from Employees e1 left join Employees e2 on e1.ManagerID=e2.EmployeeID;

-- שאלה 5:
-- הציגי את כל שורות ההזמנות ממרץ 2026: מספר הזמנה, תאריך,
-- שם מוצר, שם קטגוריה, כמות ומחיר יחידה.
select o.OrderID,OrderDate,p.Name as productName,c.Name as categoreyName,Quantity,UnitPrice
from Orders o
join OrderItems oi on o.OrderID=oi.OrderID
join Products p on p.ProductID=oi.ProductID
join Categories c on p.CategoryID=c.CategoryID
where month(o.OrderDate)=3 and year(o.OrderDate)=2026;


/* ------------- רמה 2 – GROUP BY / HAVING / תת-שאילתות (עד 10 דקות) ------------- */

-- שאלה 6:
-- הציגי את סך ההכנסות לכל קטגוריה, רק לקטגוריות שההכנסות שלהן מעל 5,000.
-- מיון מהגבוה לנמוך.
select sum(Quantity*UnitPrice) as sum_,p.CategoryID,c.Name
from OrderItems oi
join Products p on oi.ProductID=p.ProductID
join Categories c on p.CategoryID=c.CategoryID
join Orders o on o.OrderID=oi.OrderID
where o.Status='Completed'
group by p.CategoryID,c.Name
having sum(Quantity*UnitPrice)>5000
order by sum(Quantity*UnitPrice) desc;


-- שאלה 7:
-- הציגי לקוחות שיש להם יותר מ-2 הזמנות שהושלמו ('Completed'),
-- עם מספר ההזמנות וסך הסכום שהוציאו.
select o.CustomerID,FullName,sum([Quantity]*[UnitPrice])sum_,count(distinct o.OrderID) as amount
from Customers c
join Orders o on c.CustomerID=o.CustomerID
join [dbo].[OrderItems] oi on o.OrderID=oi.OrderID
where Status='Completed'
group by o.CustomerID,FullName
having count(o.OrderID)>2 ;
-- שאלה 8:
-- הציגי את המוצרים שהכמות הכוללת שנמכרה מהם (בהזמנות שהושלמו)
-- גבוהה מהממוצע של הכמות הכוללת לכל המוצרים שנמכרו.
with cte as
(select sum([Quantity])as TotalQty,ProductID  
from[dbo].[OrderItems] oi
join [dbo].[Orders] o on o.OrderID=oi.OrderID
where Status='Completed' 
group by  [ProductID])

select Name,cte.ProductID 
FROM cte 
join Products p on cte.ProductID=p.ProductID
where TotalQty > (SELECT AVG(TotalQty) FROM cte);

-- שאלה 9:
-- הציגי עובדים שהשכר שלהם גבוה מהשכר הממוצע במחלקה שלהם.
-- הציגי גם את שם המחלקה ואת הממוצע של המחלקה.
select [EmployeeID],[FirstName]+' '+[LastName] as FullName,[Name],e1.avg_salary
from [dbo].[Employees]e
join Departments d on e.DepartmentID = d.DepartmentID
join 
(select avg(salary) as avg_salary,[DepartmentID] from[dbo].[Employees] e  group by e.[DepartmentID])
as e1 on e.DepartmentID=e1.DepartmentID
where [Salary]>e1.avg_salary;

-- שאלה 10:
-- הציגי לקוחות שהיתה להם הזמנה שהושלמה בכל אחד מהחודשים
-- אפריל, מאי ויוני 2026.
select FullName
from Customers c
join Orders o on c.CustomerID=o.CustomerID
where Status='Completed' and year([OrderDate])=2026 and month([OrderDate]) between 4 and 6
group by o.CustomerID,FullName
having count(distinct month([OrderDate]))=3 



-- שאלה 11:
-- הציגי לכל חודש ב-2026: מספר החודש, מספר ההזמנות שהושלמו וסך ההכנסות,
-- ואת ההפרש בין מחיר הקטלוג (Products.Price) למחיר בפועל
-- (סכום ההנחות שניתנו באותו חודש).
select month([OrderDate])as 'Month', count(distinct o.[OrderID])as orders,sum(Quantity*UnitPrice)as Revenue, sum((p.Price-oi.UnitPrice)*Quantity) as Discount
from[dbo].[Orders] o
join [dbo].[OrderItems] oi on o.OrderID=oi.OrderID
join [dbo].[Products] p on  oi.[ProductID]=p.ProductID
where Status='Completed'and year([OrderDate])=2026
group by month([OrderDate]); 


/* ------------- רמה 3 – CTE / Window Functions / View / Function (עד 15 דקות) ------------- */

-- שאלה 12:
-- לכל לקוח, הציגי את ההזמנה הגדולה ביותר שלו (לפי סכום, רק הזמנות שהושלמו):
-- שם לקוח, מספר הזמנה, תאריך וסכום. השתמשי ב-CTE וב-ROW_NUMBER.

with cte as(
select o.[OrderID],[CustomerID],[OrderDate],sum([Quantity]*[UnitPrice])as Total
from [dbo].[Orders] o
join [dbo].[OrderItems]oi on o.OrderID=oi.OrderID
where Status='Completed'
group by o.[OrderID],[CustomerID],[OrderDate]),
Ranked AS (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY CustomerID ORDER BY Total DESC) AS rn
    FROM cte
)
select FullName,OrderID,OrderDate,Total
from Ranked r
join Customers c on r.CustomerID=c.CustomerID
where rn =1;



-- שאלה 13:
-- הציגי את ההכנסות לפי חודש ב-2026, ולצידן סכום מצטבר (Running Total)
-- מתחילת השנה.
with cte as(
select  month([OrderDate])as month_ ,sum([Quantity]*[UnitPrice]) as sum_
from [dbo].[OrderItems] oi
join [dbo].[Orders] o on oi.[OrderID]=o.[OrderID]
where year([OrderDate])=2026 and Status = 'Completed'
group by month([OrderDate]))

select month_,sum_ ,sum(sum_) over ( order by month_ ) as sum_total
from cte;

-- שאלה 14:
-- הציגי את 2 העובדים בעלי השכר הגבוה ביותר בכל מחלקה.
-- במקרה של שוויון בשכר – יש להציג את כל העובדים השווים.
-- (רמז: חשבי איזו פונקציה מתאימה – ROW_NUMBER, RANK או DENSE_RANK – ולמה.)
with cte as(
select [EmployeeID], [FirstName]+' '+[LastName] as fullname, RANK() over (partition by[DepartmentID] order by salary desc ) as r
from [dbo].[Employees])

select fullName,salary,[Name]
from cte
join [dbo].[Employees] e on e.EmployeeID=cte.EmployeeID
join[dbo].[Departments] d on e.DepartmentID=d.DepartmentID
where r<=2;


-- שאלה 15:
-- לכל הזמנה של כל לקוח (בכל סטטוס), הציגי כמה ימים עברו מההזמנה הקודמת
-- של אותו לקוח. להזמנה הראשונה של כל לקוח יופיע NULL.
with cte as(
select [CustomerID],[OrderID],LAG([OrderDate]) over( partition by [CustomerID]  order by [OrderDate]  ) as prevDate
from [dbo].[Orders])
select cte.[CustomerID],cte.[OrderID],datediff(day,prevDate,[OrderDate])
from [dbo].[Orders] o
join cte on o.[OrderID]=cte.[OrderID];
-- שאלה 16:
-- א. צרי View בשם vw_OrderTotals שמחזיר לכל הזמנה שהושלמה:
--    OrderID, OrderDate, CustomerID וסכום ההזמנה (Total).
-- ב. השתמשי ב-View כדי להציג את הסכום הממוצע להזמנה בכל עיר.
GO
create view vw_OrderTotals ([OrderID],[OrderDate],[CustomerID],total)
as select o.[OrderID],[OrderDate],[CustomerID],sum([Quantity]*[UnitPrice]) as total
from [dbo].[Orders] o
join [dbo].[OrderItems] oi
on o.OrderID=oi.OrderID
where Status='Completed'
group by o.[OrderID],[OrderDate],[CustomerID]
GO
select avg(total) as avg,[City]
from vw_OrderTotals vw
join Customers c on vw.CustomerID=c.CustomerID
group by [City];

-- שאלה 17:
-- א. צרי פונקציה סקלרית dbo.fn_CustomerTotal(@CustomerID INT)
--    שמחזירה את הסכום הכולל שהלקוח הוציא (רק הזמנות שהושלמו).
--    לקוח בלי הזמנות יחזיר 0 ולא NULL.
-- ב. השתמשי בפונקציה כדי להציג את כל הלקוחות ואת הסכום הכולל של כל אחד,
--    מהגבוה לנמוך.
GO
create or alter function fn_CustomerTotal(@CustomerID INT)
returns DECIMAL(10,2)
as begin
	return(select isNull(sum([Quantity]*[UnitPrice]),0) as total
	from [dbo].[OrderItems] oi
	join [dbo].[Orders] o on o.OrderID=oi.OrderID
	where [CustomerID]=@CustomerID and Status='Completed' )
end

GO
select [FullName],dbo.fn_CustomerTotal([CustomerID]) as sum_
from [dbo].[Customers]
order by sum_ desc;


/* =====================================================================
   סיימת? בדקי את עצמך:
   - האם כל שאילתה רצה בלי שגיאות?
   - האם את יכולה להסביר כל שורה – ולמה בחרת בה?
   - האם התוצאות הגיוניות? (למשל: בשאלה 2 – לקוח 8 צריך להופיע עם 0)
   ===================================================================== */
