CREATE VIEW IF NOT EXISTS local_candidato AS
SELECT candidato.id_candidato,
       candidato.nome AS candidato,
       cargo.nome AS cargo,
       local_prova.nome AS local,
       local_prova.endereco,
       sala.numero AS sala,
       aplicacao_prova.data_aplicacao,
       aplicacao_prova.horario
FROM candidato
JOIN inscricao ON candidato.id_candidato = inscricao.id_candidato
JOIN cargo ON inscricao.id_cargo = cargo.id_cargo
JOIN presenca ON inscricao.id_inscricao = presenca.id_inscricao
JOIN aplicacao_prova ON presenca.id_aplicacao = aplicacao_prova.id_aplicacao
JOIN sala ON aplicacao_prova.id_sala = sala.id_sala
JOIN local_prova ON sala.id_local = local_prova.id_local;

-- Consultar local de prova do candidato
SELECT * FROM local_candidato
WHERE id_candidato = 1;
