INSERT INTO resultado_prova
(id_inscricao, id_prova, acertos, erros, nota)

SELECT inscricao.id_inscricao,
       prova.id_prova,

SUM(CASE
    WHEN resposta.alternativa = questao.gabarito
    OR questao.anulada = TRUE THEN 1
    ELSE 0
END),

SUM(CASE
    WHEN resposta.alternativa = questao.gabarito
    OR questao.anulada = TRUE THEN 0
    ELSE 1
END),

SUM(CASE
    WHEN resposta.alternativa = questao.gabarito
    OR questao.anulada = TRUE THEN prova.peso
    ELSE 0
END)

FROM inscricao
JOIN prova ON inscricao.id_cargo = prova.id_cargo
JOIN questao ON prova.id_prova = questao.id_prova
LEFT JOIN resposta ON resposta.id_questao = questao.id_questao
AND resposta.id_inscricao = inscricao.id_inscricao

WHERE inscricao.status = 'Confirmada'
AND EXISTS (
    SELECT 1 FROM presenca
    WHERE presenca.id_inscricao = inscricao.id_inscricao
    AND presente = TRUE
)

GROUP BY inscricao.id_inscricao, prova.id_prova

ON CONFLICT(id_inscricao, id_prova)
DO UPDATE SET
    acertos = excluded.acertos,
    erros = excluded.erros,
    nota = excluded.nota;

SELECT * FROM resultado_prova;
