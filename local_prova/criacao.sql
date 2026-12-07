CREATE TABLE local_prova (
    id_local INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR(80),
    endereco VARCHAR(100),
    bairro VARCHAR(40),
    regiao VARCHAR(30),
    cidade VARCHAR(50),
    estado VARCHAR(2),
    cep VARCHAR(8)
);
