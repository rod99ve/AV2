-- Inclusao
INSERT INTO local_prova
(nome, endereco, bairro, regiao, cidade, estado, cep)
VALUES
('Escola Municipal A', 'Rua A, 100', 'Tijuca',
'Zona Norte', 'Rio de Janeiro', 'RJ', '20000001');

-- Alteracao
UPDATE local_prova
SET endereco = 'Rua A, 150'
WHERE id_local = 5;

-- Exclusao
DELETE FROM local_prova
WHERE id_local = 5;

-- Selecao
SELECT * FROM local_prova;
