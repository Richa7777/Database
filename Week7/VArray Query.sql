Querying with a VArray:

SELECT column_name FROM tablename;
Example:
SELECT classroom FROM sites;

Querying a VArray Useful Outputs:

SELECT relational_alias.column_name, pseudo_table_alias.attribute,
pseudo_table_alias.attribute
FROM relational_table relational_alias,
TABLE(relational_alias.attribute) pseudo_table_alias
WHERE condition;

Example:
SELECT s.site_id, c.room_number, c.capacity
FROM sites s, TABLE(s.classroom) c
WHERE site_id =1;

Querying a Table with a Nest:

SELECT column_name FROM tablename;
Example:
SELECT invoice_id FROM invoices;

INVOICE_ITEM(STUDENT_LNAME, COURSE_TITLE, START_DATE, END_DATE, AMOUNT)
--------------------------------------------------------------------------------
INVOICE_ITEM_TABLE_TYPE
(INVOICE_ITEM_TYPE('GREEN', 'ORACLE', '15-JUL-97', NULL,1250),
INVOICE_ITEM_TYPE('ADAMS', 'UNIX', '08-JUL-97', NULL, 1250))

Querying a Nested Table Useful Output:

--Same structure used as with VArray
Example:
SELECT i.invoice_number, ii.student_surname
FROM invoices i, TABLE(i.invoice_item) ii
WHERE ii.course_title = 'C++' ;

Querying Nested Table Only:

SELECT VALUE(alias)
FROM THE(
SELECT column_name
FROM relational_table
WHERE column_name = value) alias;

Example:
SELECT VALUE(i)
FROM THE(
SELECT invoice_item
FROM invoices
WHERE invoice_number = 10007) i;