-- Inclusao
INSERT INTO questao
(id_prova, numero, gabarito, anulada)
VALUES (1, 1, 'A', FALSE);

-- Alteracao
UPDATE questao
SET gabarito = 'B'
WHERE id_questao = 1;

-- Exclusao
DELETE FROM questao
WHERE id_questao = 1;

-- Selecao
SELECT * FROM questao;
