// ENCONTRAR: cliente e conta
MATCH (cli:Cliente)-[:TITULAR_DE]->(c:Conta)
// TESTAR cada sinal (verdadeiro ou falso)
WITH cli, c,
  EXISTS { (c)-[:ACESSADA_POR]->(:Dispositivo)<-[:ACESSADA_POR]-(o:Conta) WHERE o <> c } AS disp,
  EXISTS { (cli)-[:USA_TELEFONE]->(:Telefone)<-[:USA_TELEFONE]-(o:Cliente) WHERE o <> cli } AS tel,
  EXISTS { (cli)-[:MORA_EM]->(:Endereco)<-[:MORA_EM]-(o:Cliente) WHERE o <> cli } AS ender,
  EXISTS {
    // o ciclo pode começar em qualquer conta, desde que c participe dele
    MATCH p = (ini:Conta)-[:TRANSFERIU*3..5]->(ini)
    WHERE c IN nodes(p)
    WITH relationships(p) AS ts, nodes(p)[0..-1] AS ns
    WHERE all(i IN range(0, size(ts)-2) WHERE ts[i].data < ts[i+1].data)
      AND ts[-1].data <= ts[0].data + duration('PT24H')
      AND all(n IN ns WHERE single(m IN ns WHERE m = n))
    RETURN ts
  } AS ciclo,
  EXISTS {
    MATCH ()-[e:TRANSFERIU]->(c)-[s:TRANSFERIU]->()
    WHERE s.data > e.data AND s.data <= e.data + duration('PT2H') AND s.valor >= 0.8 * e.valor
  } AS repasse
// PONTUAR
WITH cli, c,
  CASE WHEN disp THEN 2 ELSE 0 END +
  CASE WHEN tel THEN 3 ELSE 0 END +
  CASE WHEN ender THEN 1 ELSE 0 END +
  CASE WHEN ciclo THEN 4 ELSE 0 END +
  CASE WHEN repasse THEN 3 ELSE 0 END AS score
// FILTRAR
WHERE score > 0
// DEVOLVER
RETURN c.id AS conta, cli.nome AS cliente, score,
  CASE WHEN score >= 6 THEN 'ALTO' WHEN score >= 3 THEN 'REVISAR' ELSE 'BAIXO' END AS risco
ORDER BY score DESC, conta;
