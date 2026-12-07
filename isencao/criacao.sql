CREATE TABLE isencao (
    id_isencao INTEGER PRIMARY KEY AUTOINCREMENT,
    id_inscricao INT NOT NULL,
    data_solicitacao DATE,
    justificativa TEXT,
    resultado VARCHAR(15),
    data_resultado DATE,
    FOREIGN KEY (id_inscricao)
        REFERENCES inscricao(id_inscricao)
);
