CREATE TABLE notificacao (
    id_notificacao INTEGER PRIMARY KEY AUTOINCREMENT,
    id_candidato INT NOT NULL,
    mensagem TEXT,
    data_envio DATETIME,
    email_enviado BOOLEAN,
    FOREIGN KEY (id_candidato)
        REFERENCES candidato(id_candidato)
);
