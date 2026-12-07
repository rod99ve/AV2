-- Inclusao
INSERT INTO resposta
(id_inscricao, id_questao, alternativa)
VALUES (1, 1, 'A');

-- Alteracao
UPDATE resposta
SET alternativa = 'B'
WHERE id_resposta = 1;

-- Exclusao
DELETE FROM resposta
WHERE id_resposta = 1;

-- Selecao
SELECT * FROM resposta;
