CREATE TABLE boleto (
    id_boleto INTEGER PRIMARY KEY AUTOINCREMENT,
    id_inscricao INT NOT NULL,
    codigo_barras VARCHAR(44),
    valor DECIMAL(8,2),
    data_vencimento DATE,
    data_pagamento DATE,
    status VARCHAR(15),
    FOREIGN KEY (id_inscricao)
        REFERENCES inscricao(id_inscricao)
);
