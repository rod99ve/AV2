-- Inclusao
INSERT INTO aplicacao_prova
(id_sala, id_cargo, id_funcionario, data_aplicacao, horario)
VALUES (1, 1, 1, '2026-12-27', '08:00:00');

-- Alteracao
UPDATE aplicacao_prova
SET horario = '09:00:00'
WHERE id_aplicacao = 1;

-- Exclusao
DELETE FROM aplicacao_prova
WHERE id_aplicacao = 1;

-- Selecao
SELECT * FROM aplicacao_prova;
