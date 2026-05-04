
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

SELECT email_address
FROM contact_details
WHERE phone_number = 1124807 AND
mobile_number = 9700000000;