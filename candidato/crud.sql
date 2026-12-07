-- Inclusao
INSERT INTO candidato (nome, cpf, email, login, senha)
VALUES ('Ana Silva', '00000000001',
'ana@email.com', 'ana', 'hash_exemplo');

-- Alteracao
UPDATE candidato
SET email = 'ana.silva@email.com'
WHERE id_candidato = 1;

-- Exclusao
DELETE FROM candidato
WHERE id_candidato = 1;

-- Selecao
SELECT * FROM candidato;
