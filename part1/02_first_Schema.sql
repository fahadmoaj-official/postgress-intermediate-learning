
-- create a schmmea;
CREATE SCHEMA if NOT EXISTS southeast_schema;

CREATE extension if not exists pgcrypto;


SELECT schema_name
FROM information_schema.schemata
ORDER BY schema_name;

