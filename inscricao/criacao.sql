CREATE TABLE inscricao (
    id_inscricao INTEGER PRIMARY KEY AUTOINCREMENT,
    id_candidato INT NOT NULL,
    id_cargo INT NOT NULL,
    data_inscricao DATE,
    status VARCHAR(20),
    FOREIGN KEY (id_candidato)
        REFERENCES candidato(id_candidato),
    FOREIGN KEY (id_cargo)
        REFERENCES cargo(id_cargo),
    UNIQUE (id_candidato, id_cargo)
);
