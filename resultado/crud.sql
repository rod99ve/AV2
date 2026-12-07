-- Inclusao
INSERT INTO resultado
(id_inscricao, id_publicacao, nota_final, classificacao, status)
VALUES (1, 2, 6.00, 1, 'Aprovado');

-- Alteracao
UPDATE resultado
SET classificacao = 2
WHERE id_resultado = 1;

-- Exclusao
DELETE FROM resultado
WHERE id_resultado = 1;

-- Selecao
SELECT * FROM resultado;
