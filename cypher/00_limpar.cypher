// ATENÇÃO: apaga TODOS os dados do banco atual
MATCH (n) DETACH DELETE n
RETURN count(*) AS apagados;
