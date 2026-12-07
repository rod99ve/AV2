-- Inclusao
INSERT INTO notificacao
(id_candidato, mensagem, data_envio, email_enviado)
VALUES
(1, 'Inscricao realizada com sucesso',
DATETIME('now'), FALSE);

-- Alteracao
UPDATE notificacao
SET email_enviado = TRUE
WHERE id_notificacao = 1;

-- Exclusao
DELETE FROM notificacao
WHERE id_notificacao = 1;

-- Selecao
SELECT * FROM notificacao;
