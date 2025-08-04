CREATE DATABASE Bookstore;
USE Bookstore;

CREATE TABLE Books (
BookID INT AUTO_INCREMENT PRIMARY KEY,
Title TEXT(100),
Author TEXT(50),
Genre TEXT(30),
Price DECIMAL(10,2)
);

INSERT INTO Books (Title, Author, Genre, Price)
VALUES
("To Kill a Mockingbird", "Harper Lee", "Fiction", 15.99),
("1984", "George Orwell", "Fiction", 12.50),
("A Brief History of Time", "Stephen Hawking", "Science", 18.75),
("The Great Gatsby", "F. Scott Fitzgerald", "Fiction", 10.99),
("The Art of War", "Sun Tzu", "Philosophy", 7.99);

SELECT * FROM BOOKS WHERE (Genre = "Fiction" AND Price>12);

SELECT AVG(Price) AS AveragePrice FROM Books;

CREATE TABLE Sales (
SaleID INT AUTO_INCREMENT PRIMARY KEY,
BookID INT REFERENCES Books(BookID),
Quantity INT,
SaleDate DATE
);

INSERT INTO Sales (SaleID, BookID, Quantity, SaleDate)
VALUES
(1,1,2,"2024-12-01"),
(2,3,1,"2024-12-05"),
(3,2,3,"2024-12-08");

SELECT Books.Title, Sales.Quantity, Sales.SaleDate 
FROM Books
INNER JOIN Sales
-- ON Books.BookID = Sales.BookID;


