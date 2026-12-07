CREATE TABLE questao (
    id_questao INTEGER PRIMARY KEY AUTOINCREMENT,
    id_prova INT NOT NULL,
    numero INT,
    gabarito CHAR(1),
    anulada BOOLEAN,
    FOREIGN KEY (id_prova)
        REFERENCES prova(id_prova),
    UNIQUE (id_prova, numero)
);
