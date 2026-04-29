CREATE DATABASE LibraryManagement;
USE LibraryManagement;

CREATE TABLE Book (
    BookID VARCHAR(10) PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    Author VARCHAR(100),
    NamPhatHanh INT,
    Quantity INT DEFAULT 0
);

CREATE TABLE Reader (
    ReaderID VARCHAR(10) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100),
    Phone VARCHAR(15),
    BirthDate DATE
);

CREATE TABLE Borrow_Card (
    CardID VARCHAR(10) PRIMARY KEY,
    BorrowDate DATE,
    ReturnDate DATE,
    ReaderID VARCHAR(10),
    FOREIGN KEY (ReaderID)
	REFERENCES Reader(ReaderID)
);

CREATE TABLE Borrow_Detail (
    CardID VARCHAR(10),
    BookID VARCHAR(10),
    BookStatus VARCHAR(10),
    Fee DECIMAL(10,2),
    PRIMARY KEY (CardID, BookID),
    FOREIGN KEY (CardID)
	REFERENCES Borrow_Card(CardID),
    FOREIGN KEY (BookID)
	REFERENCES Book(BookID)
);

ALTER TABLE Reader
ADD Address TEXT;

INSERT INTO Book VALUES
('B001','Lập trình SQL căn bản','Nguyễn Văn A',2020,10),
('B002','Dế Mèn Phiêu Lưu Ký','Nguyễn Nhật Ánh',2018,5),
('B003','Mắt Biếc','Nguyễn Nhật Ánh',2019,7),
('B004','The Call of the Wild','Jack London',2015,8),
('B005','White Fang','Jack London',2017,6);

INSERT INTO Reader VALUES
('R001','Nguyễn Văn Nam','nam@gmail.com','0901111111','2000-05-01','TPHCM'),
('R002','Trần Thị Lan','lan@gmail.com','0902222222','2001-03-02','TPHCM'),
('R003','Lê Minh Hoàng',NULL,'0903333333','2002-07-10','TPHCM'),
('R004','Phạm Thị Hoa','hoa@gmail.com','0904444444','2000-09-20','TPHCM'),
('R005','Nguyễn Văn Bình','binh@gmail.com','0905555555','1999-12-15','TPHCM');

INSERT INTO Borrow_Card VALUES
('PM001','2026-04-01','2026-04-10','R001'),
('PM002','2026-04-05','2026-04-15','R002'),
('PM003','2026-03-10','2026-03-20','R003'),
('PM004','2026-04-12','2026-04-22','R004'),
('PM005','2026-02-18','2026-02-28','R005');

INSERT INTO Borrow_Detail VALUES
('PM001','B001','Mới',5000),
('PM001','B004','Cũ',3000),
('PM002','B002','Mới',4000),
('PM003','B003','Cũ',2000),
('PM004','B005','Mới',3500);

UPDATE Book
SET Quantity = Quantity + 5
WHERE Author = 'Nguyễn Nhật Ánh';

DELETE FROM Reader
WHERE Email IS NULL;

SELECT *
FROM Book
WHERE NamPhatHanh BETWEEN 2015 AND 2023;

-- những cái còn lại em không biết làm
DROP TABLE Borrow_Detail;
DROP TABLE Borrow_Card;