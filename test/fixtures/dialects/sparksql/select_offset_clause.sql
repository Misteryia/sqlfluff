-- Skip the first two rows.
SELECT
    name,
    age
FROM person ORDER BY name OFFSET 2;

-- Skip the first two rows and return the next three rows.
SELECT
    name,
    age
FROM person ORDER BY name LIMIT 3 OFFSET 2;

-- A function expression as an input to OFFSET.
SELECT
    name,
    age
FROM person ORDER BY name OFFSET length('SPARK');

-- Other expressions as an input to OFFSET.
SELECT name FROM person ORDER BY name LIMIT 3 OFFSET 2 * 3;

SELECT name FROM person ORDER BY name LIMIT :page_size OFFSET :first_row;

SELECT name FROM person ORDER BY name LIMIT ALL OFFSET 2;

-- Straight after a table, where an alias could also go.
SELECT name FROM person OFFSET 2;

SELECT col1 FROM VALUES (1), (2) OFFSET 1;

-- After a clause which ANSI does not have.
SELECT name FROM person SORT BY name OFFSET 2;

-- After a set operator.
SELECT name FROM person
UNION ALL
SELECT name FROM customer
OFFSET 2;

SELECT name FROM person
UNION ALL
SELECT name FROM customer
ORDER BY name
OFFSET 2;

-- OFFSET is not reserved, so it can also be an alias or a column.
SELECT offset.name FROM person offset WHERE offset.age > 18;

SELECT name FROM person WHERE offset - 1 > 2
UNION ALL
SELECT name FROM customer WHERE offset - 1 > 2;
