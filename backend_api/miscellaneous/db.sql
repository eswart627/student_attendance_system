INSERT INTO Teachers (id, firstName, lastName, facultyId, email, department, passwordHash, createdAt, updatedAt)
VALUES
(UUID(), 'Alice', 'Johnson', 'ID-A-017', 'alice@college.edu', 'Computer Science', '$2b$10$hash1', NOW(), NOW()),
(UUID(), 'Robert', 'Singh', 'ID-A-023', 'robert@college.edu', 'IT', '$2b$10$hash2', NOW(), NOW()),
(UUID(), 'Meera', 'Iyer', 'ID-A-041', 'meera@college.edu', 'Electronics', '$2b$10$hash3', NOW(), NOW());


INSERT INTO Students (id, firstName, lastName, MIS, email, year, semester, department, passwordHash,classId,branch,createdAt, updatedAt)
VALUES
(UUID(), 'Rohan', 'Patil', 'MIS001', 'rohan@student.edu', 2, 3, 'Computer Science', '$2b$10$NJtGIjlkMfM9mEjAPKAuW.IO/PbKwXMA82yVpnFwcKOMTwABYi2K','5facaf44-c20b-11f0-bf8f-489ebd75cb36','BTech', NOW(), NOW()),
(UUID(), 'Sara', 'Kadam', 'MIS002', 'sara@student.edu', 2, 3, 'Computer Science', '$2b$10$NJtGIjlkMfM9mEjAPKAuW.IO/PbKwXMA82yVpnFwcKOMTwABYi2K','5facb5fa-c20b-11f0-bf8f-489ebd75cb36','BTech', NOW(), NOW()),
(UUID(), 'Yash', 'Verma', 'MIS003', 'yash@student.edu', 1, 2, 'IT', '$2b$10$NJtGIjlkMfM9mEjAPKAuW.IO/PbKwXMA82yVpnFwcKOMTwABYi2K','5facb784-c20b-11f0-bf8f-489ebd75cb36', 'BTech',NOW(), NOW());

INSERT INTO Courses (id, name, code, teacherId, createdAt, updatedAt)
VALUES
(UUID(), 'Data Structures', 'CS201', 'TEACHER_UUID_1', NOW(), NOW()),
(UUID(), 'Operating Systems', 'CS301', 'TEACHER_UUID_1', NOW(), NOW()),
(UUID(), 'Database Management', 'IT205', 'TEACHER_UUID_2', NOW(), NOW());


INSERT INTO StudentCourses (id, studentId, courseId, createdAt, updatedAt)
VALUES
(UUID(), 'STUDENT_UUID_1', 'COURSE_UUID_1', NOW(), NOW()),
(UUID(), 'STUDENT_UUID_2', 'COURSE_UUID_1', NOW(), NOW()),
(UUID(), 'STUDENT_UUID_1', 'COURSE_UUID_2', NOW(), NOW()),
(UUID(), 'STUDENT_UUID_3', 'COURSE_UUID_3', NOW(), NOW());


INSERT INTO CourseStats (id, courseId, totalClasses, createdAt, updatedAt)
VALUES
(UUID(), 'COURSE_UUID_1', 12, NOW(), NOW()),
(UUID(), 'COURSE_UUID_2', 8, NOW(), NOW()),
(UUID(), 'COURSE_UUID_3', 5, NOW(), NOW());


SELECT id, firstName FROM Teachers;
SELECT id, firstName FROM Students;
SELECT id, name FROM Courses;

-- Generate 10 sessions for each course
INSERT INTO Sessions (id, courseId, teacherId, startTime, endTime, active, createdAt, updatedAt)
SELECT 
    UUID() AS id,
    c.id AS courseId,
    c.teacherId AS teacherId,
    DATE_SUB(NOW(), INTERVAL (FLOOR(RAND() * 60) + 1) DAY) AS startTime,
    DATE_SUB(NOW(), INTERVAL (FLOOR(RAND() * 60) + 1) DAY) + INTERVAL 1 HOUR AS endTime,
    FALSE AS active,
    NOW(),
    NOW()
FROM Courses c
CROSS JOIN (
    SELECT 1 AS n UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5
    UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
) AS x;


INSERT INTO Attendances (id, sessionId, studentId, markedAt, createdAt, updatedAt)
SELECT 
    UUID() AS id,
    s.id AS sessionId,
    st.id AS studentId,
    FROM_UNIXTIME(
        UNIX_TIMESTAMP(s.startTime) + FLOOR(RAND() * (UNIX_TIMESTAMP(s.endTime) - UNIX_TIMESTAMP(s.startTime)))
    ) AS markedAt,
    NOW(),
    NOW()
FROM Students st
JOIN Classes c ON c.id = st.classId
JOIN CourseStats cs ON cs.classId = c.id
JOIN Sessions s ON s.courseId = cs.courseId
LEFT JOIN Attendances a
    ON a.studentId = st.id AND a.sessionId = s.id
WHERE a.id IS NULL        -- prevents duplicates
  AND RAND() < 0.80;      -- 80% chance present



INSERT INTO classes (id, name, code, description, createdAt, updatedAt) VALUES
(UUID(), 'FY BTech Computer Engineering A', 'FY-COMP-A', 'First Year Computer Engineering - Division A', NOW(), NOW()),
(UUID(), 'FY BTech Computer Engineering B', 'FY-COMP-B', 'First Year Computer Engineering - Division B', NOW(), NOW()),
(UUID(), 'SY BTech Computer Engineering A', 'SY-COMP-A', 'Second Year Computer Engineering - Division A', NOW(), NOW()),
(UUID(), 'SY BTech Computer Engineering B', 'SY-COMP-B', 'Second Year Computer Engineering - Division B', NOW(), NOW()),
(UUID(), 'TY BTech Computer Engineering A', 'TY-COMP-A', 'Third Year Computer Engineering - Division A', NOW(), NOW()),
(UUID(), 'TY BTech Computer Engineering B', 'TY-COMP-B', 'Third Year Computer Engineering - Division B', NOW(), NOW()),
(UUID(), 'Final Year BTech Computer Engineering A', 'FYB-COMP-A', 'Final Year Computer Engineering - Division A', NOW(), NOW()),
(UUID(), 'Final Year BTech Computer Engineering B', 'FYB-COMP-B', 'Final Year Computer Engineering - Division B', NOW(), NOW());

INSERT INTO SessionClasses (id, sessionId, classId, createdAt, updatedAt)
SELECT
    UUID(),
    s.id AS sessionId,
    c.id AS classId,
    NOW(),
    NOW()
FROM sessions s
JOIN (
    SELECT id
    FROM classes
    ORDER BY RAND()
) c
WHERE RAND() < 0.4; -- 40% chance for each class per session (avg 2 classes)
