//Use a simple datatype in the definition
CREATE TYPE varray_type_name AS
VARRAY(SIZE) OF datatype;

//Multidimensional varray
Step 1: Create the type
CREATE TYPE object_type_name AS OBJECT (
attribute_name      DATATYPE(SIZE),
attribute_name      DATATYPE(SIZE),
attribute_name      DATATYPE(SIZE));
/

Step 2:Use the type definition to create the array
CREATE TYPE varray_type_name AS
VARRAY(size) OF object_type_name;
/