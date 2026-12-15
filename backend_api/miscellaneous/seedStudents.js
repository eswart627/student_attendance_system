// scripts/seedStudents.js

const bcrypt = require("bcrypt");
const { Student, Class } = require("../models");

const STUDENTS_PER_CLASS = 50; // change to 50 later

const classCodes = [
  "FY-COMP-A",
  "FY-COMP-B",
  "SY-COMP-A",
  "SY-COMP-B",
  "TY-COMP-A",
  "TY-COMP-B",
  "FYB-COMP-A",
  "FYB-COMP-B",
];

async function seedStudents() {
  try {
    // 1. Get classes that already exist in DB
    const classes = await Class.findAll({
      where: {
        code: classCodes,
      },
    });

    if (classes.length !== classCodes.length) {
      throw new Error(
        `Expected ${classCodes.length} classes, found ${classes.length}`
      );
    }

    // Keep classes in the desired order
    const classMap = {};

    for (const cls of classes) {
      classMap[cls.code] = cls;
    }

    // 2. Hash password once
    const passwordHash = await bcrypt.hash("abcd", 10);

    const students = [];

    // 3. Generate students
    for (const code of classCodes) {
      const cls = classMap[code];

      for (let i = 1; i <= STUDENTS_PER_CLASS; i++) {
        const studentNumber = students.length + 1;

        students.push({
          firstName: `Student`,
          lastName: `${studentNumber}`,
          email: `student${studentNumber}@student.edu`,
          MIS: `MIS${String(studentNumber).padStart(3, "0")}`,

          year: getYearFromClass(code),
          semester: getSemesterFromClass(code),

          department: "Computer Engineering",
          branch: "BTech",

          passwordHash,

          // Automatically obtained from Classes table
          classId: cls.id,
        });
      }
    }

    // 4. Insert students
    await Student.bulkCreate(students);

    console.log(`Created ${students.length} students.`);

    // Show distribution
    for (const code of classCodes) {
      const count = students.filter(
        (student) => student.classId === classMap[code].id
      ).length;

      console.log(`${code}: ${count} students`);
    }

    process.exit(0);
  } catch (error) {
    console.error("Student seed failed:", error);
    process.exit(1);
  }
}


function getYearFromClass(code) {
  if (code.startsWith("FY-")) return 1;
  if (code.startsWith("SY-")) return 2;
  if (code.startsWith("TY-")) return 3;
  if (code.startsWith("FYB-")) return 4;

  throw new Error(`Unknown class code: ${code}`);
}


function getSemesterFromClass(code) {
  if (code.startsWith("FY-")) return 1;
  if (code.startsWith("SY-")) return 3;
  if (code.startsWith("TY-")) return 5;
  if (code.startsWith("FYB-")) return 7;

  throw new Error(`Unknown class code: ${code}`);
}


seedStudents();