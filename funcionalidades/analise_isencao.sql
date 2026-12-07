-- Aprovar pedido de isencao
UPDATE isencao
SET resultado = 'Deferido',
    data_resultado = DATE('now')
WHERE id_inscricao = 2;

-- Atualizar situacao do boleto
UPDATE boleto
SET status = 'Isento'
WHERE id_inscricao = 2
AND status = 'Pendente';

-- Confirmar inscricao
UPDATE inscricao
SET status = 'Confirmada'
WHERE id_inscricao = 2;

-- Notificar candidato
INSERT INTO notificacao
(id_candidato, mensagem, data_envio, email_enviado)
VALUES
(2, 'Sua solicitacao de isencao foi aprovada',
DATETIME('now'), FALSE);
