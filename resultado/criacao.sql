CREATE TABLE resultado (
    id_resultado INTEGER PRIMARY KEY AUTOINCREMENT,
    id_inscricao INT NOT NULL,
    id_publicacao INT NOT NULL,
    nota_final DECIMAL(8,2),
    classificacao INT,
    status VARCHAR(20),
    FOREIGN KEY (id_inscricao)
        REFERENCES inscricao(id_inscricao),
    FOREIGN KEY (id_publicacao)
        REFERENCES publicacao(id_publicacao),
    UNIQUE (id_inscricao, id_publicacao)
);
