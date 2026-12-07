CREATE TABLE resultado_prova (
    id_resultado_prova INTEGER PRIMARY KEY AUTOINCREMENT,
    id_inscricao INT NOT NULL,
    id_prova INT NOT NULL,
    acertos INT,
    erros INT,
    nota DECIMAL(8,2),
    FOREIGN KEY (id_inscricao)
        REFERENCES inscricao(id_inscricao),
    FOREIGN KEY (id_prova)
        REFERENCES prova(id_prova),
    UNIQUE (id_inscricao, id_prova)
);
