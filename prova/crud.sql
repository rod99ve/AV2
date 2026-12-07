-- Inclusao
INSERT INTO prova (id_cargo, nome, peso)
VALUES (1, 'Portugues', 1.00);

-- Alteracao
UPDATE prova
SET peso = 2.00
WHERE id_prova = 1;

-- Exclusao
DELETE FROM prova
WHERE id_prova = 1;

-- Selecao
SELECT * FROM prova;
