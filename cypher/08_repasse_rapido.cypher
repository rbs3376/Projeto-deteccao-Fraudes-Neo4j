// Recebeu e repassou pelo menos 80% em até 2 horas
// ENCONTRAR: conta que recebe (e) e envia (s)
MATCH ()-[e:TRANSFERIU]->(c:Conta)-[s:TRANSFERIU]->()
// FILTRAR: envio depois, em até 2h, com 80% ou mais
WHERE s.data > e.data
  AND s.data <= e.data + duration('PT2H')
  AND s.valor >= 0.8 * e.valor
// DEVOLVER: recebimentos repassados
RETURN c.id AS conta, count(DISTINCT e) AS repasses
ORDER BY repasses DESC, conta;
