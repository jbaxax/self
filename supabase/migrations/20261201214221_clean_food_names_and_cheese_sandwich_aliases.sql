UPDATE foods SET name = trim(name) WHERE name <> trim(name);

UPDATE foods SET name = 'Cheese sandwich' WHERE name = 'Cheesse sandwich';

INSERT INTO food_aliases (food_id, alias)
SELECT f.id, lower(trim(v.alias))
FROM (VALUES ('Cheese sandwich', 'sándwich de queso'),
             ('Cheese sandwich', 'sandwich de queso')) AS v(food_name, alias)
JOIN foods f ON trim(f.name) = v.food_name
ON CONFLICT DO NOTHING;
