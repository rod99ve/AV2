CREATE TABLE prova (
    id_prova INTEGER PRIMARY KEY AUTOINCREMENT,
    id_cargo INT NOT NULL,
    nome VARCHAR(50),
    peso DECIMAL(4,2),
    FOREIGN KEY (id_cargo)
        REFERENCES cargo(id_cargo)
);
