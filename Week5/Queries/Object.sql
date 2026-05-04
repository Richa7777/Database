//Creating object type

CREATE OR REPLACE TYPE course_type AS OBJECT (
  course_id      NUMBER(15),
  course_name    VARCHAR2(50),
  credits        NUMBER(15)
);
/
SHOW ERRORS

//Creating Object Table
CREATE TABLE course_table OF course_type;

//Object type as colum definitions
CREATE TABLE university_student(
  id       NUMBER(15),
  name     VARCHAR2(20),
  course   course_type
);

//Use in relational table definition
CREATE TABLE student(
   student_id   NUMBER,
   student_name         VARCHAR2(20),
   course REF course_type SCOPE IS course_table
);

