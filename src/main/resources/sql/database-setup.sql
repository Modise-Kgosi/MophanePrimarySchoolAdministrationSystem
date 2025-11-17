-- Mophane Primary School Database Setup
-- Clean database for submission with only admin user

DROP DATABASE IF EXISTS mophane_school_db;
CREATE DATABASE mophane_school_db;
USE mophane_school_db;

-- Users table for authentication
CREATE TABLE users (
                       user_id INT PRIMARY KEY AUTO_INCREMENT,
                       username VARCHAR(50) UNIQUE NOT NULL,
                       email VARCHAR(100) UNIQUE NOT NULL,
                       password_hash VARCHAR(255) NOT NULL,
                       role ENUM('ADMIN', 'TEACHER', 'PARENT') NOT NULL,
                       created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                       is_active BOOLEAN DEFAULT TRUE
);

-- Parents table
CREATE TABLE parents (
                         parent_id INT PRIMARY KEY AUTO_INCREMENT,
                         user_id INT,
                         first_name VARCHAR(50) NOT NULL,
                         last_name VARCHAR(50) NOT NULL,
                         phone VARCHAR(15),
                         address TEXT,
                         created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                         FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- Teachers table
CREATE TABLE teachers (
                          teacher_id INT PRIMARY KEY AUTO_INCREMENT,
                          user_id INT,
                          first_name VARCHAR(50) NOT NULL,
                          last_name VARCHAR(50) NOT NULL,
                          phone VARCHAR(15),
                          email VARCHAR(100),
                          qualification VARCHAR(100),
                          department VARCHAR(50),
                          salary DECIMAL(10,2),
                          hire_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                          is_active BOOLEAN DEFAULT TRUE,
                          FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- Classes table
CREATE TABLE classes (
                         class_id INT PRIMARY KEY AUTO_INCREMENT,
                         class_name VARCHAR(50) NOT NULL,
                         grade VARCHAR(10) NOT NULL,
                         teacher_id INT,
                         capacity INT DEFAULT 30,
                         current_enrollment INT DEFAULT 0,
                         description TEXT,
                         is_active BOOLEAN DEFAULT TRUE,
                         created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                         FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id) ON DELETE SET NULL
);

-- Subjects table
CREATE TABLE subjects (
                          subject_id INT PRIMARY KEY AUTO_INCREMENT,
                          subject_name VARCHAR(50) NOT NULL,
                          subject_code VARCHAR(10) UNIQUE NOT NULL,
                          description TEXT,
                          credits INT DEFAULT 1,
                          grade VARCHAR(10),
                          is_active BOOLEAN DEFAULT TRUE,
                          created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Students table
CREATE TABLE students (
                          student_id INT PRIMARY KEY AUTO_INCREMENT,
                          first_name VARCHAR(50) NOT NULL,
                          last_name VARCHAR(50) NOT NULL,
                          date_of_birth DATE,
                          gender ENUM('M', 'F') NOT NULL,
                          address TEXT,
                          emergency_contact VARCHAR(100),
                          emergency_phone VARCHAR(15),
                          class_id INT,
                          parent_id INT,
                          enrollment_date DATE DEFAULT (CURRENT_DATE),
                          is_active BOOLEAN DEFAULT TRUE,
                          created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                          FOREIGN KEY (class_id) REFERENCES classes(class_id) ON DELETE SET NULL,
                          FOREIGN KEY (parent_id) REFERENCES parents(parent_id) ON DELETE SET NULL
);

-- Grades table
CREATE TABLE grades (
                        grade_id INT PRIMARY KEY AUTO_INCREMENT,
                        student_id INT NOT NULL,
                        subject_id INT NOT NULL,
                        class_id INT NOT NULL,
                        marks DECIMAL(5,2) NOT NULL,
                        total_marks DECIMAL(5,2) NOT NULL,
                        exam_type VARCHAR(50) DEFAULT 'Test',
                        term VARCHAR(20),
                        date_recorded TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                        comments TEXT,
                        FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
                        FOREIGN KEY (subject_id) REFERENCES subjects(subject_id) ON DELETE CASCADE,
                        FOREIGN KEY (class_id) REFERENCES classes(class_id) ON DELETE CASCADE
);

-- Class-Subject mapping table
CREATE TABLE class_subjects (
                                class_id INT,
                                subject_id INT,
                                teacher_id INT,
                                PRIMARY KEY (class_id, subject_id),
                                FOREIGN KEY (class_id) REFERENCES classes(class_id) ON DELETE CASCADE,
                                FOREIGN KEY (subject_id) REFERENCES subjects(subject_id) ON DELETE CASCADE,
                                FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id) ON DELETE SET NULL
);

-- Insert admin user (username: admin, password: 1234567890)
INSERT INTO users (username, email, password_hash, role) VALUES
    ('admin', 'admin@mps.ac.bw', '$2a$10$.g3g3hI0xGc2LkFFt1Q3u./n2rAmLifQpPT4U7N04h6ZLNgiNkp62', 'ADMIN');

-- Create indexes for better performance
CREATE INDEX idx_students_class ON students(class_id);
CREATE INDEX idx_students_parent ON students(parent_id);
CREATE INDEX idx_grades_student ON grades(student_id);
CREATE INDEX idx_grades_subject ON grades(subject_id);
CREATE INDEX idx_grades_term ON grades(term);
CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_users_active ON users(is_active);
CREATE INDEX idx_students_active ON students(is_active);
CREATE INDEX idx_teachers_active ON teachers(is_active);
CREATE INDEX idx_classes_active ON classes(is_active);
CREATE INDEX idx_subjects_active ON subjects(is_active);

-- Verify database creation
SHOW TABLES;

-- Populate Mophane Primary School Database with Sample Data
-- Run this after database-setup.sql

-- Additional Users (Teachers and Parents)
INSERT INTO users (username, email, password_hash, role) VALUES
-- Teachers (password: 1234567890)
('john_doe', 'john.doe@mps.ac.bw', '$2a$10$.g3g3hI0xGc2LkFFt1Q3u./n2rAmLifQpPT4U7N04h6ZLNgiNkp62', 'TEACHER'),
('mary_smith', 'mary.smith@mps.ac.bw', '$2a$10$.g3g3hI0xGc2LkFFt1Q3u./n2rAmLifQpPT4U7N04h6ZLNgiNkp62', 'TEACHER'),
('peter_jones', 'peter.jones@mps.ac.bw', '$2a$10$.g3g3hI0xGc2LkFFt1Q3u./n2rAmLifQpPT4U7N04h6ZLNgiNkp62', 'TEACHER'),
('sarah_brown', 'sarah.brown@mps.ac.bw', '$2a$10$.g3g3hI0xGc2LkFFt1Q3u./n2rAmLifQpPT4U7N04h6ZLNgiNkp62', 'TEACHER'),
('james_wilson', 'james.wilson@mps.ac.bw', '$2a$10$.g3g3hI0xGc2LkFFt1Q3u./n2rAmLifQpPT4U7N04h6ZLNgiNkp62', 'TEACHER'),

-- Parents (password: 1234567890)
('alice_moeti', 'alice.moeti@gmail.com', '$2a$10$.g3g3hI0xGc2LkFFt1Q3u./n2rAmLifQpPT4U7N04h6ZLNgiNkp62', 'PARENT'),
('david_kgosi', 'david.kgosi@gmail.com', '$2a$10$.g3g3hI0xGc2LkFFt1Q3u./n2rAmLifQpPT4U7N04h6ZLNgiNkp62', 'PARENT'),
('grace_motse', 'grace.motse@gmail.com', '$2a$10$.g3g3hI0xGc2LkFFt1Q3u./n2rAmLifQpPT4U7N04h6ZLNgiNkp62', 'PARENT'),
('samuel_temo', 'samuel.temo@gmail.com', '$2a$10$.g3g3hI0xGc2LkFFt1Q3u./n2rAmLifQpPT4U7N04h6ZLNgiNkp62', 'PARENT'),
('rebecca_sekai', 'rebecca.sekai@gmail.com', '$2a$10$.g3g3hI0xGc2LkFFt1Q3u./n2rAmLifQpPT4U7N04h6ZLNgiNkp62', 'PARENT'),
('thomas_mogwe', 'thomas.mogwe@gmail.com', '$2a$10$.g3g3hI0xGc2LkFFt1Q3u./n2rAmLifQpPT4U7N04h6ZLNgiNkp62', 'PARENT');

-- Teachers Data
INSERT INTO teachers (user_id, first_name, last_name, phone, email, qualification, department, salary) VALUES
(2, 'John', 'Doe', '+267 71234567', 'john.doe@mps.ac.bw', 'Bachelor of Education - Mathematics', 'Mathematics', 8500.00),
(3, 'Mary', 'Smith', '+267 71234568', 'mary.smith@mps.ac.bw', 'Bachelor of Education - English', 'Languages', 8200.00),
(4, 'Peter', 'Jones', '+267 71234569', 'peter.jones@mps.ac.bw', 'Bachelor of Science - Biology', 'Sciences', 8800.00),
(5, 'Sarah', 'Brown', '+267 71234570', 'sarah.brown@mps.ac.bw', 'Bachelor of Education - Primary', 'Primary Education', 7900.00),
(6, 'James', 'Wilson', '+267 71234571', 'james.wilson@mps.ac.bw', 'Bachelor of Arts - History', 'Social Studies', 8100.00);

-- Parents Data
INSERT INTO parents (user_id, first_name, last_name, phone, address) VALUES
(7, 'Alice', 'Moeti', '+267 72345678', 'Plot 1234, Gaborone West, Gaborone'),
(8, 'David', 'Kgosi', '+267 72345679', 'Plot 5678, Mogoditshane, Kweneng'),
(9, 'Grace', 'Motse', '+267 72345680', 'Plot 9012, Block 6, Gaborone'),
(10, 'Samuel', 'Temo', '+267 72345681', 'Plot 3456, Tlokweng, South East'),
(11, 'Rebecca', 'Sekai', '+267 72345682', 'Plot 7890, Phase 2, Gaborone'),
(12, 'Thomas', 'Mogwe', '+267 72345683', 'Plot 2468, Extension 10, Gaborone');

-- Subjects Data
INSERT INTO subjects (subject_name, subject_code, description, credits, grade) VALUES
('Mathematics', 'MATH1', 'Basic arithmetic, algebra and geometry', 4, 'Grade 1-7'),
('English Language', 'ENG1', 'Reading, writing and communication skills', 4, 'Grade 1-7'),
('Setswana', 'SET1', 'Local language and cultural studies', 3, 'Grade 1-7'),
('Science', 'SCI1', 'Basic natural and physical sciences', 3, 'Grade 1-7'),
('Social Studies', 'SOC1', 'Geography, history and civic education', 3, 'Grade 1-7'),
('Physical Education', 'PE1', 'Sports and physical development', 2, 'Grade 1-7'),
('Art and Craft', 'ART1', 'Creative arts and handwork', 2, 'Grade 1-7'),
('Music', 'MUS1', 'Traditional and modern music education', 2, 'Grade 1-7');

-- Classes Data
INSERT INTO classes (class_name, grade, teacher_id, capacity, description) VALUES
('Grade 1A', 'Grade 1', 4, 25, 'Primary Grade 1 Section A'),
('Grade 2A', 'Grade 2', 5, 28, 'Primary Grade 2 Section A'),
('Grade 3A', 'Grade 3', 3, 30, 'Primary Grade 3 Section A'),
('Grade 4A', 'Grade 4', 2, 30, 'Primary Grade 4 Section A'),
('Grade 5A', 'Grade 5', 6, 32, 'Primary Grade 5 Section A'),
('Grade 6A', 'Grade 6', 4, 30, 'Primary Grade 6 Section A'),
('Grade 7A', 'Grade 7', 2, 28, 'Primary Grade 7 Section A');

-- Students Data
INSERT INTO students (first_name, last_name, date_of_birth, gender, address, emergency_contact, emergency_phone, class_id, parent_id) VALUES
-- Grade 1A Students
('Thabo', 'Moeti', '2017-03-15', 'M', 'Plot 1234, Gaborone West', 'Alice Moeti (Mother)', '+267 72345678', 1, 1),
('Keitumetse', 'Kgosi', '2017-07-22', 'F', 'Plot 5678, Mogoditshane', 'David Kgosi (Father)', '+267 72345679', 1, 2),
('Neo', 'Motse', '2017-05-10', 'M', 'Plot 9012, Block 6, Gaborone', 'Grace Motse (Mother)', '+267 72345680', 1, 3),

-- Grade 2A Students
('Bonolo', 'Temo', '2016-09-18', 'F', 'Plot 3456, Tlokweng', 'Samuel Temo (Father)', '+267 72345681', 2, 4),
('Tebogo', 'Sekai', '2016-12-05', 'M', 'Plot 7890, Phase 2, Gaborone', 'Rebecca Sekai (Mother)', '+267 72345682', 2, 5),
('Lesego', 'Mogwe', '2016-08-14', 'F', 'Plot 2468, Extension 10', 'Thomas Mogwe (Father)', '+267 72345683', 2, 6),

-- Grade 3A Students
('Amantle', 'Moeti', '2015-11-30', 'F', 'Plot 1234, Gaborone West', 'Alice Moeti (Mother)', '+267 72345678', 3, 1),
('Karabo', 'Kgosi', '2015-06-25', 'M', 'Plot 5678, Mogoditshane', 'David Kgosi (Father)', '+267 72345679', 3, 2),
('Botho', 'Motse', '2015-04-12', 'F', 'Plot 9012, Block 6, Gaborone', 'Grace Motse (Mother)', '+267 72345680', 3, 3),

-- Grade 4A Students
('Katlego', 'Temo', '2014-10-08', 'M', 'Plot 3456, Tlokweng', 'Samuel Temo (Father)', '+267 72345681', 4, 4),
('Mmabatho', 'Sekai', '2014-02-17', 'F', 'Plot 7890, Phase 2, Gaborone', 'Rebecca Sekai (Mother)', '+267 72345682', 4, 5),
('Gorata', 'Mogwe', '2014-07-03', 'M', 'Plot 2468, Extension 10', 'Thomas Mogwe (Father)', '+267 72345683', 4, 6),

-- Grade 5A Students
('Phenyo', 'Moeti', '2013-01-20', 'F', 'Plot 1234, Gaborone West', 'Alice Moeti (Mother)', '+267 72345678', 5, 1),
('Omphile', 'Kgosi', '2013-09-11', 'M', 'Plot 5678, Mogoditshane', 'David Kgosi (Father)', '+267 72345679', 5, 2),
('Naledi', 'Motse', '2013-03-28', 'F', 'Plot 9012, Block 6, Gaborone', 'Grace Motse (Mother)', '+267 72345680', 5, 3),

-- Grade 6A Students
('Tshepo', 'Temo', '2012-05-16', 'M', 'Plot 3456, Tlokweng', 'Samuel Temo (Father)', '+267 72345681', 6, 4),
('Boipelo', 'Sekai', '2012-11-09', 'F', 'Plot 7890, Phase 2, Gaborone', 'Rebecca Sekai (Mother)', '+267 72345682', 6, 5),
('Tumelo', 'Mogwe', '2012-08-27', 'M', 'Plot 2468, Extension 10', 'Thomas Mogwe (Father)', '+267 72345683', 6, 6),

-- Grade 7A Students
('Masego', 'Moeti', '2011-12-04', 'F', 'Plot 1234, Gaborone West', 'Alice Moeti (Mother)', '+267 72345678', 7, 1),
('Kagiso', 'Kgosi', '2011-04-21', 'M', 'Plot 5678, Mogoditshane', 'David Kgosi (Father)', '+267 72345679', 7, 2),
('Onthatile', 'Motse', '2011-10-13', 'F', 'Plot 9012, Block 6, Gaborone', 'Grace Motse (Mother)', '+267 72345680', 7, 3);

-- Update current enrollment for classes
UPDATE classes SET current_enrollment = 3 WHERE class_id = 1;
UPDATE classes SET current_enrollment = 3 WHERE class_id = 2;
UPDATE classes SET current_enrollment = 3 WHERE class_id = 3;
UPDATE classes SET current_enrollment = 3 WHERE class_id = 4;
UPDATE classes SET current_enrollment = 3 WHERE class_id = 5;
UPDATE classes SET current_enrollment = 3 WHERE class_id = 6;
UPDATE classes SET current_enrollment = 3 WHERE class_id = 7;

-- Class-Subject assignments
INSERT INTO class_subjects (class_id, subject_id, teacher_id) VALUES
-- Grade 1A
(1, 1, 4), (1, 2, 4), (1, 3, 4), (1, 4, 4), (1, 5, 4), (1, 6, 4), (1, 7, 4),
-- Grade 2A
(2, 1, 5), (2, 2, 5), (2, 3, 5), (2, 4, 5), (2, 5, 5), (2, 6, 5), (2, 7, 5),
-- Grade 3A
(3, 1, 3), (3, 2, 3), (3, 3, 3), (3, 4, 3), (3, 5, 3), (3, 6, 3), (3, 7, 3),
-- Grade 4A (John Doe - Math specialist)
(4, 1, 2), (4, 2, 3), (4, 3, 5), (4, 4, 4), (4, 5, 6), (4, 6, 4), (4, 7, 5),
-- Grade 5A (James Wilson - Social Studies specialist)
(5, 1, 2), (5, 2, 3), (5, 3, 5), (5, 4, 4), (5, 5, 6), (5, 6, 4), (5, 7, 5),
-- Grade 6A (Peter Jones - Science specialist)
(6, 1, 2), (6, 2, 3), (6, 3, 5), (6, 4, 4), (6, 5, 6), (6, 6, 4), (6, 7, 5),
-- Grade 7A (John Doe - Math focus)
(7, 1, 2), (7, 2, 3), (7, 3, 5), (7, 4, 4), (7, 5, 6), (7, 6, 4), (7, 7, 5);

-- Sample Grades - Term 1
INSERT INTO grades (student_id, subject_id, class_id, marks, total_marks, exam_type, term, comments) VALUES
-- Grade 1A - Thabo Moeti (Student ID: 1)
(1, 1, 1, 85.0, 100.0, 'Test', 'Term 1', 'Good understanding of basic numbers'),
(1, 2, 1, 78.0, 100.0, 'Test', 'Term 1', 'Reading skills developing well'),
(1, 3, 1, 82.0, 100.0, 'Test', 'Term 1', 'Excellent Setswana pronunciation'),
(1, 4, 1, 80.0, 100.0, 'Test', 'Term 1', 'Curious about nature'),

-- Grade 2A - Bonolo Temo (Student ID: 4)
(4, 1, 2, 88.0, 100.0, 'Test', 'Term 1', 'Strong mathematical thinking'),
(4, 2, 2, 85.0, 100.0, 'Test', 'Term 1', 'Creative writing skills'),
(4, 3, 2, 90.0, 100.0, 'Test', 'Term 1', 'Fluent in Setswana'),
(4, 4, 2, 87.0, 100.0, 'Test', 'Term 1', 'Enjoys science experiments'),

-- Grade 3A - Amantle Moeti (Student ID: 7)
(7, 1, 3, 92.0, 100.0, 'Test', 'Term 1', 'Exceptional problem-solving skills'),
(7, 2, 3, 89.0, 100.0, 'Test', 'Term 1', 'Advanced reading level'),
(7, 3, 3, 85.0, 100.0, 'Test', 'Term 1', 'Good cultural knowledge'),
(7, 4, 3, 91.0, 100.0, 'Test', 'Term 1', 'Shows scientific curiosity'),

-- Grade 4A - Katlego Temo (Student ID: 10)
(10, 1, 4, 94.0, 100.0, 'Test', 'Term 1', 'Outstanding mathematical ability'),
(10, 2, 4, 87.0, 100.0, 'Test', 'Term 1', 'Well-structured essays'),
(10, 3, 4, 83.0, 100.0, 'Test', 'Term 1', 'Needs practice with grammar'),
(10, 4, 4, 89.0, 100.0, 'Test', 'Term 1', 'Excellent practical work'),

-- Grade 5A - Phenyo Moeti (Student ID: 13)
(13, 1, 5, 90.0, 100.0, 'Test', 'Term 1', 'Consistent high performance'),
(13, 2, 5, 93.0, 100.0, 'Test', 'Term 1', 'Excellent vocabulary'),
(13, 3, 5, 88.0, 100.0, 'Test', 'Term 1', 'Good oral presentation'),
(13, 4, 5, 92.0, 100.0, 'Test', 'Term 1', 'Strong analytical skills'),

-- Grade 6A - Tshepo Temo (Student ID: 16)
(16, 1, 6, 89.0, 100.0, 'Test', 'Term 1', 'Good problem-solving approach'),
(16, 2, 6, 91.0, 100.0, 'Test', 'Term 1', 'Excellent comprehension'),
(16, 3, 6, 87.0, 100.0, 'Test', 'Term 1', 'Participates actively'),
(16, 4, 6, 93.0, 100.0, 'Test', 'Term 1', 'Shows scientific method understanding'),

-- Grade 7A - Masego Moeti (Student ID: 19)
(19, 1, 7, 96.0, 100.0, 'Test', 'Term 1', 'Exceptional mathematical talent'),
(19, 2, 7, 94.0, 100.0, 'Test', 'Term 1', 'Outstanding writing skills'),
(19, 3, 7, 90.0, 100.0, 'Test', 'Term 1', 'Cultural ambassador material'),
(19, 4, 7, 95.0, 100.0, 'Test', 'Term 1', 'Ready for advanced science');

-- Add more grades for Term 2
INSERT INTO grades (student_id, subject_id, class_id, marks, total_marks, exam_type, term, comments) VALUES
-- Term 2 Assessments
(1, 1, 1, 87.0, 100.0, 'Assignment', 'Term 2', 'Improvement in calculations'),
(4, 2, 2, 89.0, 100.0, 'Project', 'Term 2', 'Creative storytelling project'),
(7, 3, 3, 88.0, 100.0, 'Oral Test', 'Term 2', 'Confident speaking'),
(10, 1, 4, 96.0, 100.0, 'Exam', 'Term 2', 'Maintains excellent standards'),
(13, 4, 5, 94.0, 100.0, 'Practical', 'Term 2', 'Excellent lab work'),
(16, 2, 6, 93.0, 100.0, 'Essay', 'Term 2', 'Thoughtful analysis'),
(19, 1, 7, 98.0, 100.0, 'Final Exam', 'Term 2', 'Exceptional performance');

-- Verify data insertion
SELECT 'Users Count' as Table_Name, COUNT(*) as Record_Count FROM users
UNION ALL
SELECT 'Teachers Count', COUNT(*) FROM teachers
UNION ALL
SELECT 'Parents Count', COUNT(*) FROM parents
UNION ALL
SELECT 'Students Count', COUNT(*) FROM students
UNION ALL
SELECT 'Classes Count', COUNT(*) FROM classes
UNION ALL
SELECT 'Subjects Count', COUNT(*) FROM subjects
UNION ALL
SELECT 'Grades Count', COUNT(*) FROM grades
UNION ALL
SELECT 'Class-Subjects Count', COUNT(*) FROM class_subjects;

-- Show sample data
SELECT 'Sample Teachers' as Info;
SELECT teacher_id, first_name, last_name, qualification, department FROM teachers LIMIT 3;

SELECT 'Sample Students' as Info;
SELECT s.student_id, s.first_name, s.last_name, c.class_name, p.first_name as parent_name
FROM students s
JOIN classes c ON s.class_id = c.class_id
JOIN parents p ON s.parent_id = p.parent_id
LIMIT 5;

SELECT 'Sample Grades' as Info;
SELECT s.first_name, s.last_name, sub.subject_name, g.marks, g.total_marks, g.term
FROM grades g
JOIN students s ON g.student_id = s.student_id
JOIN subjects sub ON g.subject_id = sub.subject_id
ORDER BY s.student_id, g.term
LIMIT 10;


