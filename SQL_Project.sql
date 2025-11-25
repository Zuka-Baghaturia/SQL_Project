USE SQL_Project;


CREATE TABLE Faculties (
    Faculty_ID INT PRIMARY KEY,
    FacultyName VARCHAR(100) UNIQUE
);



CREATE TABLE ClassRooms (
    ClassRoom_ID INT PRIMARY KEY,
    RoomNumber VARCHAR(10) UNIQUE,
    Capacity INT,
    Faculty_ID INT,
    FOREIGN KEY (Faculty_ID) REFERENCES Faculties(Faculty_ID)
);


CREATE TABLE Teachers (
    Teacher_ID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    BirthDate DATE NOT NULL,
    Age INT NOT NULL,
    Phone_Number VARCHAR(40) NOT NULL,
    Subject VARCHAR(100),
    Faculty_ID INT,
    FOREIGN KEY (Faculty_ID) REFERENCES Faculties(Faculty_ID)
);


CREATE TABLE Exams (
    Exam_ID INT PRIMARY KEY,
    Subject VARCHAR(100),
    ExamDate DATE,
    Teacher_ID INT,
    ClassRoom_ID INT,
    FOREIGN KEY (Teacher_ID) REFERENCES Teachers(Teacher_ID),
    FOREIGN KEY (ClassRoom_ID) REFERENCES ClassRooms(ClassRoom_ID)
);



CREATE TABLE Students (
    --Student_ID INT PRIMARY KEY,
    Student_ID INT IDENTITY(1,1) PRIMARY KEY,
    /*FirstName VARCHAR(50),
    LastName VARCHAR(50),
    BirthDate DATE,
    Age INT,
    Phone_Number VARCHAR(40),
    */
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    BirthDate DATE NOT NULL,
    Age INT NOT NULL,
    Phone_Number VARCHAR(40) NOT NULL,
    Teacher_ID INT,
    Exam_ID INT,
    Faculty_ID INT,
    ClassRoom_ID INT,
    FOREIGN KEY (Teacher_ID) REFERENCES Teachers(Teacher_ID),
    FOREIGN KEY (Exam_ID) REFERENCES Exams(Exam_ID),
    FOREIGN KEY (Faculty_ID) REFERENCES Faculties(Faculty_ID),
    FOREIGN KEY (ClassRoom_ID) REFERENCES ClassRooms(ClassRoom_ID)
);


CREATE TABLE Payments (
    Payment_ID INT PRIMARY KEY,
    Student_ID INT,
    Amount DECIMAL(10,2),
    PaymentDate DATE,
    PaymentType VARCHAR(50),
    FOREIGN KEY (Student_ID) REFERENCES Students(Student_ID)
);


CREATE TABLE Attendances (
    Attendance_ID INT PRIMARY KEY,
    Student_ID INT,
    ClassDate DATE,
    Status VARCHAR(20),
    Teacher_ID INT,
    FOREIGN KEY (Student_ID) REFERENCES Students(Student_ID),
    FOREIGN KEY (Teacher_ID) REFERENCES Teachers(Teacher_ID)
);



CREATE TABLE Subjects (
    Subject_ID INT PRIMARY KEY,
    SubjectName VARCHAR(100),
    Teacher_ID INT,
    FOREIGN KEY (Teacher_ID) REFERENCES Teachers(Teacher_ID)
);


CREATE TABLE Grades (
    Grade_ID INT PRIMARY KEY,
    Student_ID INT,
    Exam_ID INT,
    GradeValue DECIMAL(4,2),
    GradeDate DATE,
    FOREIGN KEY (Student_ID) REFERENCES Students(Student_ID),
    FOREIGN KEY (Exam_ID) REFERENCES Exams(Exam_ID)
);



CREATE TABLE Schedules (
    Schedule_ID INT PRIMARY KEY,
    ClassRoom_ID INT,
    Teacher_ID INT,
    ScheduleDate DATE,
    StartTime TIME,
    EndTime TIME,
    FOREIGN KEY (ClassRoom_ID) REFERENCES ClassRooms(ClassRoom_ID),
    FOREIGN KEY (Teacher_ID) REFERENCES Teachers(Teacher_ID)
);



INSERT INTO Faculties (Faculty_ID, FacultyName) VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Physics'),
(4, 'Economics'),
(5, 'Architecture');


INSERT INTO ClassRooms (ClassRoom_ID, RoomNumber, Capacity, Faculty_ID) VALUES
(1, 'A101', 30, 1),
(2, 'A102', 25, 2),
(3, 'B201', 40, 3),
(4, 'B202', 35, 4),
(5, 'C301', 50, 5);


INSERT INTO Teachers (Teacher_ID, FirstName, LastName, BirthDate, Age, Phone_Number, Subject, Faculty_ID) VALUES
(1, 'Nino', 'Gogoladze', '1985-04-12', 40, '+995599111001', 'Programming', 1),
(2, 'Giorgi', 'Kiknadze', '1980-08-20', 45, '+995599111002', 'Databases', 1),
(3, 'Lela', 'Javakhishvili', '1983-03-11', 42, '+995599111003', 'Calculus', 2),
(4, 'Dato', 'Kapanadze', '1982-06-25', 43, '+995599111004', 'Linear Algebra', 2),
(5, 'Mariam', 'Khutsishvili', '1987-11-14', 38, '+995599111005', 'Mechanics', 3),
(6, 'Irakli', 'Tsereteli', '1979-12-19', 46, '+995599111006', 'Quantum Physics', 3),
(7, 'Eka', 'Beridze', '1984-02-22', 41, '+995599111007', 'Microeconomics', 4),
(8, 'Luka', 'Gelashvili', '1986-05-17', 39, '+995599111008', 'Macroeconomics', 4),
(9, 'Tamar', 'Chkheidze', '1988-10-02', 37, '+995599111009', 'Design Basics', 5),
(10, 'Sandro', 'Nadiradze', '1981-01-05', 44, '+995599111010', 'Urban Planning', 5);





INSERT INTO Exams (Exam_ID, Subject, ExamDate, Teacher_ID, ClassRoom_ID) VALUES
(1, 'Programming', '2025-06-10', 1, 1),
(2, 'Databases', '2025-06-12', 2, 1),
(3, 'Calculus', '2025-06-14', 3, 2),
(4, 'Linear Algebra', '2025-06-16', 4, 2),
(5, 'Mechanics', '2025-06-18', 5, 3),
(6, 'Quantum Physics', '2025-06-20', 6, 3),
(7, 'Microeconomics', '2025-06-22', 7, 4),
(8, 'Macroeconomics', '2025-06-24', 8, 4),
(9, 'Design Basics', '2025-06-26', 9, 5),
(10, 'Urban Planning', '2025-06-28', 10, 5);





INSERT INTO Students (Student_ID, FirstName, LastName, BirthDate, Age, Phone_Number, Teacher_ID, Exam_ID, Faculty_ID, ClassRoom_ID) VALUES
(1, 'Ana', 'Beridze', '2004-01-12', 21, '+995593000001', 1, 1, 1, 1),
(2, 'Davit', 'Gogoladze', '2003-09-05', 22, '+995593000002', 1, 1, 1, 1),
(3, 'Mariam', 'Abuladze', '2004-03-20', 21, '+995593000003', 2, 2, 1, 1),
(4, 'Luka', 'Tsertsvadze', '2002-11-15', 23, '+995593000004', 3, 3, 2, 2),
(5, 'Eka', 'Javakhishvili', '2003-07-01', 22, '+995593000005', 3, 3, 2, 2),
(6, 'Nika', 'Chikhladze', '2001-10-23', 24, '+995593000006', 4, 4, 2, 2),
(7, 'Sopo', 'Khachidze', '2004-04-02', 21, '+995593000007', 5, 5, 3, 3),
(8, 'Irina', 'Gigauri', '2002-12-30', 23, '+995593000008', 6, 6, 3, 3),
(9, 'Zura', 'Kapanadze', '2003-02-10', 22, '+995593000009', 7, 7, 4, 4),
(10, 'Tatia', 'Kiknadze', '2004-05-25', 21, '+995593000010', 8, 8, 4, 4),
(11, 'Gvantsa', 'Chkhaidze', '2003-03-14', 22, '+995593000011', 9, 9, 5, 5),
(12, 'Lasha', 'Kobakhidze', '2002-09-10', 23, '+995593000012', 10, 10, 5, 5),
(13, 'Nini', 'Iosebidze', '2004-08-25', 21, '+995593000013', 1, 1, 1, 1),
(14, 'Irakli', 'Nadiradze', '2003-10-10', 22, '+995593000014', 2, 2, 1, 1),
(15, 'Tamar', 'Khutsishvili', '2002-12-01', 23, '+995593000015', 3, 3, 2, 2),
(16, 'Ana', 'Tavadze', '2001-05-05', 24, '+995593000016', 4, 4, 2, 2),
(17, 'Giorgi', 'Mchedlishvili', '2003-07-07', 22, '+995593000017', 5, 5, 3, 3),
(18, 'Sandro', 'Chubinidze', '2004-02-19', 21, '+995593000018', 6, 6, 3, 3),
(19, 'Salome', 'Kikvadze', '2002-04-15', 23, '+995593000019', 7, 7, 4, 4),
(20, 'Natia', 'Shengelia', '2003-06-03', 22, '+995593000020', 8, 8, 4, 4),
(21, 'Mariami', 'Aptsiauri', '2004-11-28', 21, '+995593000021', 9, 9, 5, 5),
(22, 'Tornike', 'Kalandadze', '2002-02-11', 23, '+995593000022', 10, 10, 5, 5),
(23, 'Diana', 'Abashidze', '2001-07-20', 24, '+995593000023', 1, 1, 1, 1),
(24, 'Irakli', 'Gelashvili', '2003-08-08', 22, '+995593000024', 2, 2, 1, 1),
(25, 'Elene', 'Khatiashvili', '2002-09-18', 23, '+995593000025', 3, 3, 2, 2),
(26, 'Giorgi', 'Maisuradze', '2003-04-22', 22, '+995593000026', 4, 4, 2, 2),
(27, 'Lika', 'Megrelishvili', '2004-01-16', 21, '+995593000027', 5, 5, 3, 3),
(28, 'Tina', 'Modebadze', '2001-03-02', 24, '+995593000028', 6, 6, 3, 3),
(29, 'Nika', 'Lomidze', '2003-09-30', 22, '+995593000029', 7, 7, 4, 4),
(30, 'Ia', 'Abesadze', '2004-12-19', 21, '+995593000030', 8, 8, 4, 4),
(31, 'Saba', 'Kaladze', '2002-06-09', 23, '+995593000031', 9, 9, 5, 5),
(32, 'Mariam', 'Jishkariani', '2001-08-08', 24, '+995593000032', 10, 10, 5, 5),
(33, 'Dato', 'Charkviani', '2004-04-02', 21, '+995593000033', 1, 1, 1, 1),
(34, 'Tako', 'Amashukeli', '2003-07-25', 22, '+995593000034', 2, 2, 1, 1),
(35, 'Ana', 'Koberidze', '2002-11-11', 23, '+995593000035', 3, 3, 2, 2),
(36, 'Natia', 'Chkheidze', '2001-09-15', 24, '+995593000036', 4, 4, 2, 2),
(37, 'Levan', 'Berulava', '2003-12-29', 22, '+995593000037', 5, 5, 3, 3),
(38, 'Nino', 'Chighladze', '2004-10-17', 21, '+995593000038', 6, 6, 3, 3),
(39, 'Gvantsa', 'Dvalishvili', '2003-03-04', 22, '+995593000039', 7, 7, 4, 4),
(40, 'Sopo', 'Mumladze', '2004-05-06', 21, '+995593000040', 8, 8, 4, 4),
(41, 'Irakli', 'Melikidze', '2002-09-02', 23, '+995593000041', 9, 9, 5, 5),
(42, 'Mariam', 'Kikvadze', '2001-02-22', 24, '+995593000042', 10, 10, 5, 5),
(43, 'Zura', 'Bazerashvili', '2003-06-11', 22, '+995593000043', 1, 1, 1, 1),
(44, 'Sandro', 'Papashvili', '2004-01-01', 21, '+995593000044', 2, 2, 1, 1),
(45, 'Nini', 'Kutateladze', '2003-05-20', 22, '+995593000045', 3, 3, 2, 2),
(46, 'Tako', 'Sulashvili', '2002-04-09', 23, '+995593000046', 4, 4, 2, 2),
(47, 'Nika', 'Gabunia', '2001-06-14', 24, '+995593000047', 5, 5, 3, 3),
(48, 'Saba', 'Mchedlidze', '2004-03-30', 21, '+995593000048', 6, 6, 3, 3),
(49, 'Elene', 'Danelia', '2003-10-05', 22, '+995593000049', 7, 7, 4, 4),
(50, 'Tamar', 'Zurabishvili', '2002-12-09', 23, '+995593000050', 8, 8, 4, 4);




INSERT INTO Payments (Payment_ID, Student_ID, Amount, PaymentDate, PaymentType) VALUES
(1, 1, 1500.00, '2025-02-01', 'Card'),
(2, 2, 1500.00, '2025-02-02', 'Cash'),
(3, 3, 1550.00, '2025-02-03', 'Bank Transfer'),
(4, 4, 1500.00, '2025-02-04', 'Card'),
(5, 5, 1500.00, '2025-02-05', 'Cash'),
(6, 6, 1550.00, '2025-02-06', 'Bank Transfer'),
(7, 7, 1500.00, '2025-02-07', 'Card'),
(8, 8, 1500.00, '2025-02-08', 'Cash'),
(9, 9, 1550.00, '2025-02-09', 'Bank Transfer'),
(10, 10, 1500.00, '2025-02-10', 'Card'),
(11, 11, 1500.00, '2025-02-11', 'Cash'),
(12, 12, 1550.00, '2025-02-12', 'Bank Transfer'),
(13, 13, 1500.00, '2025-02-13', 'Card'),
(14, 14, 1500.00, '2025-02-14', 'Cash'),
(15, 15, 1550.00, '2025-02-15', 'Bank Transfer'),
(16, 16, 1500.00, '2025-02-16', 'Card'),
(17, 17, 1500.00, '2025-02-17', 'Cash'),
(18, 18, 1550.00, '2025-02-18', 'Bank Transfer'),
(19, 19, 1500.00, '2025-02-19', 'Card'),
(20, 20, 1500.00, '2025-02-20', 'Cash'),
(21, 21, 1550.00, '2025-02-21', 'Bank Transfer'),
(22, 22, 1500.00, '2025-02-22', 'Card'),
(23, 23, 1500.00, '2025-02-23', 'Cash'),
(24, 24, 1550.00, '2025-02-24', 'Bank Transfer'),
(25, 25, 1500.00, '2025-02-25', 'Card'),
(26, 26, 1500.00, '2025-02-26', 'Cash'),
(27, 27, 1550.00, '2025-02-27', 'Bank Transfer'),
(28, 28, 1500.00, '2025-02-28', 'Card'),
(29, 29, 1500.00, '2025-03-01', 'Cash'),
(30, 30, 1550.00, '2025-03-02', 'Bank Transfer'),
(31, 31, 1500.00, '2025-03-03', 'Card'),
(32, 32, 1500.00, '2025-03-04', 'Cash'),
(33, 33, 1550.00, '2025-03-05', 'Bank Transfer'),
(34, 34, 1500.00, '2025-03-06', 'Card'),
(35, 35, 1500.00, '2025-03-07', 'Cash'),
(36, 36, 1550.00, '2025-03-08', 'Bank Transfer'),
(37, 37, 1500.00, '2025-03-09', 'Card'),
(38, 38, 1500.00, '2025-03-10', 'Cash'),
(39, 39, 1550.00, '2025-03-11', 'Bank Transfer'),
(40, 40, 1500.00, '2025-03-12', 'Card'),
(41, 41, 1500.00, '2025-03-13', 'Cash'),
(42, 42, 1550.00, '2025-03-14', 'Bank Transfer'),
(43, 43, 1500.00, '2025-03-15', 'Card'),
(44, 44, 1500.00, '2025-03-16', 'Cash'),
(45, 45, 1550.00, '2025-03-17', 'Bank Transfer'),
(46, 46, 1500.00, '2025-03-18', 'Card'),
(47, 47, 1500.00, '2025-03-19', 'Cash'),
(48, 48, 1550.00, '2025-03-20', 'Bank Transfer'),
(49, 49, 1500.00, '2025-03-21', 'Card'),
(50, 50, 1500.00, '2025-03-22', 'Cash');



INSERT INTO Attendances (Attendance_ID, Student_ID, ClassDate, Status, Teacher_ID) VALUES
(1, 1, '2025-03-01', 'Present', 1),
(2, 2, '2025-03-01', 'Late', 1),
(3, 3, '2025-03-01', 'Present', 2),
(4, 4, '2025-03-01', 'Absent', 3),
(5, 5, '2025-03-01', 'Present', 3),
(6, 6, '2025-03-01', 'Present', 4),
(7, 7, '2025-03-01', 'Present', 5),
(8, 8, '2025-03-01', 'Late', 6),
(9, 9, '2025-03-01', 'Present', 7),
(10, 10, '2025-03-01', 'Absent', 8),
(11, 11, '2025-03-01', 'Present', 9),
(12, 12, '2025-03-01', 'Present', 10),
(13, 13, '2025-03-01', 'Present', 1),
(14, 14, '2025-03-01', 'Present', 2),
(15, 15, '2025-03-01', 'Absent', 3),
(16, 16, '2025-03-01', 'Present', 4),
(17, 17, '2025-03-01', 'Late', 5),
(18, 18, '2025-03-01', 'Present', 6),
(19, 19, '2025-03-01', 'Present', 7),
(20, 20, '2025-03-01', 'Absent', 8),
(21, 21, '2025-03-01', 'Present', 9),
(22, 22, '2025-03-01', 'Present', 10),
(23, 23, '2025-03-01', 'Present', 1),
(24, 24, '2025-03-01', 'Late', 2),
(25, 25, '2025-03-01', 'Present', 3),
(26, 26, '2025-03-01', 'Present', 4),
(27, 27, '2025-03-01', 'Absent', 5),
(28, 28, '2025-03-01', 'Present', 6),
(29, 29, '2025-03-01', 'Present', 7),
(30, 30, '2025-03-01', 'Late', 8),
(31, 31, '2025-03-01', 'Present', 9),
(32, 32, '2025-03-01', 'Present', 10),
(33, 33, '2025-03-01', 'Present', 1),
(34, 34, '2025-03-01', 'Absent', 2),
(35, 35, '2025-03-01', 'Present', 3),
(36, 36, '2025-03-01', 'Late', 4),
(37, 37, '2025-03-01', 'Present', 5),
(38, 38, '2025-03-01', 'Present', 6),
(39, 39, '2025-03-01', 'Absent', 7),
(40, 40, '2025-03-01', 'Present', 8),
(41, 41, '2025-03-01', 'Late', 9),
(42, 42, '2025-03-01', 'Present', 10),
(43, 43, '2025-03-01', 'Present', 1),
(44, 44, '2025-03-01', 'Present', 2),
(45, 45, '2025-03-01', 'Late', 3),
(46, 46, '2025-03-01', 'Present', 4),
(47, 47, '2025-03-01', 'Present', 5),
(48, 48, '2025-03-01', 'Present', 6),
(49, 49, '2025-03-01', 'Absent', 7),
(50, 50, '2025-03-01', 'Present', 8);






INSERT INTO Subjects (Subject_ID, SubjectName, Teacher_ID) VALUES
(1, 'Programming', 1),
(2, 'Databases', 2),
(3, 'Calculus', 3),
(4, 'Linear Algebra', 4),
(5, 'Mechanics', 5),
(6, 'Quantum Physics', 6),
(7, 'Microeconomics', 7),
(8, 'Macroeconomics', 8),
(9, 'Design Basics', 9),
(10, 'Urban Planning', 10);





INSERT INTO Grades (Grade_ID, Student_ID, Exam_ID, GradeValue, GradeDate) VALUES
(1, 1, 1, 87.5, '2025-06-11'),
(2, 2, 1, 91.0, '2025-06-11'),
(3, 3, 2, 78.0, '2025-06-12'),
(4, 4, 3, 85.5, '2025-06-14'),
(5, 5, 3, 92.0, '2025-06-14'),
(6, 6, 4, 70.0, '2025-06-16'),
(7, 7, 5, 88.0, '2025-06-18'),
(8, 8, 6, 93.0, '2025-06-20'),
(9, 9, 7, 82.5, '2025-06-22'),
(10, 10, 8, 90.0, '2025-06-24'),
(11, 11, 9, 95.0, '2025-06-26'),
(12, 12, 10, 80.5, '2025-06-28'),
(13, 13, 1, 85.0, '2025-06-11'),
(14, 14, 2, 89.0, '2025-06-12'),
(15, 15, 3, 91.5, '2025-06-14'),
(16, 16, 4, 77.0, '2025-06-16'),
(17, 17, 5, 88.5, '2025-06-18'),
(18, 18, 6, 84.0, '2025-06-20'),
(19, 19, 7, 90.5, '2025-06-22'),
(20, 20, 8, 87.0, '2025-06-24'),
(21, 21, 9, 85.5, '2025-06-26'),
(22, 22, 10, 92.0, '2025-06-28'),
(23, 23, 1, 80.0, '2025-06-11'),
(24, 24, 2, 88.0, '2025-06-12'),
(25, 25, 3, 86.0, '2025-06-14'),
(26, 26, 4, 90.0, '2025-06-16'),
(27, 27, 5, 89.0, '2025-06-18'),
(28, 28, 6, 83.5, '2025-06-20'),
(29, 29, 7, 91.0, '2025-06-22'),
(30, 30, 8, 87.5, '2025-06-24'),
(31, 31, 9, 93.0, '2025-06-26'),
(32, 32, 10, 85.0, '2025-06-28'),
(33, 33, 1, 84.0, '2025-06-11'),
(34, 34, 2, 88.5, '2025-06-12'),
(35, 35, 3, 79.0, '2025-06-14'),
(36, 36, 4, 92.0, '2025-06-16'),
(37, 37, 5, 90.0, '2025-06-18'),
(38, 38, 6, 94.5, '2025-06-20'),
(39, 39, 7, 89.5, '2025-06-22'),
(40, 40, 8, 88.0, '2025-06-24'),
(41, 41, 9, 91.0, '2025-06-26'),
(42, 42, 10, 90.5, '2025-06-28'),
(43, 43, 1, 86.0, '2025-06-11'),
(44, 44, 2, 83.0, '2025-06-12'),
(45, 45, 3, 85.0, '2025-06-14'),
(46, 46, 4, 91.5, '2025-06-16'),
(47, 47, 5, 90.0, '2025-06-18'),
(48, 48, 6, 94.0, '2025-06-20'),
(49, 49, 7, 92.5, '2025-06-22'),
(50, 50, 8, 93.5, '2025-06-24');




INSERT INTO Schedules (Schedule_ID, ClassRoom_ID, Teacher_ID, ScheduleDate, StartTime, EndTime) VALUES
(1, 1, 1, '2025-03-01', '09:00', '10:30'),
(2, 1, 2, '2025-03-02', '11:00', '12:30'),
(3, 2, 3, '2025-03-03', '10:00', '11:30'),
(4, 2, 4, '2025-03-04', '12:00', '13:30'),
(5, 3, 5, '2025-03-05', '09:00', '10:30'),
(6, 3, 6, '2025-03-06', '11:00', '12:30'),
(7, 4, 7, '2025-03-07', '09:00', '10:30'),
(8, 4, 8, '2025-03-08', '13:00', '14:30'),
(9, 5, 9, '2025-03-09', '10:00', '11:30'),
(10, 5, 10, '2025-03-10', '12:00', '13:30');




SELECT Student_ID, GradeValue, (SELECT AVG(GradeValue) FROM Grades) AS Average_Grade
FROM Grades;



SELECT
    Students.FirstName,
    Students.LastName,
    Students.Age,
    Faculties.FacultyName,
    Attendances.Status,
    Attendances.ClassDate
FROM Students
JOIN Faculties
ON Faculties.Faculty_ID = Students.Faculty_ID
JOIN Attendances
ON Students.Student_ID= Attendances.Student_ID;




SELECT 
    Students.FirstName,
    Students.LastName,
    Faculties.FacultyName,
    Payments.PaymentType,
    Payments.Amount,
    Payments.PaymentDate
FROM Students
JOIN Faculties
ON Faculties.Faculty_ID = Students.Faculty_ID
JOIN Payments
ON Payments.Student_ID = Students.Student_ID;



SELECT DISTINCT
    Students.FirstName,
    Students.LastName,
    Students.Age,
    Grades.GradeValue
FROM Students
JOIN Grades ON Students.Student_ID = Grades.Grade_ID
WHERE Grades.GradeValue > 85 
ORDER BY Students.Age ASC;




SELECT
    Students.FirstName,
    Students.LastName,
    Students.Age,
    Exams.Subject AS SubjectName,
    Grades.GradeValue
FROM Students
INNER JOIN Grades
ON Students.Student_ID = Grades.Student_ID
INNER JOIN Exams
ON Grades.Exam_ID = Exams.Exam_ID; 


SELECT * FROM Students;