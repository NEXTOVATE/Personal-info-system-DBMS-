USE Personal_Information_System;
CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dob DATE,
    gender VARCHAR(10),
    phone VARCHAR(15),
    email VARCHAR(100),
    address TEXT
);
CREATE TABLE Education (
    edu_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    degree VARCHAR(100),
    university VARCHAR(100),
    passing_year YEAR,
    percentage DECIMAL(5,2),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
        ON DELETE CASCADE
);
CREATE TABLE Skills (
    skill_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    skill_name VARCHAR(100),
    skill_level VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
        ON DELETE CASCADE
);
CREATE TABLE Experience (
    exp_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    company_name VARCHAR(100),
    job_role VARCHAR(100),
    start_date DATE,
    end_date DATE,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
        ON DELETE CASCADE
);
CREATE TABLE Documents (
    doc_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    document_name VARCHAR(100),
    document_type VARCHAR(50),
    upload_date DATE,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
        ON DELETE CASCADE
);
INSERT INTO Users (first_name, last_name, dob, gender, phone, email, address)
VALUES ('Mohan', 'Kumar', '2004-01-01', 'Male', '9876543210', 'Mohan21@gmail.com', 'Gurgaon');

INSERT INTO Education (user_id, degree, university, passing_year, percentage)
VALUES (1, 'BCA', 'Gurugram University', 2026, 85.50);

INSERT INTO Skills (user_id, skill_name, skill_level)
VALUES (1, 'MySQL', 'Intermediate');

SELECT u.first_name, u.last_name, e.degree, s.skill_name
FROM Users u
LEFT JOIN Education e ON u.user_id = e.user_id
LEFT JOIN Skills s ON u.user_id = s.user_id
WHERE u.user_id = 1;

