CREATE TABLE sala (
    id_sala INTEGER PRIMARY KEY AUTOINCREMENT,
    id_local INT NOT NULL,
    numero INT,
    FOREIGN KEY (id_local)
        REFERENCES local_prova(id_local)
);
