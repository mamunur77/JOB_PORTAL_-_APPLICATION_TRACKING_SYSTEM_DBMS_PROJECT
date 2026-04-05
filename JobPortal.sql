CREATE DATABASE JobPortal;
USE JobPortal;

CREATE TABLE Users (
  User_ID INT PRIMARY KEY AUTO_INCREMENT,
  Name VARCHAR(100) NOT NULL,
  Email VARCHAR(100) UNIQUE NOT NULL,
  Phone VARCHAR(15),
  Resume TEXT,
  Experience VARCHAR(100),
  Education VARCHAR(100)
);

CREATE TABLE Employers (
  Employer_ID INT PRIMARY KEY AUTO_INCREMENT,
  Company_Name VARCHAR(150) NOT NULL,
  Email VARCHAR(100) UNIQUE,
  Phone VARCHAR(15),
  Industry VARCHAR(100),
  Location VARCHAR(150)
);


CREATE TABLE Jobs (
  Job_ID INT PRIMARY KEY AUTO_INCREMENT,
  Title VARCHAR(150) NOT NULL,
  Description TEXT,
  Location VARCHAR(100),
  Salary DECIMAL(10,2),
  Job_Type VARCHAR(50),
  Posted_Date DATE DEFAULT (CURRENT_DATE),
  Employer_ID INT NOT NULL,
  FOREIGN KEY (Employer_ID)
    REFERENCES Employers(Employer_ID)
    ON DELETE CASCADE
);

CREATE TABLE Skills (
  Skill_ID INT PRIMARY KEY AUTO_INCREMENT,
  Skill_Name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Applications (
  Application_ID INT PRIMARY KEY AUTO_INCREMENT,
  User_ID INT NOT NULL,
  Job_ID INT NOT NULL,
  Applied_Date DATE DEFAULT (CURRENT_DATE),
  Status VARCHAR(50) DEFAULT 'Applied',
  UNIQUE (User_ID, Job_ID),
  FOREIGN KEY (User_ID)
    REFERENCES Users(User_ID)
    ON DELETE CASCADE,
  FOREIGN KEY (Job_ID)
    REFERENCES Jobs(Job_ID)
    ON DELETE CASCADE
);

CREATE TABLE Interviews (
  Interview_ID INT PRIMARY KEY AUTO_INCREMENT,
  Application_ID INT NOT NULL,
  Interview_Date DATETIME NOT NULL,
  Mode VARCHAR(50),
  Result VARCHAR(50),
  FOREIGN KEY (Application_ID)
    REFERENCES Applications(Application_ID)
    ON DELETE CASCADE
);

CREATE TABLE UserSkills (
  User_ID INT,
  Skill_ID INT,
  Proficiency_Level VARCHAR(50),
  PRIMARY KEY (User_ID, Skill_ID),
  FOREIGN KEY (User_ID)
    REFERENCES Users(User_ID)
    ON DELETE CASCADE,
  FOREIGN KEY (Skill_ID)
    REFERENCES Skills(Skill_ID)
    ON DELETE CASCADE
);


INSERT INTO Users (Name, Email, Phone, Resume, Experience, Education) VALUES
('John Smith', 'john.smith@email.com', '555-0101', 'Experienced software developer...', '5 years', 'B.Tech Computer Science'),
('Sarah Johnson', 'sarah.j@email.com', '555-0102', 'Data analyst with expertise...', '3 years', 'M.Sc Data Science'),
('Michael Brown', 'michael.b@email.com', '555-0103', 'Frontend developer passionate...', '2 years', 'B.Sc Information Technology'),
('Emily Davis', 'emily.d@email.com', '555-0104', 'Project manager with PMP...', '7 years', 'MBA'),
('David Wilson', 'david.w@email.com', '555-0105', 'Full stack developer...', '4 years', 'B.Tech Computer Science'),
('Lisa Anderson', 'lisa.a@email.com', '555-0106', 'UI/UX designer creative...', '3 years', 'B.Des Graphic Design');


INSERT INTO Employers (Company_Name, Email, Phone, Industry, Location) VALUES
('TechCorp Solutions', 'hr@techcorp.com', '555-1001', 'Information Technology', 'New York'),
('DataMind Analytics', 'careers@datamind.com', '555-1002', 'Data Analytics', 'San Francisco'),
('CloudBase Inc', 'jobs@cloudbase.com', '555-1003', 'Cloud Computing', 'Seattle'),
('FinanceHub', 'recruit@financehub.com', '555-1004', 'Finance', 'Chicago'),
('HealthTech Pro', 'hr@healthtech.com', '555-1005', 'Healthcare', 'Boston'),
('RetailMax', 'careers@retailmax.com', '555-1006', 'Retail', 'Los Angeles');


INSERT INTO Jobs (Title, Description, Location, Salary, Job_Type, Posted_Date, Employer_ID) VALUES
('Software Engineer', 'Develop and maintain web applications', 'New York', 85000.00, 'Full-time', '2026-03-15', 1),
('Data Analyst', 'Analyze business data and create reports', 'San Francisco', 75000.00, 'Full-time', '2026-03-18', 2),
('Frontend Developer', 'Build responsive user interfaces', 'Seattle', 80000.00, 'Full-time', '2026-03-20', 3),
('Project Manager', 'Lead software development projects', 'Chicago', 95000.00, 'Full-time', '2026-03-22', 4),
('DevOps Engineer', 'Manage CI/CD pipelines and infrastructure', 'Boston', 90000.00, 'Full-time', '2026-03-25', 5),
('UX Designer', 'Design user experiences for mobile apps', 'Los Angeles', 78000.00, 'Part-time', '2026-03-28', 6);


INSERT INTO Skills (Skill_Name) VALUES
('Python'),
('JavaScript'),
('SQL'),
('Project Management'),
('React'),
('AWS');


INSERT INTO Applications (User_ID, Job_ID, Applied_Date, Status) VALUES
(1, 1, '2026-03-20', 'Under Review'),
(2, 2, '2026-03-21', 'Shortlisted'),
(3, 3, '2026-03-22', 'Applied'),
(4, 4, '2026-03-23', 'Interview Scheduled'),
(5, 5, '2026-03-25', 'Under Review'),
(6, 6, '2026-03-29', 'Applied');


INSERT INTO Interviews (Application_ID, Interview_Date, Mode, Result) VALUES
(1, '2026-04-01 10:00:00', 'Video Call', 'Pending'),
(2, '2026-04-02 14:00:00', 'In-Person', 'Passed'),
(3, '2026-04-03 11:00:00', 'Phone', 'Pending'),
(4, '2026-04-04 09:00:00', 'Video Call', 'Passed'),
(5, '2026-04-05 15:00:00', 'In-Person', 'Pending'),
(6, '2026-04-06 13:00:00', 'Video Call', 'Pending');


INSERT INTO UserSkills (User_ID, Skill_ID, Proficiency_Level) VALUES
(1, 1, 'Expert'),
(1, 3, 'Intermediate'),
(2, 3, 'Expert'),
(3, 2, 'Expert'),
(3, 5, 'Advanced'),
(4, 4, 'Expert'),
(5, 1, 'Advanced'),
(5, 6, 'Intermediate'),
(6, 2, 'Intermediate');



