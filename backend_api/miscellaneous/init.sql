create database if not exists attendance_service_db;
use attendance_service_db;

INSERT INTO Teachers
(id, firstName, lastName, facultyId, email, department, passwordHash, createdAt, updatedAt)
VALUES
(UUID(), 'Aarav', 'Sharma', 'FAC-001', 'aarav.sharma@college.edu', 'Computer Engineering', '$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm', NOW(), NOW()),
(UUID(), 'Priya', 'Patil', 'FAC-002', 'priya.patil@college.edu', 'Computer Engineering', '$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm', NOW(), NOW()),
(UUID(), 'Rahul', 'Kulkarni', 'FAC-003', 'rahul.kulkarni@college.edu', 'Information Technology', '$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm', NOW(), NOW()),
(UUID(), 'Sneha', 'Deshmukh', 'FAC-004', 'sneha.deshmukh@college.edu', 'Information Technology', '$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm', NOW(), NOW()),
(UUID(), 'Aditya', 'Joshi', 'FAC-005', 'aditya.joshi@college.edu', 'Computer Engineering', '$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm', NOW(), NOW()),
(UUID(), 'Neha', 'Iyer', 'FAC-006', 'neha.iyer@college.edu', 'Computer Engineering', '$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm', NOW(), NOW()),
(UUID(), 'Vikram', 'Mehta', 'FAC-007', 'vikram.mehta@college.edu', 'Electronics', '$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm', NOW(), NOW()),
(UUID(), 'Ananya', 'Rao', 'FAC-008', 'ananya.rao@college.edu', 'Computer Engineering', '$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm', NOW(), NOW()),
(UUID(), 'Karan', 'Shinde', 'FAC-009', 'karan.shinde@college.edu', 'Information Technology', '$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm', NOW(), NOW()),
(UUID(), 'Pooja', 'Nair', 'FAC-010', 'pooja.nair@college.edu', 'Computer Engineering', '$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm', NOW(), NOW()),
(UUID(), 'Rohit', 'Verma', 'FAC-011', 'rohit.verma@college.edu', 'Computer Engineering', '$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm', NOW(), NOW()),
(UUID(), 'Meera', 'Kadam', 'FAC-012', 'meera.kadam@college.edu', 'Information Technology', '$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm', NOW(), NOW());

INSERT INTO classes
(id, name, code, description, createdAt, updatedAt)
VALUES
(UUID(), 'FY BTech Computer Engineering A', 'FY-COMP-A', 'First Year Computer Engineering - Division A', NOW(), NOW()),
(UUID(), 'FY BTech Computer Engineering B', 'FY-COMP-B', 'First Year Computer Engineering - Division B', NOW(), NOW()),

(UUID(), 'SY BTech Computer Engineering A', 'SY-COMP-A', 'Second Year Computer Engineering - Division A', NOW(), NOW()),
(UUID(), 'SY BTech Computer Engineering B', 'SY-COMP-B', 'Second Year Computer Engineering - Division B', NOW(), NOW()),

(UUID(), 'TY BTech Computer Engineering A', 'TY-COMP-A', 'Third Year Computer Engineering - Division A', NOW(), NOW()),
(UUID(), 'TY BTech Computer Engineering B', 'TY-COMP-B', 'Third Year Computer Engineering - Division B', NOW(), NOW()),

(UUID(), 'Final Year BTech Computer Engineering A', 'FYB-COMP-A', 'Final Year Computer Engineering - Division A', NOW(), NOW()),
(UUID(), 'Final Year BTech Computer Engineering B', 'FYB-COMP-B', 'Final Year Computer Engineering - Division B', NOW(), NOW());


INSERT INTO Courses
(id, name, code, teacherId, createdAt, updatedAt)
VALUES
-- First Year
(UUID(), 'Programming Fundamentals', 'CS101',
 (SELECT id FROM Teachers WHERE facultyId = 'FAC-001'),
 NOW(), NOW()),

(UUID(), 'Computer Organization', 'CS102',
 (SELECT id FROM Teachers WHERE facultyId = 'FAC-002'),
 NOW(), NOW()),

(UUID(), 'Discrete Mathematics', 'MA101',
 (SELECT id FROM Teachers WHERE facultyId = 'FAC-003'),
 NOW(), NOW()),

-- Second Year
(UUID(), 'Data Structures', 'CS201',
 (SELECT id FROM Teachers WHERE facultyId = 'FAC-004'),
 NOW(), NOW()),

(UUID(), 'Database Management Systems', 'CS202',
 (SELECT id FROM Teachers WHERE facultyId = 'FAC-005'),
 NOW(), NOW()),

(UUID(), 'Object Oriented Programming', 'CS203',
 (SELECT id FROM Teachers WHERE facultyId = 'FAC-006'),
 NOW(), NOW()),

-- Third Year
(UUID(), 'Operating Systems', 'CS301',
 (SELECT id FROM Teachers WHERE facultyId = 'FAC-007'),
 NOW(), NOW()),

(UUID(), 'Computer Networks', 'CS302',
 (SELECT id FROM Teachers WHERE facultyId = 'FAC-008'),
 NOW(), NOW()),

(UUID(), 'Software Engineering', 'CS303',
 (SELECT id FROM Teachers WHERE facultyId = 'FAC-009'),
 NOW(), NOW()),

-- Final Year
(UUID(), 'Distributed Systems', 'CS401',
 (SELECT id FROM Teachers WHERE facultyId = 'FAC-010'),
 NOW(), NOW()),

(UUID(), 'Cloud Computing', 'CS402',
 (SELECT id FROM Teachers WHERE facultyId = 'FAC-011'),
 NOW(), NOW()),

(UUID(), 'Machine Learning', 'CS403',
 (SELECT id FROM Teachers WHERE facultyId = 'FAC-012'),
 NOW(), NOW());

INSERT INTO StudentCourses
(id, studentId, courseId, createdAt, updatedAt)

SELECT
    UUID(),
    s.id,
    c.id,
    NOW(),
    NOW()
FROM Students s
JOIN Courses c
    ON (
        (s.year = 1 AND c.code IN ('CS101', 'CS102', 'MA101'))
        OR
        (s.year = 2 AND c.code IN ('CS201', 'CS202', 'CS203'))
        OR
        (s.year = 3 AND c.code IN ('CS301', 'CS302', 'CS303'))
        OR
        (s.year = 4 AND c.code IN ('CS401', 'CS402', 'CS403'))
    );

INSERT INTO CourseStats
(id, courseId, classId, totalClasses, createdAt, updatedAt)

SELECT
    UUID(),
    c.id,
    cl.id,
    12,
    NOW(),
    NOW()
FROM Courses c
JOIN Classes cl
    ON (
        -- First year courses → FY A + FY B
        (c.code IN ('CS101', 'CS102', 'MA101')
         AND cl.code IN ('FY-COMP-A', 'FY-COMP-B'))

        OR

        -- Second year courses → SY A + SY B
        (c.code IN ('CS201', 'CS202', 'CS203')
         AND cl.code IN ('SY-COMP-A', 'SY-COMP-B'))

        OR

        -- Third year courses → TY A + TY B
        (c.code IN ('CS301', 'CS302', 'CS303')
         AND cl.code IN ('TY-COMP-A', 'TY-COMP-B'))

        OR

        -- Final year courses → Final Year A + B
        (c.code IN ('CS401', 'CS402', 'CS403')
         AND cl.code IN ('FYB-COMP-A', 'FYB-COMP-B'))
    );


INSERT INTO Sessions
(id, courseId, teacherId, startTime, endTime, active, createdAt, updatedAt)

SELECT
    UUID(),
    cs.courseId,
    c.teacherId,

    -- Random date in the past 30 days
    DATE_SUB(
        NOW(),
        INTERVAL FLOOR(RAND() * 30) DAY
    ),

    -- One-hour session
    DATE_ADD(
        DATE_SUB(
            NOW(),
            INTERVAL FLOOR(RAND() * 30) DAY
        ),
        INTERVAL 1 HOUR
    ),

    FALSE,
    NOW(),
    NOW()

FROM CourseStats cs
JOIN Courses c
    ON c.id = cs.courseId

CROSS JOIN (
    SELECT 1 AS n
    UNION ALL SELECT 2
    UNION ALL SELECT 3
    UNION ALL SELECT 4
    UNION ALL SELECT 5
    UNION ALL SELECT 6
    UNION ALL SELECT 7
    UNION ALL SELECT 8
    UNION ALL SELECT 9
    UNION ALL SELECT 10
    UNION ALL SELECT 11
    UNION ALL SELECT 12
) numbers;

INSERT INTO Sessions
(
    id,
    courseId,
    teacherId,
    startTime,
    endTime,
    active,
    createdAt,
    updatedAt
)
SELECT
    UUID(),
    c.id,
    c.teacherId,

    session_start,
    session_start + INTERVAL duration_minutes MINUTE,

    FALSE,
    NOW(),
    NOW()

FROM Courses c

CROSS JOIN (
    SELECT 0 AS day_offset
    UNION ALL SELECT 1
    UNION ALL SELECT 2
    UNION ALL SELECT 3
    UNION ALL SELECT 4
    UNION ALL SELECT 5
    UNION ALL SELECT 6
    UNION ALL SELECT 7
    UNION ALL SELECT 8
    UNION ALL SELECT 9
    UNION ALL SELECT 10
    UNION ALL SELECT 11
) d

CROSS JOIN LATERAL (
    SELECT
        TIMESTAMP(
            DATE_ADD('2026-08-01', INTERVAL d.day_offset DAY),
            MAKETIME(
                9 + FLOOR(RAND() * 8),
                FLOOR(RAND() * 60),
                0
            )
        ) AS session_start,
        2 + FLOOR(RAND() * 4) AS duration_minutes
) x;

INSERT INTO SessionClasses
(
    id,
    sessionId,
    classId,
    createdAt,
    updatedAt
)
SELECT
    UUID(),
    s.id,
    cs.classId,
    NOW(),
    NOW()
FROM Sessions s
JOIN CourseStats cs
    ON cs.courseId = s.courseId
LEFT JOIN SessionClasses sc
    ON sc.sessionId = s.id
    AND sc.classId = cs.classId
WHERE sc.id IS NULL;

INSERT INTO Attendances
(
    id,
    sessionId,
    studentId,
    markedAt,
    createdAt,
    updatedAt
)
SELECT
    UUID(),
    s.id,
    st.id,

    s.startTime
        + INTERVAL FLOOR(
            RAND() *
            TIMESTAMPDIFF(SECOND, s.startTime, s.endTime)
          ) SECOND,

    NOW(),
    NOW()

FROM Students st

JOIN StudentCourses sc
    ON sc.studentId = st.id

JOIN Sessions s
    ON s.courseId = sc.courseId

JOIN SessionClasses sx
    ON sx.sessionId = s.id
    AND sx.classId = st.classId

LEFT JOIN Attendances existing
    ON existing.studentId = st.id
    AND existing.sessionId = s.id

WHERE existing.id IS NULL

AND RAND() <
    CASE
        /* ~2%: very poor attendance */
        WHEN MOD(CRC32(st.id), 100) < 2
            THEN 0.10 + RAND() * 0.10

        /* ~8%: poor attendance */
        WHEN MOD(CRC32(st.id), 100) < 10
            THEN 0.25 + RAND() * 0.25

        /* ~65%: normal attendance */
        WHEN MOD(CRC32(st.id), 100) < 75
            THEN 0.55 + RAND() * 0.30

        /* ~20%: good attendance */
        WHEN MOD(CRC32(st.id), 100) < 95
            THEN 0.85 + RAND() * 0.10

        /* ~5%: excellent attendance */
        ELSE
            0.95 + RAND() * 0.05
    END;