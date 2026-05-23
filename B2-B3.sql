
CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL
);

CREATE TABLE Subject (
    SubjectID INT PRIMARY KEY,
    SubjectName VARCHAR(100) NOT NULL,
    Credits INT CHECK (Credits > 0)
);

CREATE TABLE Enrollment (
    StudentID INT,
    SubjectID INT,
    EnrollmentDate DATE NOT NULL,
    PRIMARY KEY (StudentID, SubjectID),
    CONSTRAINT FK_Enrollment_Student
    FOREIGN KEY (StudentID)
    REFERENCES Student(StudentID),

    CONSTRAINT FK_Enrollment_Subject
    FOREIGN KEY (SubjectID)
    REFERENCES Subject(SubjectID)
);