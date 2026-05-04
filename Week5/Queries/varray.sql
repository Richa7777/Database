//Simple varray
CREATE TYPE marks_type AS VARRAY(10) OF NUMBER;

//Use in table
CREATE TABLE student(
   id     NUMBER(15),
   name   VARCHAR2(20),
   marks  marks_type
);
/