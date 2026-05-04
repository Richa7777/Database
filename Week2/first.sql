CREATE TABLE personal_details(
  2  document_code             NUMBER(15),
  3  first_name                VARCHAR2(10),
  4  last_name                 VARCHAR2(10),
  5  citizenship_number        NUMBER(15),
  6  gender                    CHAR,
  7  date_of_birth             DATE  );



CREATE TABLE contact_details(
  2  contact_id                     NUMBER(10),
  3  email_address                  VARCHAR2(20),
  4  phone_number                   NUMBER(10),
  5  mobile_number                  NUMBER(15),
  6  emergency_contact_number       NUMBER(15),
  7  document_code                  NUMBER(15)  );




CREATE TABLE academic_details(
  2  registration_number       NUMBER(15),
  3  university_name           VARCHAR2(20),
  4  university_address        VARCHAR2(20),
  5  certificate_number        NUMBER(10),
  6  field_of_study            VARCHAR2(15),
  7  document_code             NUMBER(15) );


