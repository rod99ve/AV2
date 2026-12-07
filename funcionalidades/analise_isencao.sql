UPDATE isencao
SET resultado = 'Deferido',
    data_resultado = DATE('now')
WHERE id_inscricao = 2
AND resultado = 'Pendente';

UPDATE boleto
SET status = 'Isento'
WHERE id_inscricao = 2
AND status = 'Pendente'
AND EXISTS (
    SELECT 1 FROM isencao
    WHERE id_inscricao = 2
    AND resultado = 'Deferido'
);

UPDATE inscricao
SET status = 'Confirmada'
WHERE id_inscricao = 2
AND EXISTS (
    SELECT 1 FROM isencao
    WHERE id_inscricao = 2
    AND resultado = 'Deferido'
);

INSERT INTO notificacao
(id_candidato, mensagem, data_envio, email_enviado)
SELECT id_candidato, 'Sua solicitacao de isencao foi aprovada',
       DATETIME('now'), FALSE
FROM inscricao
WHERE id_inscricao = 2
AND EXISTS (
    SELECT 1 FROM isencao
    WHERE id_inscricao = 2
    AND resultado = 'Deferido'
)
AND NOT EXISTS (
    SELECT 1 FROM notificacao
    WHERE notificacao.id_candidato = inscricao.id_candidato
    AND mensagem = 'Sua solicitacao de isencao foi aprovada'
);

SELECT * FROM isencao
WHERE id_inscricao = 2;
