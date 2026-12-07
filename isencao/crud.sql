-- Inclusao
INSERT INTO isencao
(id_inscricao, data_solicitacao, justificativa, resultado)
VALUES (2, DATE('now'), 'Baixa renda', 'Pendente');

-- Alteracao
UPDATE isencao
SET resultado = 'Deferido',
    data_resultado = DATE('now')
WHERE id_isencao = 1;

-- Exclusao
DELETE FROM isencao
WHERE id_isencao = 1;

-- Selecao
SELECT * FROM isencao;
