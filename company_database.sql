CREATE TABLE companies (
    company_id INTEGER PRIMARY KEY AUTOINCREMENT,
    company_name TEXT NOT NULL,
    interview_rounds INTEGER,
    description TEXT
);

CREATE TABLE skills (
    skill_id INTEGER PRIMARY KEY AUTOINCREMENT,
    skill_name TEXT NOT NULL
);

CREATE TABLE company_skills (
    company_id INTEGER,
    skill_id INTEGER,
    PRIMARY KEY (company_id, skill_id)
);

CREATE TABLE job_roles (
    role_id INTEGER PRIMARY KEY AUTOINCREMENT,
    company_id INTEGER,
    role_name TEXT
);

INSERT INTO companies VALUES
(1,'Google',6,'Focuses on DSA and system design'),
(2,'Microsoft',5,'Coding and design thinking'),
(3,'Amazon',5,'Leadership principles and coding'),
(4,'Infosys',3,'Aptitude and basics'),
(5,'TCS',2,'Reasoning and communication');

INSERT INTO skills VALUES
(1,'Data Structures'),
(2,'Algorithms'),
(3,'Java'),
(4,'Python'),
(5,'System Design'),
(6,'Aptitude'),
(7,'Communication');

INSERT INTO company_skills VALUES
(1,1),(1,2),(1,3),(1,5),
(2,1),(2,3),(2,4),
(3,1),(3,2),(3,3),
(4,6),(4,7),
(5,6),(5,7);

INSERT INTO job_roles VALUES
(1,1,'Software Engineer'),
(2,1,'SDE Intern'),
(3,2,'Software Developer'),
(4,3,'SDE I'),
(5,4,'System Engineer'),
(6,5,'IT Analyst');