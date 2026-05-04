//Steps to create object columns and tables

Step 1: Create Type

CREATE OR REPLACE TYPE address_type AS OBJECT (
street         VARCHAR2(25),
city           VARCHAR2(25),
country        VARCHAR2(50));
/
SHOW ERRORS


Step 2: Use as an Object Table Definition

CREATE TABLE addresses OF address_type;


Step 3: Use in Relational Table Definition

CREATE TABLE instructors(
instructor_id  NUMBER(6),
address REF address_type SCOPE IS addresses);

ALTER TABLE instructors
ADD (address REF address_type SCOPE IS addresses);