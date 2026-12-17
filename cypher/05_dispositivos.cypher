// ENCONTRAR: contas e os dispositivos que as acessam
MATCH (c:Conta)-[:ACESSADA_POR]->(d:Dispositivo)
WITH d, c ORDER BY c.id
// AGRUPAR: lista de contas por dispositivo
WITH d, collect(c.id) AS contas
// FILTRAR: só dispositivos com mais de uma conta
WHERE size(contas) > 1
// DEVOLVER
RETURN d.id AS dispositivo, contas
ORDER BY dispositivo;
