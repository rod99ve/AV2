-- Inclusao
INSERT INTO publicacao
(id_concurso, titulo, tipo, data_publicacao)
VALUES (1, 'Resultado final', 'Resultado', DATETIME('now'));

-- Alteracao
UPDATE publicacao
SET titulo = 'Resultado definitivo'
WHERE id_publicacao = 2;

-- Exclusao
DELETE FROM publicacao
WHERE id_publicacao = 2;

-- Selecao
SELECT * FROM publicacao;
