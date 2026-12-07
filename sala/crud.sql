-- Inclusao
INSERT INTO sala (id_local, numero)
VALUES (5, 101);

-- Alteracao
UPDATE sala
SET numero = 103
WHERE id_sala = 1;

-- Exclusao
DELETE FROM sala
WHERE id_sala = 1;

-- Selecao
SELECT * FROM sala;
