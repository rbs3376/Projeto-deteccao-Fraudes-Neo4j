// Bloco 1: titulares
UNWIND [
  {de: 'CLI01', para: 'CTA01'},
  {de: 'CLI02', para: 'CTA02'},
  {de: 'CLI03', para: 'CTA03'},
  {de: 'CLI04', para: 'CTA04'},
  {de: 'CLI05', para: 'CTA05'},
  {de: 'CLI06', para: 'CTA06'},
  {de: 'CLI07', para: 'CTA07'},
  {de: 'CLI08', para: 'CTA08'},
  {de: 'CLI09', para: 'CTA09'},
  {de: 'CLI10', para: 'CTA10'},
  {de: 'CLI11', para: 'CTA11'},
  {de: 'CLI12', para: 'CTA12'},
  {de: 'CLI13', para: 'CTA13'},
  {de: 'CLI14', para: 'CTA14'},
  {de: 'CLI15', para: 'CTA15'},
  {de: 'CLI16', para: 'CTA16'},
  {de: 'CLI17', para: 'CTA17'},
  {de: 'CLI18', para: 'CTA18'},
  {de: 'CLI19', para: 'CTA19'},
  {de: 'CLI20', para: 'CTA20'}
] AS r
MATCH (a:Cliente {id: r.de})
MATCH (b:Conta {id: r.para})
MERGE (a)-[x:TITULAR_DE]->(b)
RETURN count(x) AS total;

// Bloco 2: telefones
UNWIND [
  {de: 'CLI01', para: 'TEL01'},
  {de: 'CLI02', para: 'TEL02'},
  {de: 'CLI03', para: 'TEL03'},
  {de: 'CLI04', para: 'TEL01'},
  {de: 'CLI05', para: 'TEL02'},
  {de: 'CLI06', para: 'TEL06'},
  {de: 'CLI07', para: 'TEL07'},
  {de: 'CLI08', para: 'TEL08'},
  {de: 'CLI09', para: 'TEL09'},
  {de: 'CLI10', para: 'TEL10'},
  {de: 'CLI11', para: 'TEL11'},
  {de: 'CLI12', para: 'TEL12'},
  {de: 'CLI13', para: 'TEL13'},
  {de: 'CLI14', para: 'TEL14'},
  {de: 'CLI15', para: 'TEL15'},
  {de: 'CLI16', para: 'TEL16'},
  {de: 'CLI17', para: 'TEL17'},
  {de: 'CLI18', para: 'TEL18'},
  {de: 'CLI19', para: 'TEL19'},
  {de: 'CLI20', para: 'TEL20'}
] AS r
MATCH (a:Cliente {id: r.de})
MATCH (b:Telefone {id: r.para})
MERGE (a)-[x:USA_TELEFONE]->(b)
RETURN count(x) AS total;

// Bloco 3: endereços
UNWIND [
  {de: 'CLI01', para: 'END01'},
  {de: 'CLI02', para: 'END01'},
  {de: 'CLI03', para: 'END03'},
  {de: 'CLI04', para: 'END04'},
  {de: 'CLI05', para: 'END01'},
  {de: 'CLI06', para: 'END06'},
  {de: 'CLI07', para: 'END07'},
  {de: 'CLI08', para: 'END07'},
  {de: 'CLI09', para: 'END07'},
  {de: 'CLI10', para: 'END10'},
  {de: 'CLI11', para: 'END11'},
  {de: 'CLI12', para: 'END12'},
  {de: 'CLI13', para: 'END13'},
  {de: 'CLI14', para: 'END14'},
  {de: 'CLI15', para: 'END15'},
  {de: 'CLI16', para: 'END16'},
  {de: 'CLI17', para: 'END17'},
  {de: 'CLI18', para: 'END18'},
  {de: 'CLI19', para: 'END19'},
  {de: 'CLI20', para: 'END20'}
] AS r
MATCH (a:Cliente {id: r.de})
MATCH (b:Endereco {id: r.para})
MERGE (a)-[x:MORA_EM]->(b)
RETURN count(x) AS total;

// Bloco 4: dispositivos
UNWIND [
  {de: 'CTA01', para: 'DIS01'},
  {de: 'CTA02', para: 'DIS01'},
  {de: 'CTA03', para: 'DIS01'},
  {de: 'CTA03', para: 'DIS02'},
  {de: 'CTA04', para: 'DIS02'},
  {de: 'CTA05', para: 'DIS02'},
  {de: 'CTA06', para: 'DIS02'},
  {de: 'CTA07', para: 'DIS07'},
  {de: 'CTA08', para: 'DIS07'},
  {de: 'CTA09', para: 'DIS29'},
  {de: 'CTA10', para: 'DIS30'},
  {de: 'CTA11', para: 'DIS31'},
  {de: 'CTA12', para: 'DIS32'},
  {de: 'CTA13', para: 'DIS33'},
  {de: 'CTA14', para: 'DIS34'},
  {de: 'CTA15', para: 'DIS35'},
  {de: 'CTA16', para: 'DIS36'},
  {de: 'CTA17', para: 'DIS37'},
  {de: 'CTA18', para: 'DIS38'},
  {de: 'CTA19', para: 'DIS39'},
  {de: 'CTA20', para: 'DIS40'},
  {de: 'CTA07', para: 'DIS27'},
  {de: 'CTA08', para: 'DIS28'}
] AS r
MATCH (a:Conta {id: r.de})
MATCH (b:Dispositivo {id: r.para})
MERGE (a)-[x:ACESSADA_POR]->(b)
RETURN count(x) AS total;

// Bloco 5: transferências
UNWIND [
  {id: 'TRX001', origem: 'CTA18', destino: 'CTA19', valor: 100, data: '2026-11-01T20:00:00'},
  {id: 'TRX002', origem: 'CTA11', destino: 'CTA10', valor: 25, data: '2026-11-02T08:11:00'},
  {id: 'TRX003', origem: 'CTA11', destino: 'CTA01', valor: 1500, data: '2026-11-03T09:00:00'},
  {id: 'TRX004', origem: 'CTA12', destino: 'CTA02', valor: 2200, data: '2026-11-03T09:20:00'},
  {id: 'TRX005', origem: 'CTA01', destino: 'CTA02', valor: 1450, data: '2026-11-03T09:30:00'},
  {id: 'TRX006', origem: 'CTA02', destino: 'CTA03', valor: 3500, data: '2026-11-03T10:00:00'},
  {id: 'TRX007', origem: 'CTA03', destino: 'CTA01', valor: 500, data: '2026-11-03T10:40:00'},
  {id: 'TRX008', origem: 'CTA03', destino: 'CTA04', valor: 2900, data: '2026-11-03T11:00:00'},
  {id: 'TRX009', origem: 'CTA04', destino: 'CTA06', valor: 2800, data: '2026-11-03T11:30:00'},
  {id: 'TRX010', origem: 'CTA13', destino: 'CTA01', valor: 900, data: '2026-11-04T14:00:00'},
  {id: 'TRX011', origem: 'CTA01', destino: 'CTA05', valor: 880, data: '2026-11-04T14:20:00'},
  {id: 'TRX012', origem: 'CTA05', destino: 'CTA06', valor: 850, data: '2026-11-04T15:00:00'},
  {id: 'TRX013', origem: 'CTA12', destino: 'CTA10', valor: 40, data: '2026-11-05T08:12:00'},
  {id: 'TRX014', origem: 'CTA06', destino: 'CTA04', valor: 300, data: '2026-11-05T10:00:00'},
  {id: 'TRX015', origem: 'CTA14', destino: 'CTA05', valor: 1800, data: '2026-11-06T16:00:00'},
  {id: 'TRX016', origem: 'CTA05', destino: 'CTA03', valor: 1750, data: '2026-11-06T16:15:00'},
  {id: 'TRX017', origem: 'CTA03', destino: 'CTA06', valor: 1700, data: '2026-11-06T16:50:00'},
  {id: 'TRX018', origem: 'CTA13', destino: 'CTA10', valor: 18, data: '2026-11-07T08:13:00'},
  {id: 'TRX019', origem: 'CTA07', destino: 'CTA08', valor: 200, data: '2026-11-08T12:00:00'},
  {id: 'TRX020', origem: 'CTA08', destino: 'CTA07', valor: 200, data: '2026-11-08T12:30:00'},
  {id: 'TRX021', origem: 'CTA14', destino: 'CTA10', valor: 32, data: '2026-11-09T08:14:00'},
  {id: 'TRX022', origem: 'CTA19', destino: 'CTA20', valor: 80, data: '2026-11-09T20:00:00'},
  {id: 'TRX023', origem: 'CTA15', destino: 'CTA10', valor: 27, data: '2026-11-10T08:15:00'},
  {id: 'TRX024', origem: 'CTA07', destino: 'CTA09', valor: 50, data: '2026-11-10T19:00:00'},
  {id: 'TRX025', origem: 'CTA16', destino: 'CTA10', valor: 55, data: '2026-11-11T08:16:00'},
  {id: 'TRX026', origem: 'CTA17', destino: 'CTA10', valor: 22, data: '2026-11-12T08:17:00'},
  {id: 'TRX027', origem: 'CTA15', destino: 'CTA16', valor: 300, data: '2026-11-12T13:00:00'},
  {id: 'TRX028', origem: 'CTA16', destino: 'CTA17', valor: 90, data: '2026-11-14T13:00:00'},
  {id: 'TRX029', origem: 'CTA20', destino: 'CTA18', valor: 60, data: '2026-11-18T20:00:00'},
  {id: 'TRX030', origem: 'CTA10', destino: 'CTA19', valor: 120, data: '2026-11-20T18:00:00'}
] AS r
MATCH (a:Conta {id: r.origem})
MATCH (b:Conta {id: r.destino})
MERGE (a)-[t:TRANSFERIU {id: r.id}]->(b)
SET t.valor = r.valor, t.data = localdatetime(r.data)
RETURN count(t) AS total;
