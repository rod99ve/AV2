-- Inclusao
INSERT INTO boleto
(id_inscricao, codigo_barras, valor, data_vencimento, status)
VALUES
(1, '00000000000000000000000000000000000000000001',
80.00, '2026-12-20', 'Pendente');

-- Alteracao
UPDATE boleto
SET status = 'Pago',
    data_pagamento = DATE('now')
WHERE id_boleto = 1;

-- Exclusao
DELETE FROM boleto
WHERE id_boleto = 1;

-- Selecao
SELECT * FROM boleto;
