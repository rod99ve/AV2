CREATE TABLE concurso (
    id_concurso INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR(80),
    tipo VARCHAR(10),
    data_inicio_inscricao DATE,
    data_fim_inscricao DATE,
    status VARCHAR(20)
);
