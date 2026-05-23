
CREATE TABLE Class (
    ClassID INT PRIMARY KEY,
    ClassName VARCHAR(100) NOT NULL,
    SchoolYear VARCHAR(20) NOT NULL
);


CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    BirthDate DATE,
    ClassID INT,
    
    CONSTRAINT FK_Student_Class
    FOREIGN KEY (ClassID)
    REFERENCES Class(ClassID)
);