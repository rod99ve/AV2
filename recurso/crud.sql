-- Inclusao
INSERT INTO recurso
(id_inscricao, id_questao, justificativa, data_recurso, resultado)
VALUES (1, 3, 'Revisao do gabarito',
DATE('now'), 'Pendente');

-- Alteracao
UPDATE recurso
SET resultado = 'Indeferido',
    data_resultado = DATE('now')
WHERE id_recurso = 1;

-- Exclusao
DELETE FROM recurso
WHERE id_recurso = 1;

-- Selecao
SELECT * FROM recurso;
