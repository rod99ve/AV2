-- Inclusao
INSERT INTO cargo
(id_concurso, nome, quantidade_vagas, valor_inscricao)
VALUES (1, 'Assistente Administrativo', 10, 80.00);

-- Alteracao
UPDATE cargo
SET quantidade_vagas = 12
WHERE id_cargo = 1;

-- Exclusao
DELETE FROM cargo
WHERE id_cargo = 1;

-- Selecao
SELECT * FROM cargo;
