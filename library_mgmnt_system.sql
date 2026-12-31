CREATE DATABASE LibraryDB;

USE LibraryDB;
-- Create Books Table

CREATE TABLE Books (
    Book_ID INT PRIMARY KEY,
    Book_Name VARCHAR(100),
    Author VARCHAR(100),
    Status VARCHAR(20) DEFAULT 'Available'
);


-- Create Issue_Return Table

CREATE TABLE Issue_Return (
    Issue_ID INT PRIMARY KEY AUTO_INCREMENT,
    Book_ID INT,
    Student_Name VARCHAR(100),
    Issue_Date DATE,
    Return_Date DATE,
    FOREIGN KEY (Book_ID) REFERENCES Books(Book_ID)
);
INSERT INTO Books
(Book_ID, Book_Name, Author, Status)
VALUES
(101, 'Python Basics', 'John Smith', 'Available'),
(102, 'Data Science', 'David Miller', 'Available'),
(103, 'SQL for Beginners', 'James Brown', 'Available'),
(104, 'Machine Learning', 'Andrew Ng', 'Available'),
(105, 'Web Development', 'Robert Martin', 'Available'),
(106, 'Database Management', 'Thomas Connolly', 'Available'),
(107, 'Computer Networks', 'James Kurose', 'Available'),
(108, 'Operating Systems', 'Abraham Silberschatz', 'Available');
SELECT * FROM Books;
INSERT INTO Books
VALUES (109, 'Artificial Intelligence', 'Stuart Russell', 'Available');
SELECT * FROM Books;
SELECT * FROM Books
WHERE Book_ID = 101;
SELECT * FROM Books
WHERE Book_Name = 'Python Basics';
SELECT * FROM Books
WHERE Author = 'Andrew Ng';
UPDATE Books
SET Book_Name = 'Advanced Python',
    Author = 'Mark Lutz'
WHERE Book_ID = 101;
DELETE FROM Books
WHERE Book_ID = 109;
INSERT INTO Issue_Return
(Book_ID, Student_Name, Issue_Date)
VALUES
(101, 'Rahul Sharma', CURDATE());
UPDATE Books
SET Status = 'Issued'
WHERE Book_ID = 101;
UPDATE Issue_Return
SET Return_Date = CURDATE()
WHERE Book_ID = 101
AND Return_Date IS NULL;
SELECT * FROM Books
WHERE Status = 'Available';
SELECT * FROM Books
WHERE Status = 'Issued';
SELECT
    Books.Book_ID,
    Books.Book_Name,
    Issue_Return.Student_Name,
    Issue_Return.Issue_Date
FROM Books
JOIN Issue_Return
ON Books.Book_ID = Issue_Return.Book_ID
WHERE Issue_Return.Return_Date IS NULL;
SELECT * FROM Books;

SELECT * FROM Issue_Return;