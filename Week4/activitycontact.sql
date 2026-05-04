CREATE OR REPLACE TYPE contact_type AS OBJECT (
  house_no  VARCHAR2(15),
  street    VARCHAR2(20),
  town      VARCHAR2(10),
  postcode  VARCHAR2(15)
);
/

// VARRAY creation
CREATE OR REPLACE TYPE contact_varray AS VARRAY(3) OF contact_type;
/

CREATE TABLE students (
  student_id NUMBER(10),
  surname    VARCHAR2(10),
  contacts   contact_varray
);


INSERT INTO students(student_id, surname, contacts)
VALUES ( 1073, 'STHAPIT',
  contact_varray(
    address_type('11', 'BUDDHA MARG', 'KALANKI', '11111'),   
    address_type('22', 'BANESHOWR', 'KATHMANDU', '11111'),     
    address_type('33', 'NEW BANESHOR', 'KATHMANDU', '44600')   
  )
);

