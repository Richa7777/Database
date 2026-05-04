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
VALUES(20251073, 'UNIVERSITY OF CHANGED', 'NEW BANESHWOR', 1122, 'COMPUTER SCIENCE', 11223);

SELECT * FROM academic_details;

//Specific column
SELECT certificate_number FROM academic_details;

SELECT cerificate_number
FROM personal_details
WHERE first_name='RICHA' AND
last_name = 'STHAPIT';