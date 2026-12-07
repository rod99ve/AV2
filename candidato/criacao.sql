CREATE TABLE candidato (
    id_candidato INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR(80),
    cpf VARCHAR(11) UNIQUE,
    email VARCHAR(80),
    endereco VARCHAR(100),
    bairro VARCHAR(40),
    regiao VARCHAR(30),
    cidade VARCHAR(50),
    estado VARCHAR(2),
    cep VARCHAR(8),
    login VARCHAR(30),
    senha VARCHAR(255)
);
