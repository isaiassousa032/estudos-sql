-- Passeios com 2 ou mais cachoeiras públicas
SELECT t.name AS tour_name, COUNT(*) AS num_waterfalls
FROM tour t LEFT JOIN waterfall w ON t.stop = w.id
WHERE w.open_to_public = 'y'
GROUP BY t.name
HAVING COUNT(*) >= 2
ORDER BY tour_name;

SELECT name, round(population * 0.9, 0)
FROM county;

SELECT current_date;

-- sem alias
SELECT id, name, round(population * 0.9, 0)
FROM county;

-- com alias
SELECT id county_id, name, round(population * 0.9, 0) estimated_pop
FROM county;
--ou
SELECT id AS county_id, name, round(population * 0.9, 0) AS estimated_pop
FROM county;

SELECT id AS "Waterfall #", name AS "Waterfall Name"
FROM waterfall;

SELECT owner.id, owner.name
FROM owner;

SELECT sqlbook.owner.id, sqlbook.owner.name
FROM sqlbook.owner;

SELECT o.id, o.name
FROM sqlbook.owner o;
-- ou
SELECT o.id, o.name
FROM owner o;

-- Alias de coluna
SELECT num AS new_col
FROM my_table;

-- Alias de tabela
SELECT *
FROM my_table mt;


-- ❌ Evitar: subconsulta correlacionada
SELECT o.id, o.name,
  (SELECT COUNT(*) FROM waterfall w
   WHERE o.id = w.owner_id) AS num_waterfalls
FROM owner o;

-- ✅ Preferir: JOIN
SELECT o.id, o.name,
  COUNT(w.id) AS num_waterfalls
FROM owner o
LEFT JOIN waterfalls w ON o.id = w.owner_id
GROUP BY o.id, o.name;


SELECT DISTINCT o.type, w.open_to_public
FROM owner o
JOIN waterfall w ON o.id = w.owner_id;

SELECT COUNT(DISTINCT type) AS unique
FROM owner;

SELECT COUNT(*) AS num_unique
FROM (SELECT DISTINCT o.type, w.open_to_public
      FROM owner o JOIN waterfall w
      ON o.id = w.owner_id) my_subquery

/* PostgreSQL suporta o uso da sintaxe COUNT(DISTINCT) para múltiplas
colunas. A consulta a seguir é equivalentes à consulta
anterior, sem precisar de uma subconsulta: */
SELECT COUNT(DISTINCT (o.type, w.open_to_public)) AS num_unique
FROM owner o JOIN waterfall w ON o.id = w.owner_id;


SELECT *
FROM waterfall w JOIN tour t
     ON w.id = t.stop;

SELECT w.name AS waterfall_name, t.name AS tour_name
FROM waterfall w JOIN tour t
     ON w.id = t.stop;


SELECT w.name AS waterfall_name, o.name AS owner_name
FROM (SELECT * FROM owner WHERE type = 'public') o
    JOIN waterfall w
    ON o.id = w.owner_id;


WITH o AS (SELECT * FROM owner WHERE type = 'public')
SELECT w.name AS waterfall_name,
       o.name AS owner_name
FROM o JOIN waterfall w
     ON o.id = w.owner_id;

SELECT AVG(num_stops) FROM
(SELECT name, MAX(stop) as num_stops)
FROM tour
GROUP BY name) tour_stops
AVG(num_stops)

SELECT w.name AS waterfall_name, o.name AS owner_name
FROM (SELECT * FROM owner WHERE type = 'public') o
JOIN waterfall w ON o.id = w.owner_id;


-- CTE (Common Table Expression)
WITH NomeDaCTE AS (
    -- Aqui vai a sua consulta (subquery)
    SELECT coluna1, coluna2
    FROM sua_tabela
    WHERE condicao = true
)
-- Agora você usa a CTE como se fosse uma tabela real
SELECT * FROM NomeDaCTE;


SELECT *
FROM my_table
WHERE year_id = 2021;

SELECT *
FROM my_table
LIMIT 10;

SELECT id, name
FROM waterfall
WHERE name NOT LIKE '%Falls%';

SELECT id, name
FROM waterfall
WHERE name NOT LIKE '%Falls%' AND owner_id IS NULL;

SELECT w.name
FROM waterfall w
WHERE w.open_to_public = 'y' AND w.county_id IN (
    SELECT c.id FROM county c
    WHERE c.name = 'Alger');


-- Subconsulta na clásula WHERE
SELECT w.name
FROM waterfall w
WHERE w.open_to_public = 'y'
AND w.county_id IN (
    SELECT  c.id FROM county c
    WHERE c.name =  'Alger'
    );
-- ou:
-- Cláusula JOIN
SELECT w.name
FROM waterfall w INNER JOIN county c
    ON w.county_id = c.id
WHERE w.open_to_public = 'y'
    AND c.name = 'Alger';

SELECT t.name AS tour_name, COUNT(*) AS num_waterfalls
FROM waterfall w INNER JOIN tour t ON w.id = t.stop
GROUP BY t.name;

SELECT COALESCE(o.name, 'Unknown') AS owner, w.name AS waterfall_name
FROM waterfall w LEFT JOIN owner o ON w.owner_id = o.id;

SELECT COALESCE(o.name, 'Unknown') AS owner, w.name AS waterfall_name
FROM waterfall w LEFT JOIN owner o ON w.owner_id = o.id
ORDER BY owner, waterfall_name;

SELECT COALESCE(o.name, 'Unknown') AS owner, w.name AS waterfall_name
ORDER BY owner DESC, waterfall_name ASC

SELECT COALESCE(o.name, 'Unknown') AS owner, w.name AS waterfall_name
FROM waterfall w LEFT JOIN owner o ON w.owner_id = o.id
ORDER BY o.id DESC, w.id;

SELECT COALESCE(o.name, 'Unknown') AS owner, w.name AS waterfall_name
ORDER BY 1 DESC, 2 ASC;