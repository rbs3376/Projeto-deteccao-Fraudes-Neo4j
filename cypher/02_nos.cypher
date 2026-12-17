// Bloco 1: clientes
UNWIND [
  {id: 'CLI01', nome: 'Lucas Prado', cidade: 'Campinas'},
  {id: 'CLI02', nome: 'Marina Teles', cidade: 'Campinas'},
  {id: 'CLI03', nome: 'Caio Nunes', cidade: 'Campinas'},
  {id: 'CLI04', nome: 'Bruna Sales', cidade: 'Santos'},
  {id: 'CLI05', nome: 'Diego Rocha', cidade: 'Santos'},
  {id: 'CLI06', nome: 'Igor Matos', cidade: 'Santos'},
  {id: 'CLI07', nome: 'Paula Freire', cidade: 'Sorocaba'},
  {id: 'CLI08', nome: 'Sergio Freire', cidade: 'Sorocaba'},
  {id: 'CLI09', nome: 'Julia Freire', cidade: 'Sorocaba'},
  {id: 'CLI10', nome: 'Padaria Pão Bom', cidade: 'Jundiaí'},
  {id: 'CLI11', nome: 'Ana Lima', cidade: 'Campinas'},
  {id: 'CLI12', nome: 'Carlos Souza', cidade: 'Santos'},
  {id: 'CLI13', nome: 'Dona Cida Alves', cidade: 'Sorocaba'},
  {id: 'CLI14', nome: 'Renato Dias', cidade: 'Jundiaí'},
  {id: 'CLI15', nome: 'Fernanda Cruz', cidade: 'Campinas'},
  {id: 'CLI16', nome: 'Tiago Moura', cidade: 'Santos'},
  {id: 'CLI17', nome: 'Larissa Pinto', cidade: 'Jundiaí'},
  {id: 'CLI18', nome: 'Pedro Gomes', cidade: 'Sorocaba'},
  {id: 'CLI19', nome: 'Camila Reis', cidade: 'Campinas'},
  {id: 'CLI20', nome: 'André Faria', cidade: 'Santos'}
] AS r
MERGE (n:Cliente {id: r.id})
SET n.nome = r.nome, n.cidade = r.cidade
RETURN count(n) AS total;

// Bloco 2: contas
UNWIND [
  {id: 'CTA01', banco: 'Banco Verde', data_abertura: '2026-10-03'},
  {id: 'CTA02', banco: 'Banco Sol', data_abertura: '2026-10-04'},
  {id: 'CTA03', banco: 'Banco Azul', data_abertura: '2026-10-05'},
  {id: 'CTA04', banco: 'Banco Verde', data_abertura: '2026-10-06'},
  {id: 'CTA05', banco: 'Banco Sol', data_abertura: '2026-10-07'},
  {id: 'CTA06', banco: 'Banco Azul', data_abertura: '2026-10-08'},
  {id: 'CTA07', banco: 'Banco Verde', data_abertura: '2024-08-15'},
  {id: 'CTA08', banco: 'Banco Sol', data_abertura: '2024-09-15'},
  {id: 'CTA09', banco: 'Banco Azul', data_abertura: '2024-10-15'},
  {id: 'CTA10', banco: 'Banco Verde', data_abertura: '2024-11-15'},
  {id: 'CTA11', banco: 'Banco Sol', data_abertura: '2024-12-15'},
  {id: 'CTA12', banco: 'Banco Azul', data_abertura: '2024-01-15'},
  {id: 'CTA13', banco: 'Banco Verde', data_abertura: '2024-02-15'},
  {id: 'CTA14', banco: 'Banco Sol', data_abertura: '2024-03-15'},
  {id: 'CTA15', banco: 'Banco Azul', data_abertura: '2024-04-15'},
  {id: 'CTA16', banco: 'Banco Verde', data_abertura: '2024-05-15'},
  {id: 'CTA17', banco: 'Banco Sol', data_abertura: '2024-06-15'},
  {id: 'CTA18', banco: 'Banco Azul', data_abertura: '2024-07-15'},
  {id: 'CTA19', banco: 'Banco Verde', data_abertura: '2024-08-15'},
  {id: 'CTA20', banco: 'Banco Sol', data_abertura: '2024-09-15'}
] AS r
MERGE (n:Conta {id: r.id})
SET n.banco = r.banco, n.data_abertura = date(r.data_abertura)
RETURN count(n) AS total;

// Bloco 3: dispositivos
UNWIND [
  {id: 'DIS01', tipo: 'celular'},
  {id: 'DIS02', tipo: 'celular'},
  {id: 'DIS07', tipo: 'tablet'},
  {id: 'DIS27', tipo: 'celular'},
  {id: 'DIS28', tipo: 'celular'},
  {id: 'DIS29', tipo: 'celular'},
  {id: 'DIS30', tipo: 'celular'},
  {id: 'DIS31', tipo: 'celular'},
  {id: 'DIS32', tipo: 'celular'},
  {id: 'DIS33', tipo: 'celular'},
  {id: 'DIS34', tipo: 'celular'},
  {id: 'DIS35', tipo: 'celular'},
  {id: 'DIS36', tipo: 'celular'},
  {id: 'DIS37', tipo: 'celular'},
  {id: 'DIS38', tipo: 'celular'},
  {id: 'DIS39', tipo: 'celular'},
  {id: 'DIS40', tipo: 'celular'}
] AS r
MERGE (n:Dispositivo {id: r.id})
SET n.tipo = r.tipo
RETURN count(n) AS total;

// Bloco 4: telefones
UNWIND [
  {id: 'TEL01', numero: '(00) 90000-0001'},
  {id: 'TEL02', numero: '(00) 90000-0002'},
  {id: 'TEL03', numero: '(00) 90000-0003'},
  {id: 'TEL06', numero: '(00) 90000-0006'},
  {id: 'TEL07', numero: '(00) 90000-0007'},
  {id: 'TEL08', numero: '(00) 90000-0008'},
  {id: 'TEL09', numero: '(00) 90000-0009'},
  {id: 'TEL10', numero: '(00) 90000-0010'},
  {id: 'TEL11', numero: '(00) 90000-0011'},
  {id: 'TEL12', numero: '(00) 90000-0012'},
  {id: 'TEL13', numero: '(00) 90000-0013'},
  {id: 'TEL14', numero: '(00) 90000-0014'},
  {id: 'TEL15', numero: '(00) 90000-0015'},
  {id: 'TEL16', numero: '(00) 90000-0016'},
  {id: 'TEL17', numero: '(00) 90000-0017'},
  {id: 'TEL18', numero: '(00) 90000-0018'},
  {id: 'TEL19', numero: '(00) 90000-0019'},
  {id: 'TEL20', numero: '(00) 90000-0020'}
] AS r
MERGE (n:Telefone {id: r.id})
SET n.numero = r.numero
RETURN count(n) AS total;

// Bloco 5: endereços
UNWIND [
  {id: 'END01', rua: 'Rua Fictícia 1', cidade: 'Campinas'},
  {id: 'END03', rua: 'Rua Fictícia 3', cidade: 'Campinas'},
  {id: 'END04', rua: 'Rua Fictícia 4', cidade: 'Santos'},
  {id: 'END06', rua: 'Rua Fictícia 6', cidade: 'Santos'},
  {id: 'END07', rua: 'Rua Fictícia 7', cidade: 'Sorocaba'},
  {id: 'END10', rua: 'Rua Fictícia 10', cidade: 'Jundiaí'},
  {id: 'END11', rua: 'Rua Fictícia 11', cidade: 'Campinas'},
  {id: 'END12', rua: 'Rua Fictícia 12', cidade: 'Santos'},
  {id: 'END13', rua: 'Rua Fictícia 13', cidade: 'Sorocaba'},
  {id: 'END14', rua: 'Rua Fictícia 14', cidade: 'Jundiaí'},
  {id: 'END15', rua: 'Rua Fictícia 15', cidade: 'Campinas'},
  {id: 'END16', rua: 'Rua Fictícia 16', cidade: 'Santos'},
  {id: 'END17', rua: 'Rua Fictícia 17', cidade: 'Jundiaí'},
  {id: 'END18', rua: 'Rua Fictícia 18', cidade: 'Sorocaba'},
  {id: 'END19', rua: 'Rua Fictícia 19', cidade: 'Campinas'},
  {id: 'END20', rua: 'Rua Fictícia 20', cidade: 'Santos'}
] AS r
MERGE (n:Endereco {id: r.id})
SET n.rua = r.rua, n.cidade = r.cidade
RETURN count(n) AS total;
