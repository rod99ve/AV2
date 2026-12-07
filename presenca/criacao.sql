CREATE TABLE presenca (
    id_presenca INTEGER PRIMARY KEY AUTOINCREMENT,
    id_inscricao INT NOT NULL,
    id_aplicacao INT NOT NULL,
    presente BOOLEAN,
    assinatura BOOLEAN,
    FOREIGN KEY (id_inscricao)
        REFERENCES inscricao(id_inscricao),
    FOREIGN KEY (id_aplicacao)
        REFERENCES aplicacao_prova(id_aplicacao),
    UNIQUE (id_inscricao, id_aplicacao)
);
