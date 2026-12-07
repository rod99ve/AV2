CREATE TABLE resposta (
    id_resposta INTEGER PRIMARY KEY AUTOINCREMENT,
    id_inscricao INT NOT NULL,
    id_questao INT NOT NULL,
    alternativa CHAR(1),
    FOREIGN KEY (id_inscricao)
        REFERENCES inscricao(id_inscricao),
    FOREIGN KEY (id_questao)
        REFERENCES questao(id_questao),
    UNIQUE (id_inscricao, id_questao)
);
