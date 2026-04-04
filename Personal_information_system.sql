USE Personal_Information_System;
create TABLE person_details (
	Person_id int primary key,
    Name varchar(50),
    Dob date NOT NULL,
    Gender ENUM('Male', 'Female', 'Other')
);