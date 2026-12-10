/* =====================================================================
   SQL Practice Test 2 – Library (T-SQL / SQL Server)
   =====================================================================

   הוראות:
   1. הריצי את החלק הראשון (יצירת מסד הנתונים, הטבלאות והנתונים).
   2. ענו על 8 השאלות שבסוף הקובץ. כתבי כל פתרון מתחת לשאלה.
   על הנתונים:
   - כל השאלה היא ל-14 יום (DueDate).
   - ReturnDate = NULL פירושו שהספר עוד לא הוחזר.
   - "איחור" = הספר הוחזר אחרי ה-DueDate.

   ===================================================================== */

CREATE DATABASE LibraryPractice;
GO
USE LibraryPractice;
GO

/* ---------------------------- Tables ---------------------------- */

CREATE TABLE Genres (
    GenreID INT PRIMARY KEY,
    Name    VARCHAR(50) NOT NULL
);

CREATE TABLE Books (
    BookID      INT PRIMARY KEY,
    Title       VARCHAR(100) NOT NULL,
    GenreID     INT NOT NULL REFERENCES Genres(GenreID),
    PublishYear INT NOT NULL
);

CREATE TABLE Members (
    MemberID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    City     VARCHAR(50) NOT NULL,
    JoinDate DATE NOT NULL
);

CREATE TABLE Loans (
    LoanID     INT PRIMARY KEY,
    BookID     INT NOT NULL REFERENCES Books(BookID),
    MemberID   INT NOT NULL REFERENCES Members(MemberID),
    LoanDate   DATE NOT NULL,
    DueDate    DATE NOT NULL,
    ReturnDate DATE NULL
);
GO

/* ---------------------------- Data ---------------------------- */

INSERT INTO Genres VALUES
(1, 'History'), (2, 'Science'), (3, 'Cooking'), (4, 'Travel');

INSERT INTO Books VALUES
(1,  'Ancient Empires',    1, 2015),
(2,  'The Silk Road',      1, 2019),
(3,  'Modern Wars',        1, 2021),
(4,  'Physics Basics',     2, 2018),
(5,  'The Cell',           2, 2020),
(6,  'Stars and Planets',  2, 2022),
(7,  'Bread at Home',      3, 2017),
(8,  'Soups of the World', 3, 2023),
(9,  'Mountain Trails',    4, 2024),
(10, 'Island Guide',       4, 2025),
(11, 'Spices',             3, 2024);

INSERT INTO Members VALUES
(1, 'Aharon Bloch', 'Jerusalem',    '2023-02-01'),
(2, 'Baruch Segal', 'Bnei Brak',    '2023-06-10'),
(3, 'Chaim Dayan',  'Jerusalem',    '2024-01-20'),
(4, 'Dov Hirsch',   'Elad',         '2024-09-05'),
(5, 'Ezra Peretz',  'Beit Shemesh', '2025-03-15'),
(6, 'Gad Shapira',  'Bnei Brak',    '2025-12-01');

INSERT INTO Loans VALUES
(1,  1,  1, '2026-01-04', '2026-01-18', '2026-01-15'),
(2,  4,  2, '2026-01-10', '2026-01-24', '2026-01-30'),
(3,  2,  1, '2026-01-20', '2026-02-03', '2026-02-01'),
(4,  7,  3, '2026-02-02', '2026-02-16', '2026-02-16'),
(5,  1,  2, '2026-02-08', '2026-02-22', '2026-03-01'),
(6,  5,  4, '2026-03-02', '2026-03-16', '2026-03-14'),
(7,  4,  1, '2026-03-01', '2026-03-15', '2026-03-20'),
(8,  3,  3, '2026-03-05', '2026-03-19', '2026-03-18'),
(9,  1,  5, '2026-03-12', '2026-03-26', '2026-03-25'),
(10, 6,  2, '2026-04-02', '2026-04-16', '2026-04-15'),
(11, 4,  3, '2026-04-10', '2026-04-24', '2026-05-04'),
(12, 2,  1, '2026-05-01', '2026-05-15', '2026-05-14'),
(13, 7,  5, '2026-05-03', '2026-05-17', '2026-05-16'),
(14, 5,  1, '2026-05-11', '2026-05-25', '2026-05-30'),
(15, 9,  4, '2026-05-20', '2026-06-03', '2026-06-02'),
(16, 4,  2, '2026-06-01', '2026-06-15', NULL),
(17, 1,  1, '2026-06-08', '2026-06-22', NULL),
(18, 3,  5, '2026-06-20', '2026-07-04', NULL),
(19, 6,  1, '2026-06-25', '2026-07-09', NULL),
(20, 2,  3, '2025-12-20', '2026-01-03', '2026-01-02'),
(21, 10, 4, '2026-06-10', '2026-06-24', '2026-06-22');
GO


/* =====================================================================
   השאלות
   ===================================================================== */

-- שאלה 1:
-- הציגי לכל מנוי את שמו ואת מספר ההשאלות שלו (כל השנים),
-- כולל מנויים שלא השאילו אף פעם. מיון ממספר ההשאלות הגבוה לנמוך.
select m.[MemberID], [FullName],count([LoanID]) as amount_loans
from[dbo].[Members] m
left join [dbo].[Loans] l on l.MemberID=m.MemberID
group by m.[MemberID],[FullName]
order by amount_loans desc;

-- שאלה 2:
-- הציגי את הספרים שלא הושאלו אף פעם: שם הספר ושם הז'אנר.
select [BookID],[Title],[Name]
from [dbo].[Books] b
join [dbo].[Genres] g on b.GenreID=g.GenreID
where not exists (select [BookID] from [dbo].[Loans] l where l.BookID=b.BookID);
-- שאלה 3:
-- הציגי ז'אנרים שהיו בהם יותר מ-4 השאלות ב-2026 (לפי LoanDate):
-- שם הז'אנר, מספר ההשאלות, ומספר המנויים השונים שהשאילו ממנו.
select [Name],count([LoanID]) as loans,count(distinct [MemberID])as members
from [dbo].[Loans] l
join [dbo].[Books] b on l.BookID=b.BookID
join [dbo].[Genres] g on b.GenreID=g.GenreID
where  year([LoanDate])=2026
group by b.[GenreID],[Name]
having count([LoanID])>4;

-- שאלה 4:
-- הציגי את כל ההשאלות שהוחזרו באיחור: שם המנוי, שם הספר,
-- מספר ימי האיחור, וקנס של 2 ש"ח לכל יום איחור.
-- מיון מהאיחור הגדול לקטן.
select [FullName],[Title],datediff(day,[DueDate],[ReturnDate])as days_Late,datediff(day,[DueDate],[ReturnDate])*2 sum_late
from [dbo].[Members] m
join [dbo].[Loans] l on m.MemberID=l.MemberID
join [dbo].[Books] b on l.BookID=b.BookID
where [ReturnDate]>[DueDate]
order by days_Late desc;
-- שאלה 5:
-- הציגי מנויים שמספר ההשאלות שלהם (כל השנים) גבוה מהממוצע
-- של מספר ההשאלות למנוי. הממוצע מחושב רק על מנויים שהשאילו לפחות פעם אחת.
-- הציגי את השם, את מספר ההשאלות ואת הממוצע.
with cte as(
select [MemberID],count([LoanID]) as count_loans
from[dbo].[Loans]
group by [MemberID]
)
select [FullName],count_loans,(select avg(count_loans)*1.0 from cte) as avg_loans
from [dbo].[Members] m
join cte on m.MemberID=cte.MemberID 
where count_loans>(select avg(count_loans) *1.0 from cte)



 






-- שאלה 6:
-- לכל ז'אנר, הציגי את הספר שהושאל הכי הרבה פעמים (כל השנים):
-- שם הז'אנר, שם הספר ומספר ההשאלות.
-- אם יש שוויון במקום הראשון – הציגי את כל הספרים השווים.
-- ז'אנר שאף ספר בו לא הושאל – לא יופיע.

with cte as(
select l.[BookID],[Name],[Title],count([LoanID]) as count_loans,RANK() over (partition by b.[GenreID] order by count([LoanID]) desc ) as r
from [dbo].[Books] b
join [dbo].[Loans] l on b.BookID=l.BookID
join [dbo].[Genres] g on g.GenreID=b.GenreID
group by l.[BookID],[Name],[Title],b.[GenreID])

select [Name],Title,count_loans
from cte
where r<=1;



-- שאלה 7:
-- הציגי לכל חודש ב-2026 (לפי LoanDate): מספר החודש, מספר ההשאלות,
-- וההפרש לעומת החודש הקודם (כמה יותר או פחות).
-- לחודש הראשון יופיע NULL.
with cte as(
select  month([LoanDate]) as month_,count([LoanID])as amount_loans
from [dbo].[Loans]
where  year([LoanDate])=2026
group by month([LoanDate])
)
select month_,amount_loans,amount_loans-LAG(amount_loans) over ( order by month_ )as difference_month
from cte;

-- שאלה 8:
-- א. צרי View בשם vw_OpenLoans שמחזיר את כל ההשאלות שעוד לא הוחזרו:
--    LoanID, MemberID, שם המנוי, שם הספר, DueDate,
--    ומספר ימי האיחור נכון לתאריך 2026-07-01
--    (אם עוד לא עבר ה-DueDate – 0, לא מספר שלילי).
-- ב. השתמשי ב-View כדי להציג מנויים שיש להם יותר מהשאלה פתוחה אחת,
--    עם מספר ההשאלות הפתוחות וסך ימי האיחור שלהם.
GO
create view vw_OpenLoans([LoanID],[MemberID],[Title],[FullName],[DueDate],count_days_late)
as select [LoanID],l.[MemberID],[Title],[FullName],[DueDate], case when datediff(day,[DueDate],'2026-07-01')>0 then datediff(day,[DueDate],'2026-07-01')
when datediff(day,[DueDate],'2026-07-01')<=0 then 0 end count_days_late
from [dbo].[Loans] l
join [dbo].[Books] b on b.BookID=l.BookID
join [dbo].[Members]m on m.MemberID=l.MemberID
where  [ReturnDate] is null
GO
select [MemberID],[FullName],count([LoanID]) as count_open_loans,sum(count_days_late) as sum_days_loans
from vw_OpenLoans
group by [MemberID],[FullName]
having count([LoanID])>1



/* =====================================================================
   סיימת? בדקי את עצמך:
   - האם כל הקובץ רץ בלי שגיאות?
   - האם את יכולה להסביר כל שורה?
   - האם התוצאות הגיוניות? (למשל: בשאלה 1 – Gad Shapira צריך להופיע עם 0)
   ===================================================================== */
