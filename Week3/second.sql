CREATE TABLE personal_details(
  2  document_code             NUMBER(15),
  3  first_name                VARCHAR2(10),
  4  last_name                 VARCHAR2(10),
  5  citizenship_number        NUMBER(15),
  6  gender                    CHAR,
  7  date_of_birth             DATE  );

ALTER TABLE personal_details
  2  ADD CONSTRAINT pk_personal_details
  3  PRIMARY KEY(document_code);

INSERT INTO personal_details
VALUES(11124, 'SUSMITA', 'TAMANG', 1234567, 'F', '10-NOV-2006');

SELECT * FROM personal_details;

//Specific column
SELECT gender FROM personal_details;

SELECT * FROM personal_details
WHERE first_name='SUSMITA' AND
last_name = 'TAMANG';





CREATE TABLE contact_details(
  2  contact_id                     NUMBER(10),
  3  email_address                  VARCHAR2(20),
  4  phone_number                   NUMBER(10),
  5  mobile_number                  NUMBER(15),
  6  emergency_contact_number       NUMBER(15),
  7  document_code                  NUMBER(15)  );

ALTER TABLE contact_details
  2  ADD CONSTRAINT pk_contact_details
  3  PRIMARY KEY(contact_id);

ALTER TABLE contact_details
  2  ADD CONSTRAINT fk_con_personal_details
  3  FOREIGN KEY(document_code)
  4  REFERENCES personal_details(document_code);

INSERT INTO contact_details
VALUES(10012, 'SUSMITA@GMAIL.COM', 1124807, 970000000, 12345, 11124);

SELECT * FROM contact_details;

//Specific column
SELECT email_address FROM contact_details;

SELECT * FROM contact_details
WHERE phone_number = 1124807 AND
mobile_number = 9700000000;





CREATE TABLE academic_details(
  2  registration_number       NUMBER(15),
  3  university_name           VARCHAR2(20),
  4  university_address        VARCHAR2(20),
  5  certificate_number        NUMBER(10),
  6  field_of_study            VARCHAR2(15),
  7  document_code             NUMBER(15) );


ALTER TABLE academic_details
  2  ADD CONSTRAINT pk_academic_details
  3  PRIMARY KEY(registration_number);


ALTER TABLE academic_details
  2  ADD CONSTRAINT fk_ac_personal_details
  3  FOREIGN KEY(document_code)
  4  REFERENCES personal_details(document_code);

INSERT INTO academic_details
VALUES(20251125, 'UNIVERSITY OF NORTHAMPTON', 'NEW BANESHWOR', 1122, 'COMPUTER SCIENCE', 11124);

SELECT * FROM academic_details;

//Specific column
SELECT certificate_number FROM academic_details;

SELECT * FROM personal_details
WHERE first_name='SUSMITA' AND
last_name = 'TAMANG';