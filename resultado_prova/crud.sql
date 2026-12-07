-- Inclusao
INSERT INTO resultado_prova
(id_inscricao, id_prova, acertos, erros, nota)
VALUES (1, 1, 2, 1, 2.00);

-- Alteracao
UPDATE resultado_prova
SET acertos = 3,
    erros = 0,
    nota = 3.00
WHERE id_resultado_prova = 1;

-- Exclusao
DELETE FROM resultado_prova
WHERE id_resultado_prova = 1;

-- Selecao
SELECT * FROM resultado_prova;
