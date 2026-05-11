CREATE TABLE Books (
    ISBN VARCHAR(20) PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Quantity INT
);

CREATE TABLE Members (
    MemberID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(20)
);


CREATE TABLE Loans (
    LoanID INT PRIMARY KEY,
    MemberID INT,
    ISBN VARCHAR(20),
    LoanDate DATE,
    ReturnDate DATE
);

CREATE TABLE Authors (
    AuthorID INT PRIMARY KEY,
    Name VARCHAR(100),
    Nationality VARCHAR(50),
    BirthYear INT
);

INSERT INTO Authors VALUES
(1, 'J.K. Rowling', 'British', 1965),
(2, 'George Orwell', 'British', 1903),
(3, 'Paulo Coelho', 'Brazilian', 1947),
(4, 'Dan Brown', 'American', 1964),
(5, 'Harper Lee', 'American', 1926);


INSERT INTO Books VALUES
('ISBN001', 'Harry Potter', 'J.K. Rowling', 'Fantasy', 10),
('ISBN002', '1984', 'George Orwell', 'Dystopian', 8),
('ISBN003', 'Animal Farm', 'George Orwell', 'Political Fiction', 6),
('ISBN004', 'The Alchemist', 'Paulo Coelho', 'Adventure', 12),
('ISBN005', 'Inferno', 'Dan Brown', 'Thriller', 7),
('ISBN006', 'Digital Fortress', 'Dan Brown', 'Tech Thriller', 5),
('ISBN007', 'To Kill a Mockingbird', 'Harper Lee', 'Classic', 9),
('ISBN008', 'Brida', 'Paulo Coelho', 'Fiction', 4),
('ISBN009', 'Angels and Demons', 'Dan Brown', 'Mystery', 11),
('ISBN010', 'Fantastic Beasts', 'J.K. Rowling', 'Fantasy', 13);

INSERT INTO Members VALUES
(1,'Ali Khan','ali@gmail.com','03001111111'),
(2,'Ahmed Noor','ahmed@gmail.com','03002222222'),
(3,'Sara Ali','sara@gmail.com','03003333333'),
(4,'Fatima Khan','fatima@gmail.com','03004444444'),
(5,'Usman Tariq','usman@gmail.com','03005555555'),
(6,'Hina Malik','hina@gmail.com','03006666666'),
(7,'Bilal Ahmed','bilal@gmail.com','03007777777'),
(8,'Ayesha Noor','ayesha@gmail.com','03008888888'),
(9,'Zain Ali','zain@gmail.com','03009999999'),
(10,'Hamza Khan','hamza@gmail.com','03110000000'),
(11,'Mariam Asif','mariam@gmail.com','03111111111'),
(12,'Tariq Mahmood','tariq@gmail.com','03112222222'),
(13,'Noor Fatima','noor@gmail.com','03113333333'),
(14,'Asad Ali','asad@gmail.com','03114444444'),
(15,'Iqra Khan','iqra@gmail.com','03115555555'),
(16,'Saad Ahmed','saad@gmail.com','03116666666'),
(17,'Laiba Noor','laiba@gmail.com','03117777777'),
(18,'Hassan Ali','hassan@gmail.com','03118888888'),
(19,'Anaya Khan','anaya@gmail.com','03119999999'),
(20,'Umar Farooq','umar@gmail.com','03220000000');

INSERT INTO Loans VALUES
(1, 1, 'ISBN001', '2026-05-01', '2026-05-10'),
(2, 2, 'ISBN005', '2026-05-02', '2026-05-11'),
(3, 3, 'ISBN005', '2026-05-03', '2026-05-12'),
(4, 4, 'ISBN002', '2026-05-01', '2026-05-08'),
(5, 5, 'ISBN004', '2026-05-02', '2026-05-09'),
(6, 6, 'ISBN007', '2026-04-28', '2026-05-05'),
(7, 7, 'ISBN003', '2026-04-30', '2026-05-07'),
(8, 8, 'ISBN006', '2026-05-01', '2026-05-15'),
(9, 9, 'ISBN009', '2026-05-02', '2026-05-16'),
(10, 10, 'ISBN010', '2026-04-29', '2026-05-06'),
(11, 11, 'ISBN001', '2026-05-03', '2026-05-10'),
(12, 12, 'ISBN008', '2026-05-01', '2026-05-14'),
(13, 13, 'ISBN005', '2026-05-04', '2026-05-11'),
(14, 14, 'ISBN002', '2026-04-27', '2026-05-04'),
(15, 15, 'ISBN004', '2026-05-02', '2026-05-09');


SELECT COUNT(*) as 'Total Books' FROM Books;
SELECT COUNT(*) as 'Total Members' FROM Members;
SELECT COUNT(*) as 'Total Authors' FROM Authors;



SELECT * FROM Books
WHERE Author = 'Dan Brown';


DROP TABLE Authors;


SELECT DISTINCT Members.Name, Books.Title
FROM Members
INNER JOIN Loans ON Members.MemberID = Loans.MemberID
INNER JOIN Books ON Loans.ISBN = Books.ISBN
WHERE Loans.ISBN = 'ISBN005';


ALTER TABLE Members
ADD MembershipType VARCHAR(20);

