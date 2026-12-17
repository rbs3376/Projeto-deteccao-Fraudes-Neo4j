// Dinheiro que sai e volta para a mesma conta em até 24h
// ENCONTRAR: 3 a 5 transferências que voltam à origem
MATCH p = (c:Conta)-[:TRANSFERIU*3..5]->(c)
// PREPARAR: transferências (ts) e contas sem a repetida (ns)
WITH relationships(p) AS ts, nodes(p)[0..-1] AS ns
// FILTRAR: ordem no tempo, até 24h, sem conta repetida
WHERE all(i IN range(0, size(ts)-2) WHERE ts[i].data < ts[i+1].data)
  AND ts[-1].data <= ts[0].data + duration('PT24H')
  AND all(n IN ns WHERE single(m IN ns WHERE m = n))
// DEVOLVER: contas e valores
RETURN [n IN ns | n.id] AS ciclo, [t IN ts | t.valor] AS valores
ORDER BY ciclo;
