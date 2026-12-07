-- Confirmar pagamento do boleto
UPDATE boleto
SET status = 'Pago',
    data_pagamento = DATE('now')
WHERE id_boleto = 1;

-- Confirmar inscricao apos pagamento
UPDATE inscricao
SET status = 'Confirmada'
WHERE id_inscricao = 1
AND EXISTS (
    SELECT 1 FROM boleto
    WHERE boleto.id_inscricao = inscricao.id_inscricao
    AND boleto.status = 'Pago'
);
