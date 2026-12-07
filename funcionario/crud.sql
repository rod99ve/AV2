-- Inclusao
INSERT INTO funcionario (nome, cpf, cep)
VALUES ('Carlos Souza', '00000000003', '20000003');

-- Alteracao
UPDATE funcionario
SET cep = '20000005'
WHERE id_funcionario = 1;

-- Exclusao
DELETE FROM funcionario
WHERE id_funcionario = 1;

-- Selecao
SELECT * FROM funcionario;
