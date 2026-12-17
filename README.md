# Detecção de fraude com grafos (Neo4j)

## Problema
Golpistas pedem transferências via Pix e espalham o dinheiro por "contas laranja" antes do saque. Olhando uma transação por vez, cada uma parece normal. O grafo revela as conexões: dispositivos, telefones e endereços compartilhados, dinheiro em círculo e repasses rápidos.

Todos os dados são **fictícios**.

## Modelo
```mermaid
graph LR
  Cliente -->|TITULAR_DE| Conta
  Cliente -->|USA_TELEFONE| Telefone
  Cliente -->|MORA_EM| Endereco
  Conta -->|ACESSADA_POR| Dispositivo
  Conta -->|TRANSFERIU: id, valor, data| Conta
```

## Como executar
Rode os arquivos de `cypher/` em ordem, um bloco por vez. O `00_limpar` apaga todo o banco. Os dados já estão dentro dos scripts; `dados/` traz os mesmos dados em CSV.

## Análises
| Script | Pergunta |
|---|---|
| 05 | Quais dispositivos acessam várias contas? |
| 06 | Quais clientes dividem telefone ou endereço? |
| 07 | O dinheiro volta à origem em até 24h? |
| 08 | Quem repassa o que recebe em até 2h? |
| 09 | Qual o score de risco de cada conta? |

## Score
Dispositivo compartilhado 2, telefone 3, endereço 1, ciclo 4, repasse rápido 3. ALTO: 6 ou mais; REVISAR: 3 a 5; BAIXO: 1 ou 2.

## Resultados

### Dispositivos compartilhados
`DIS01` e `DIS02` ligam seis contas de titulares diferentes, com a `CTA03` fazendo a ponte. `DIS07` é o tablet de uma família.

![Dispositivos](imagens/05_dispositivos.png)

### Ciclo e repasse rápido
`CTA01 → CTA02 → CTA03 → CTA01` fecha um ciclo em menos de 2 horas. `CTA01` a `CTA05` repassam o que recebem em até 2 horas.

### Score de risco
![Score](imagens/09_score.png)

### Grupo suspeito
![Grupo suspeito](imagens/10_grupo_suspeito.png)

## Análise dos erros do score
- **Falso positivo:** `CTA08` fica como ALTO, mas apenas divide um tablet com a família e devolveu R$ 200.
- **Falso negativo:** `CTA06` fica como BAIXO, embora seja recente, divida um dispositivo com o grupo e receba dinheiro no fim do caminho.

## Próximos passos
- Exigir um valor mínimo para contar o repasse rápido.
- Pontuar contas que recebem de contas de alto risco.
- Considerar a idade da conta.

## Comandos Cypher usados

| Comando | O que faz | Equivalente em SQL |
|---|---|---|
| `MATCH` | Procura nós e relacionamentos que já existem no banco. | `FROM` e `JOIN` |
| `WHERE` | Filtra o que o `MATCH` ou o `WITH` encontrou. | `WHERE` e `HAVING` |
| `WITH` | Passa resultados para a etapa seguinte, permitindo agrupar e filtrar de novo. | Subconsulta ou `GROUP BY` |
| `RETURN` | Define o que sai no resultado. Toda consulta termina com ele. | `SELECT` |
| `ORDER BY` | Ordena o resultado. | `ORDER BY` |
| `UNWIND` | Transforma uma lista em linhas, uma por vez. | Lista de linhas do `VALUES` |
| `MERGE` | Cria o nó ou relacionamento só se ele ainda não existir. | `INSERT` sem duplicar |
| `CREATE` | Cria um nó ou relacionamento. | `INSERT` |
| `SET` | Define ou altera propriedades. | `UPDATE ... SET` |
| `DETACH DELETE` | Apaga o nó junto com todas as suas ligações. | `DELETE` |
| `CREATE CONSTRAINT` | Impõe uma regra, como id único. | `UNIQUE` ou chave primária |
| `EXISTS { }` | Responde verdadeiro ou falso se um padrão existe. | `EXISTS` |
| `CASE WHEN` | Escolhe um valor conforme uma condição. | `CASE WHEN` |
| `AS` | Dá um nome a uma coluna ou variável. | `AS` |

## Funções e padrões usados

| Item | O que faz |
|---|---|
| `count()` | Conta resultados. |
| `collect()` | Junta valores numa lista. |
| `size()` | Devolve o tamanho de uma lista. |
| `labels()` | Devolve o rótulo de um nó. |
| `type()` | Devolve o nome de um relacionamento. |
| `nodes()` e `relationships()` | Devolvem as contas e as transferências de um caminho. |
| `all()` e `single()` | Verificam se todos, ou exatamente um, elementos de uma lista cumprem a condição. |
| `range()` | Gera uma sequência de números. |
| `date()` e `localdatetime()` | Convertem texto em data ou data com hora. |
| `duration('PT24H')` | Representa um intervalo de tempo, neste caso 24 horas. |
| `[:A\|B]` | Aceita um tipo de relacionamento ou outro. |
| `[:TRANSFERIU*3..5]` | Segue de 3 a 5 relacionamentos em sequência. |
| `p = (...)` | Guarda o caminho encontrado numa variável. |
| `lista[0..-1]` e `lista[-1]` | Pegam um pedaço da lista e o último elemento. |
| `//` | Comentário. |

## Limitações
Os pesos foram escolhidos à mão para fins didáticos. Um score alto indica que a conta merece investigação, não prova fraude. Famílias e comerciantes podem gerar falsos positivos.
