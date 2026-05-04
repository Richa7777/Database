--Querying Object Table
SELECT street, city FROM addresses;

--Extracting a REFerence from Object Tables
SELECT REF(a) , street, city, country
FROM addresses a
WHERE street = '67 KENSINGTON AVENUE ';

--Querying Object Columns
SELECT address FROM sites;

--Querying Using Dot Notation
SELECT s.address.street, s.address.city FROM sites s;

--Querying Tables with REF Columns
SELECT instructor_id, address FROM instructors;

--Querying using DEREF
SELECT instructor_id, DEREF(address)
FROM instructors;

--Query Using Dot Notation
SELECT i.address.street, i.address.city FROM instructors i;

--Querying Tables with Refs
SELECT i.address.street
FROM instructors i;