CREATE TABLE recurso (
    id_recurso INTEGER PRIMARY KEY AUTOINCREMENT,
    id_inscricao INT NOT NULL,
    id_questao INT NOT NULL,
    justificativa TEXT,
    data_recurso DATE,
    resultado VARCHAR(15),
    data_resultado DATE,
    FOREIGN KEY (id_inscricao)
        REFERENCES inscricao(id_inscricao),
    FOREIGN KEY (id_questao)
        REFERENCES questao(id_questao)
);
