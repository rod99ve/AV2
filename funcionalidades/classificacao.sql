SELECT candidato.nome AS candidato,
       cargo.nome AS cargo,
       SUM(resultado_prova.nota) AS nota_final,

       RANK() OVER (
           PARTITION BY cargo.id_cargo
           ORDER BY SUM(resultado_prova.nota) DESC
       ) AS classificacao

FROM resultado_prova
JOIN inscricao ON resultado_prova.id_inscricao = inscricao.id_inscricao
JOIN candidato ON inscricao.id_candidato = candidato.id_candidato
JOIN cargo ON inscricao.id_cargo = cargo.id_cargo

WHERE inscricao.status = 'Confirmada'

GROUP BY inscricao.id_inscricao, candidato.nome,
         cargo.id_cargo, cargo.nome

ORDER BY cargo.nome, classificacao;
