INSERT INTO foods (user_id, name, calories, portion_desc)
VALUES (NULL, 'Ají de gallina', 600, '1 plato')
ON CONFLICT ON CONSTRAINT foods_user_name_unique DO NOTHING;

INSERT INTO food_aliases (food_id, alias)
SELECT f.id, 'aji de gallina'
FROM foods f
WHERE f.name = 'Ají de gallina' AND f.user_id IS NULL
ON CONFLICT DO NOTHING;
