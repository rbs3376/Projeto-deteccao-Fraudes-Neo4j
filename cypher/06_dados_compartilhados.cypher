// ENCONTRAR: telefone OU endereço de cada cliente
MATCH (c:Cliente)-[:USA_TELEFONE|MORA_EM]->(x)
WITH x, c ORDER BY c.id
// AGRUPAR: lista de clientes por dado
WITH x, collect(c.id) AS clientes
// FILTRAR: só dados divididos
WHERE size(clientes) > 1
// DEVOLVER
RETURN x.id AS dado, clientes
ORDER BY dado;
