-- Inclusao
INSERT INTO inscricao
(id_candidato, id_cargo, data_inscricao, status)
VALUES (1, 1, DATE('now'), 'Pendente');

-- Alteracao
UPDATE inscricao
SET status = 'Confirmada'
WHERE id_inscricao = 1;

-- Exclusao
DELETE FROM inscricao
WHERE id_inscricao = 1;

-- Selecao
SELECT * FROM inscricao;
