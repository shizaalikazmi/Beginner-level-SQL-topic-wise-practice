CREATE TABLE Library_raw (
    BookID INT,
    BookTitle VARCHAR(50),
    AuthorName VARCHAR(50),
    PublisherName VARCHAR(50),
    PublisherCity VARCHAR(50)
);
INSERT INTO Library_raw VALUES
(1, 'DBMS', 'C.J. Date', 'Pearson', 'NYC'),
(2, 'Algorithms', 'CLRS', 'MIT Press', 'Boston'),
(3, 'DBMS', 'C.J. Date', 'OReilly', 'SF');
-- Publishers table
CREATE TABLE Publishers_3NF (
    PublisherID INT IDENTITY(1,1) PRIMARY KEY,
    PublisherName VARCHAR(50),
    PublisherCity VARCHAR(50)
);
INSERT INTO Publishers_3NF (PublisherName, PublisherCity)
SELECT DISTINCT PublisherName, PublisherCity FROM Library_raw;
-- Authors table (assuming same author can write many books)
CREATE TABLE Authors_3NF (
    AuthorID INT IDENTITY(1,1) PRIMARY KEY,
    AuthorName VARCHAR(50)
);
INSERT INTO Authors_3NF (AuthorName)
SELECT DISTINCT AuthorName FROM Library_raw;
-- Books table (3NF)
CREATE TABLE Books_3NF (
    BookID INT PRIMARY KEY,
    BookTitle VARCHAR(50),
    AuthorID INT,
    PublisherID INT,
    FOREIGN KEY (AuthorID) REFERENCES Authors_3NF(AuthorID),
    FOREIGN KEY (PublisherID) REFERENCES Publishers_3NF(PublisherID)
);
INSERT INTO Books_3NF (BookID, BookTitle, AuthorID, PublisherID)
SELECT l.BookID, l.BookTitle, a.AuthorID, p.PublisherID
FROM Library_raw l
JOIN Authors_3NF a ON l.AuthorName = a.AuthorName
JOIN Publishers_3NF p ON l.PublisherName = p.PublisherName AND l.PublisherCity = p.PublisherCity;