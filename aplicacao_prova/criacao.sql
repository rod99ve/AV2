CREATE TABLE aplicacao_prova (
    id_aplicacao INTEGER PRIMARY KEY AUTOINCREMENT,
    id_sala INT NOT NULL,
    id_cargo INT NOT NULL,
    id_funcionario INT NOT NULL,
    data_aplicacao DATE,
    horario TIME,
    FOREIGN KEY (id_sala)
        REFERENCES sala(id_sala),
    FOREIGN KEY (id_cargo)
        REFERENCES cargo(id_cargo),
    FOREIGN KEY (id_funcionario)
        REFERENCES funcionario(id_funcionario)
);
