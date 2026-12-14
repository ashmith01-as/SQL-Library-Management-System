
-- LIBRARY MANAGEMENT SYSTEM

CREATE DATABASE LibraryDB;

USE LibraryDB;

-- 1. Create Books Table
CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100),
    category VARCHAR(50),
    available_copies INT DEFAULT 1
);

-- 2. Create Members Table
CREATE TABLE Members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15)
);

-- 3. Create Borrowing Table
CREATE TABLE Borrowing (
    borrow_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT,
    member_id INT,
    borrow_date DATE NOT NULL,
    return_date DATE,
    status VARCHAR(20) DEFAULT 'Borrowed',
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

-- 4. Insert Book Records
INSERT INTO Books (title, author, category, available_copies)
VALUES
('Java Programming', 'James Gosling', 'Programming', 5),
('Python Basics', 'Mark Lutz', 'Programming', 4),
('Database Systems', 'Raghu Ramakrishnan', 'Database', 3),
('SQL Fundamentals', 'John Smith', 'Database', 2),
('Data Structures', 'Robert Lafore', 'Computer Science', 4);

-- 5. Insert Member Records
INSERT INTO Members (member_name, email, phone)
VALUES
('Ashmith Dasari', 'ashmith@example.com', '9876543210'),
('Rahul Kumar', 'rahul@example.com', '9876543211'),
('Priya Sharma', 'priya@example.com', '9876543212');

-- 6. View All Books
SELECT * FROM Books;

-- 7. View All Members
SELECT * FROM Members;

-- 8. Search Books by Category
SELECT * FROM Books
WHERE category = 'Programming';

-- 9. Borrow a Book
INSERT INTO Borrowing
(book_id, member_id, borrow_date, status)
VALUES (1, 1, CURDATE(), 'Borrowed');

UPDATE Books
SET available_copies = available_copies - 1
WHERE book_id = 1 AND available_copies > 0;

-- 10. View Borrowing Details
SELECT
    B.borrow_id,
    M.member_name,
    BK.title,
    B.borrow_date,
    B.return_date,
    B.status
FROM Borrowing B
JOIN Members M ON B.member_id = M.member_id
JOIN Books BK ON B.book_id = BK.book_id;

-- 11. Return a Book
UPDATE Borrowing
SET return_date = CURDATE(),
    status = 'Returned'
WHERE borrow_id = 1
AND status = 'Borrowed';

UPDATE Books
SET available_copies = available_copies + 1
WHERE book_id = 1;

-- 12. Find Available Books
SELECT * FROM Books
WHERE available_copies > 0;

-- 13. Count Books by Category
SELECT category, COUNT(*) AS total_books
FROM Books
GROUP BY category;

-- 14. Find Currently Borrowed Books
SELECT * FROM Borrowing
WHERE status = 'Borrowed';

-- 15. Find Overdue Books
SELECT
    B.borrow_id,
    M.member_name,
    BK.title,
    B.borrow_date
FROM Borrowing B
JOIN Members M ON B.member_id = M.member_id
JOIN Books BK ON B.book_id = BK.book_id
WHERE B.status = 'Borrowed'
AND B.borrow_date < DATE_SUB(CURDATE(), INTERVAL 14 DAY);

-- 16. Total Borrowing Records
SELECT COUNT(*) AS total_borrowings
FROM Borrowing;
