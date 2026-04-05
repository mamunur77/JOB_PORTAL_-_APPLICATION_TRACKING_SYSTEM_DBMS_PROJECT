# Job Portal Database System

A fully normalized relational database design for a Job Portal and Application Tracking System.

## 📋 Project Overview

## 📌 Project Overview

In today's competitive job market, both job seekers and employers face significant challenges in efficiently managing the recruitment process. Traditional hiring methods — relying on manual applications, paper-based tracking, and disconnected communication channels — are time-consuming, error-prone, and lack scalability.

The **Job Portal & Application Tracking System** is a comprehensive database-driven platform that addresses these challenges by providing:

- A centralized repository for job postings by verified employers  
- A profile system for users (job seekers) to maintain their resume, skills, education, and work experience  
- A structured application workflow allowing users to apply to jobs and track their application status in real time  
- An interview management module that records scheduled interviews, modes (online/offline), and results  
- A skill-mapping mechanism using a junction table to associate users with skills and proficiency levels, enabling smarter candidate filtering  

## 🗂️ Entity-Relationship Diagram

![ER Diagram](JOB_PORTAL.png)

### Entities & Relationships

| Entity | Description |
|--------|-------------|
| **Users** | Job seekers with profiles, resumes, and skills |
| **Employers** | Companies posting job listings |
| **Jobs** | Job positions posted by employers |
| **Skills** | Technical and soft skills |
| **Applications** | User applications for jobs |
| **Interviews** | Interview schedules for applications |
| **UserSkills** | Junction table (M:N) linking users to skills |

### Cardinalities

```
Employer (1) ────Posts────► (N) Job
User (1) ────Submits────► (N) Application
Job (1) ────Receives────► (N) Application
Application (1) ────Has────► (N) Interview
User (M) ◄────Possesses────► (N) Skill
```

## 🔧 Database Schema

### Tables Structure

```sql
-- 1. Users
CREATE TABLE Users (
  User_ID INT PRIMARY KEY AUTO_INCREMENT,
  Name VARCHAR(100) NOT NULL,
  Email VARCHAR(100) UNIQUE NOT NULL,
  Phone VARCHAR(15),
  Resume TEXT,
  Experience VARCHAR(100),
  Education VARCHAR(100)
);

-- 2. Employers
CREATE TABLE Employers (
  Employer_ID INT PRIMARY KEY AUTO_INCREMENT,
  Company_Name VARCHAR(150) NOT NULL,
  Email VARCHAR(100) UNIQUE,
  Phone VARCHAR(15),
  Industry VARCHAR(100),
  Location VARCHAR(150)
);

-- 3. Jobs
CREATE TABLE Jobs (
  Job_ID INT PRIMARY KEY AUTO_INCREMENT,
  Title VARCHAR(150) NOT NULL,
  Description TEXT,
  Location VARCHAR(100),
  Salary DECIMAL(10,2),
  Job_Type VARCHAR(50),
  Posted_Date DATE DEFAULT (CURRENT_DATE),
  Employer_ID INT NOT NULL,
  FOREIGN KEY (Employer_ID) REFERENCES Employers(Employer_ID) ON DELETE CASCADE
);

-- 4. Skills
CREATE TABLE Skills (
  Skill_ID INT PRIMARY KEY AUTO_INCREMENT,
  Skill_Name VARCHAR(100) UNIQUE NOT NULL
);

-- 5. Applications
CREATE TABLE Applications (
  Application_ID INT PRIMARY KEY AUTO_INCREMENT,
  User_ID INT NOT NULL,
  Job_ID INT NOT NULL,
  Applied_Date DATE DEFAULT (CURRENT_DATE),
  Status VARCHAR(50) DEFAULT 'Applied',
  UNIQUE (User_ID, Job_ID),
  FOREIGN KEY (User_ID) REFERENCES Users(User_ID) ON DELETE CASCADE,
  FOREIGN KEY (Job_ID) REFERENCES Jobs(Job_ID) ON DELETE CASCADE
);

-- 6. Interviews
CREATE TABLE Interviews (
  Interview_ID INT PRIMARY KEY AUTO_INCREMENT,
  Application_ID INT NOT NULL,
  Interview_Date DATETIME NOT NULL,
  Mode VARCHAR(50),
  Result VARCHAR(50),
  FOREIGN KEY (Application_ID) REFERENCES Applications(Application_ID) ON DELETE CASCADE
);

-- 7. UserSkills (Junction Table)
CREATE TABLE UserSkills (
  User_ID INT,
  Skill_ID INT,
  Proficiency_Level VARCHAR(50),
  PRIMARY KEY (User_ID, Skill_ID),
  FOREIGN KEY (User_ID) REFERENCES Users(User_ID) ON DELETE CASCADE,
  FOREIGN KEY (Skill_ID) REFERENCES Skills(Skill_ID) ON DELETE CASCADE
);
```

## 📐 Normalization

The database is normalized to **Third Normal Form (3NF)**.

### Functional Dependencies

| Table | Functional Dependency |
|-------|----------------------|
| Users | User_ID → Name, Email, Phone, Resume, Experience, Education |
| Employers | Employer_ID → Company_Name, Email, Phone, Industry, Location |
| Jobs | Job_ID → Title, Description, Location, Salary, Job_Type, Posted_Date, Employer_ID |
| Skills | Skill_ID → Skill_Name |
| Applications | Application_ID → User_ID, Job_ID, Applied_Date, Status |
| Interviews | Interview_ID → Application_ID, Interview_Date, Mode, Result |
| UserSkills | (User_ID, Skill_ID) → Proficiency_Level |

### Normalization Verification

| Normal Form | Requirement | Status |
|-------------|-------------|--------|
| **1NF** | Atomic values, no repeating groups | ✅ |
| **2NF** | No partial dependency on composite key | ✅ |
| **3NF** | No transitive dependency | ✅ |

## 🚀 How to Use

### 1. Create Database

```sql
CREATE DATABASE JobPortal;
USE JobPortal;
```

### 2. Run Schema

Execute the SQL commands from `job_portal_schema.sql` to create all tables.

### 3. Insert Sample Data

```sql
-- Insert sample data (included in repository)
SOURCE sample_data.sql;
```

## 📊 Sample Queries

```sql
-- Get all applications with user and job details
SELECT u.Name, j.Title, a.Status, a.Applied_Date
FROM Applications a
JOIN Users u ON a.User_ID = u.User_ID
JOIN Jobs j ON a.Job_ID = j.Job_ID;

-- Get users with their skills
SELECT u.Name, s.Skill_Name, us.Proficiency_Level
FROM UserSkills us
JOIN Users u ON us.User_ID = u.User_ID
JOIN Skills s ON us.Skill_ID = s.Skill_ID;

-- Get interview details with applicant info
SELECT u.Name, j.Title, i.Interview_Date, i.Mode, i.Result
FROM Interviews i
JOIN Applications a ON i.Application_ID = a.Application_ID
JOIN Users u ON a.User_ID = u.User_ID
JOIN Jobs j ON a.Job_ID = j.Job_ID;

-- Count applications per job
SELECT j.Title, COUNT(*) AS Total_Applications
FROM Applications a
JOIN Jobs j ON a.Job_ID = j.Job_ID
GROUP BY j.Title;

-- Find users with Expert level skills
SELECT u.Name, s.Skill_Name
FROM UserSkills us
JOIN Users u ON us.User_ID = u.User_ID
JOIN Skills s ON us.Skill_ID = s.Skill_ID
WHERE us.Proficiency_Level = 'Expert';
```

## 📁 Files Included

| File | Description |
|------|-------------|
| `f.drawio` | ER Diagram (draw.io format) |
| `f.drawio.svg` | ER Diagram (SVG image) |
| `job_portal_schema.sql` | Database schema with CREATE TABLE statements |
| `README.md` | Project documentation |

## 🛠️ Technologies Used

- **Database:** MySQL
- **ER Diagram Tool:** draw.io
- **Concepts:** ER Modeling, Normalization (3NF), Functional Dependencies

## 📝 Key Concepts Demonstrated

1. **Entity-Relationship Modeling** - Entities, attributes, relationships
2. **Primary & Foreign Keys** - Data integrity
3. **Normalization** - 1NF, 2NF, 3NF
4. **Functional Dependencies** - Determinants and dependents
5. **M:N Relationships** - Junction tables with relationship attributes
6. **Cardinality** - 1:1, 1:N, M:N relationships

## 👤 Author

**Mamunur Islam**<br>
**Aryan Singh**<br>
**Gummadi Chaithrika Yadav**<br>
**Pragati Kumari**

## 📄 License

This project is for educational purposes.
