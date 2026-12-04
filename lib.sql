drop database aimlbt17;
drop database employees;
drop database myfirstjob;
create database myproject;
drop database myproject;


CREATE DATABASE LibraryDB;
USE LibraryDB;
CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    genre VARCHAR(50),
    published_year INT,
    copies_available INT DEFAULT 1
);

CREATE TABLE Members (
    member_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    join_date DATE
);

CREATE TABLE Loans (
    loan_id INT PRIMARY KEY,
    book_id INT,
    member_id INT,
    loan_date DATE NOT NULL,
    return_date DATE, -- NULL means the book is still checked out
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

INSERT INTO Books (book_id, title, author, genre, published_year, copies_available) VALUES
(1, 'The Hobbit', 'J.R.R. Tolkien', 'Fantasy', 1937, 3),
(2, '1984', 'George Orwell', 'Dystopian', 1949, 2),
(3, 'Clean Code', 'Robert C. Martin', 'Technology', 2008, 1),
(4, 'Dune', 'Frank Herbert', 'Sci-Fi', 1965, 4),
(5, 'Atomic Habits', 'James Clear', 'Self-Help', 2018, 0);

INSERT INTO Members (member_id, full_name, email, join_date) VALUES
(101, 'Sara Al-Sabah', 'sara@example.com', '2025-01-15'),
(102, 'Omar Khalid', 'omar@example.com', '2025-03-22'),
(103, 'Layla Hassan', 'layla@example.com', '2025-06-10');

INSERT INTO Loans (loan_id, book_id, member_id, loan_date, return_date) VALUES
(1001, 1, 101, '2026-11-01', '2026-11-15'),
(1002, 5, 102, '2026-11-20', NULL),
(1003, 2, 101, '2026-11-25', NULL),
(1004, 3, 103, '2026-10-10', '2026-10-24');

SELECT * FROM Books;

SELECT title, author, published_year 
FROM Books 
WHERE genre IN ('Fantasy', 'Sci-Fi') AND copies_available > 0
ORDER BY published_year DESC;


UPDATE Loans 
SET return_date = '2026-12-04' 
WHERE loan_id = 1002;

UPDATE Books 
SET copies_available = copies_available + 1 
WHERE book_id = 5;

DELETE FROM Loans WHERE loan_id = 1004;

SELECT genre, COUNT(*) AS total_titles, SUM(copies_available) AS total_copies
FROM Books
GROUP BY genre;

SELECT member_id, COUNT(loan_id) AS books_borrowed
FROM Loans
GROUP BY member_id
HAVING COUNT(loan_id) > 1;


SELECT Members.full_name, Books.title, Loans.loan_date, Loans.return_date
FROM Loans
INNER JOIN Members ON Loans.member_id = Members.member_id
INNER JOIN Books ON Loans.book_id = Books.book_id;

SELECT Books.title, Loans.loan_date
FROM Books
LEFT JOIN Loans ON Books.book_id = Loans.book_id;

SELECT title, published_year 
FROM Books 
WHERE published_year > (SELECT AVG(published_year) FROM Books);

CREATE VIEW ActiveLoans AS
SELECT Members.full_name, Books.title, Loans.loan_date
FROM Loans
JOIN Members ON Loans.member_id = Members.member_id
JOIN Books ON Loans.book_id = Books.book_id
WHERE Loans.return_date IS NULL;

SELECT * FROM ActiveLoans;