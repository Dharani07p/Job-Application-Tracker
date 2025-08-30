create database job_app_tracker;
use  job_app_tracker;



CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department VARCHAR(50),
    year INT,
    cgpa DECIMAL(3,2)
);


CREATE TABLE companies (
    company_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    industry VARCHAR(100),
    location VARCHAR(100),
    contact_email VARCHAR(100)
);

CREATE TABLE jobs (
    job_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100),
    description TEXT,
    package DECIMAL(10,2),
    deadline DATE,
    eligibility_criteria VARCHAR(255),
    company_id INT,
    FOREIGN KEY (company_id) REFERENCES companies(company_id)
);

CREATE TABLE applications (
    application_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    job_id INT NOT NULL,
    status ENUM('Applied', 'Shortlisted', 'Rejected', 'Selected') DEFAULT 'Applied',
    applied_date DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (job_id) REFERENCES jobs(job_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);


-- 5. INTERVIEWS Table
CREATE TABLE interviews (
    interview_id INT AUTO_INCREMENT PRIMARY KEY,
    application_id INT,
    interview_date DATE,
    mode ENUM('Online', 'Offline'),
    result ENUM('Pending', 'Pass', 'Fail') DEFAULT 'Pending',
    FOREIGN KEY (application_id) REFERENCES applications(application_id)
);

INSERT INTO students (name, email, department, year, cgpa)
VALUES 
('Dharani P', 'dharani@example.com', 'CSE', 2024, 8.2),
('Ravi Kumar', 'ravi@example.com', 'ECE', 2024, 7.8);


INSERT INTO companies (name, industry, location, contact_email)
VALUES 
('TCS', 'IT Services', 'Chennai', 'hr@tcs.com'),
('Infosys', 'Consulting', 'Bangalore', 'careers@infosys.com');

INSERT INTO jobs (title, description, package, deadline, eligibility_criteria, company_id)
VALUES 
('Java Developer', 'Work with Java and Spring Boot.', 6.5, '2025-08-01', 'CGPA > 7.0', 1),
('Frontend Developer', 'Work with React and HTML/CSS.', 5.8, '2025-07-25', 'CGPA > 7.5', 2);

INSERT INTO applications (student_id, job_id, status)
VALUES 
(1, 1, 'Applied'),
(2, 2, 'Shortlisted');

INSERT INTO interviews (application_id, interview_date, mode, result)
VALUES 
(1, '2025-07-20', 'Online', 'Pending'),
(2, '2025-07-22', 'Offline', 'Pass');

SELECT s.name AS student, c.name AS company, j.title AS job, a.status, i.interview_date
FROM applications a
JOIN students s ON a.student_id = s.student_id
JOIN jobs j ON a.job_id = j.job_id
JOIN companies c ON j.company_id = c.company_id
LEFT JOIN interviews i ON a.application_id = i.application_id;

SELECT s.name AS student_name, j.title AS job_title, c.name AS company_name, a.status
FROM applications a
JOIN students s ON a.student_id = s.student_id
JOIN jobs j ON a.job_id = j.job_id
JOIN companies c ON j.company_id = c.company_id;

SELECT s.name AS student_name, j.title AS job_title, i.interview_date, i.mode, i.result
FROM interviews i
JOIN applications a ON i.application_id = a.application_id
JOIN students s ON a.student_id = s.student_id
JOIN jobs j ON a.job_id = j.job_id;

SELECT j.title, COUNT(a.application_id) AS total_applications
FROM applications a
JOIN jobs j ON a.job_id = j.job_id
GROUP BY j.title;

SELECT s.name, j.title, i.interview_date, i.mode
FROM interviews i
JOIN applications a ON i.application_id = a.application_id
JOIN students s ON a.student_id = s.student_id
JOIN jobs j ON a.job_id = j.job_id
WHERE i.interview_date >= CURDATE()
ORDER BY i.interview_date;

