DROP DATABASE IF EXISTS student_records;
CREATE DATABASE student_records
CHARACTER SET = 'utf8mb4'
COLLATE = 'utf8mb4_unicode_ci';

USE student_records;

-- Junction table: enrollments (resolves many-to-many between students and courses)
CREATE TABLE enrollments (
enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
student_id INT NOT NULL,
course_id INT NOT NULL,
enroll_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
status ENUM('enrolled','dropped','completed','withdrawn') NOT NULL DEFAULT 'enrolled',
grade VARCHAR(5), -- e.g., 'A', 'B+', or NULL until completed
UNIQUE KEY uq_student_course (student_id, course_id),
FOREIGN KEY (student_id) REFERENCES students(student_id)
ON DELETE CASCADE
ON UPDATE CASCADE,
FOREIGN KEY (course_id) REFERENCES courses(course_id)
ON DELETE CASCADE
ON UPDATE CASCADE
) ENGINE=InnoDB;


-- Optional: table for addresses (1:N for students)
CREATE TABLE student_addresses (
address_id INT AUTO_INCREMENT PRIMARY KEY,
student_id INT NOT NULL,
address_line1 VARCHAR(255) NOT NULL,
address_line2 VARCHAR(255),
city VARCHAR(100),
state VARCHAR(100),
postal_code VARCHAR(20),
country VARCHAR(100) DEFAULT 'Country',
is_primary BOOLEAN NOT NULL DEFAULT TRUE,
FOREIGN KEY (student_id) REFERENCES students(student_id)
ON DELETE CASCADE
ON UPDATE CASCADE
) ENGINE=InnoDB;



CREATE TABLE terms (
term_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(50) NOT NULL UNIQUE, -- e.g., 'Fall 2025'
start_date DATE,
end_date DATE
) ENGINE=InnoDB;


-- Link courses to terms (many-to-one)
ALTER TABLE courses
ADD COLUMN term_id INT DEFAULT NULL,
ADD FOREIGN KEY (term_id) REFERENCES terms(term_id)
ON DELETE SET NULL
ON UPDATE CASCADE;


-- Useful indexes
CREATE INDEX idx_students_department ON students(department_id);
CREATE INDEX idx_courses_department ON courses(department_id);
CREATE INDEX idx_courses_instructor ON courses(instructor_id);
CREATE INDEX idx_enrollments_student ON enrollments(student_id);
CREATE INDEX idx_enrollments_course ON enrollments(course_id);
