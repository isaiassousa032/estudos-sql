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