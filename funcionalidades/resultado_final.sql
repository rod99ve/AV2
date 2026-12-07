SELECT candidato.nome AS candidato,
       concurso.nome AS concurso,
       cargo.nome AS cargo,
       resultado.nota_final,
       resultado.classificacao,
       resultado.status,
       publicacao.data_publicacao
FROM resultado
JOIN inscricao ON resultado.id_inscricao = inscricao.id_inscricao
JOIN candidato ON inscricao.id_candidato = candidato.id_candidato
JOIN cargo ON inscricao.id_cargo = cargo.id_cargo
JOIN concurso ON cargo.id_concurso = concurso.id_concurso
JOIN publicacao ON resultado.id_publicacao = publicacao.id_publicacao
WHERE candidato.id_candidato = 3;
