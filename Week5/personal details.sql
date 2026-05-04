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
VALUES(11124, 'RICHA', 'STHAPIT', 112233, 'F', '19-JUN-2006');

SELECT * FROM personal_details;

//Specific column
SELECT gender FROM personal_details;

SELECT citizenship_number
FROM personal_details
WHERE first_name='RICHA' AND
last_name = 'STHAPIT';

