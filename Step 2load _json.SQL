-- Loading JSON data into the staging.customers table

CREATE TABLE staging.customers AS
SELECT *
FROM read_json_auto('C:\Users\musta\Downloads\customers.json');

--Loading JSON data into the staging.agents table

CREATE TABLE staging.agents AS
SELECT *
FROM read_json_auto('C:\Users\musta\Downloads\agents.json');

--Loading JSON data into the staging.policies table

CREATE TABLE staging.policies AS
SELECT *
FROM read_json_auto('C:\Users\musta\Downloads\policies.json');

-- Loading JSON data into the staging.claims table

CREATE TABLE staging.claims AS
SELECT *
FROM read_json_auto('C:\Users\musta\Downloads\claims.json');


-- Loading JSON data into the staging.payments table
CREATE TABLE staging.payments AS
SELECT *
FROM read_json_auto('C:\Users\musta\Downloads\payments.json');

-- Viewing the loaded data
SELECT * FROM staging.payments LIMIT 10;
--

SELECT *
FROM read_json_auto('C:\Users\musta\Downloads\customers.json')
LIMIT 10;

-- Inspecting the schema of the loaded data
DESCRIBE staging.customers;
DESCRIBE staging.agents;
DESCRIBE staging.policies;
DESCRIBE staging.claims;
DESCRIBE staging.payments;