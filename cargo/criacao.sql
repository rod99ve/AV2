CREATE TABLE cargo (
    id_cargo INTEGER PRIMARY KEY AUTOINCREMENT,
    id_concurso INT NOT NULL,
    nome VARCHAR(50),
    quantidade_vagas INT,
    valor_inscricao DECIMAL(8,2),
    FOREIGN KEY (id_concurso)
        REFERENCES concurso(id_concurso)
);
