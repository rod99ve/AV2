UPDATE boleto
SET status = 'Pago',
    data_pagamento = DATE('now')
WHERE id_boleto = 1;

UPDATE inscricao
SET status = 'Confirmada'
WHERE id_inscricao = 1
AND EXISTS (
    SELECT 1 FROM boleto
    WHERE boleto.id_inscricao = inscricao.id_inscricao
    AND boleto.status = 'Pago'
);

SELECT inscricao.id_inscricao,
       boleto.status AS pagamento,
       inscricao.status AS inscricao
FROM inscricao
JOIN boleto ON inscricao.id_inscricao = boleto.id_inscricao
WHERE inscricao.id_inscricao = 1;
