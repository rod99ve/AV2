-- Inclusao
INSERT INTO concurso
(nome, tipo, data_inicio_inscricao, data_fim_inscricao, status)
VALUES
('Concurso Municipal RJ', 'Municipal',
'2026-12-01', '2026-12-20', 'Aberto');

-- Alteracao
UPDATE concurso
SET status = 'Encerrado'
WHERE id_concurso = 1;

-- Exclusao
DELETE FROM concurso
WHERE id_concurso = 1;

-- Selecao
SELECT * FROM concurso;
