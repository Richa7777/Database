//Steps to create object columns and tables

Step 1: Create Type
CREATE OR REPLACE TYPE address_type AS OBJECT (
street         VARCHAR2(25),
city           VARCHAR2(25),
country        VARCHAR2(50));
/
SHOW ERRORS


CREATE TABLE sites(
site_id          NUMBER(6),
address          address_type
);


CREATE OR REPLACE TYPE company_type AS OBJECT (
company_name         VARCHAR2(25),
address              address_type
);

Step 2: Use as an Object Table Definition
CREATE TABLE addresses OF address_type;

