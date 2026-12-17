// contas do grupo suspeito, seus dispositivos e transferências
MATCH p = (a:Conta)-[:TRANSFERIU|ACESSADA_POR]->(b)
WHERE a.id IN ['CTA01','CTA02','CTA03','CTA04','CTA05','CTA06']
  AND (b:Dispositivo OR b.id IN ['CTA01','CTA02','CTA03','CTA04','CTA05','CTA06'])
RETURN p;
