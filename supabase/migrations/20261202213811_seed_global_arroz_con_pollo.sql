INSERT INTO foods (user_id, name, calories, portion_desc) VALUES (NULL, 'Arroz con pollo', 650, '1 plato') ON CONFLICT ON CONSTRAINT foods_user_name_unique DO NOTHING;
