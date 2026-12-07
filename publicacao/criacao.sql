CREATE TABLE publicacao (
    id_publicacao INTEGER PRIMARY KEY AUTOINCREMENT,
    id_concurso INT NOT NULL,
    titulo VARCHAR(80),
    tipo VARCHAR(20),
    data_publicacao DATETIME,
    FOREIGN KEY (id_concurso)
        REFERENCES concurso(id_concurso)
);
