MATCH (a)-[r]->(b)
RETURN labels(a)[0] AS origem, type(r) AS relacao, labels(b)[0] AS destino, count(*) AS total
ORDER BY relacao;
