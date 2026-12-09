-- Lists all procedures in the current schema
SELECT object_name AS procedure_name
FROM user_procedures
WHERE object_type = 'PROCEDURE'
ORDER BY object_name;
