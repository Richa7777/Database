//Insering into Nested Tables
INSERT INTO invoices(invoice_number, company_id, billing_date, invoice_item)
VALUES(10007, 30, '01-OCT-2021', invoice_item_table_type(
     invoice_item_type('GREEN', 'SQL', '15-JUL-2022', NULL, 1250), 
     invoice_item_type('ADAMS', 'PHP', '08-JUL-2022', NULL, 1250),
));