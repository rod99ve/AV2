-- Inclusao
INSERT INTO presenca
(id_inscricao, id_aplicacao, presente, assinatura)
VALUES (1, 1, FALSE, FALSE);

-- Alteracao
UPDATE presenca
SET presente = TRUE,
    assinatura = TRUE
WHERE id_presenca = 1;

-- Exclusao
DELETE FROM presenca
WHERE id_presenca = 1;

-- Selecao
SELECT * FROM presenca;
