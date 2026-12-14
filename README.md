# Streaming Knowledge Graph — Neo4j Desktop

Projeto de desafio da DIO: modelagem de um grafo de conhecimento para um serviço de streaming.

## Objetivo
Relacionar usuários, filmes, séries, gêneros, atores e diretores para consultar históricos, avaliações e recomendar conteúdos por gêneros em comum. O grafo facilita a navegação entre entidades e relacionamentos sem exigir uma sequência explícita de JOINs. Não pretende substituir todos os bancos relacionais.

## Modelo do grafo

![Modelo conceitual](imgs/modelo_grafo.png)

| Label | Propriedades |
|---|---|
| User | id, name, age, city |
| Movie | id, title, year, duration (minutos) |
| Series | id, title, year, seasons |
| Genre | id, name |
| Actor | id, name |
| Director | id, name |

Relacionamentos: `User -[:WATCHED]-> Movie/Series` (rating de 1 a 5); `Actor -[:ACTED_IN]-> Movie/Series`; `Director -[:DIRECTED]-> Movie/Series`; `Movie/Series -[:IN_GENRE]-> Genre`.

## Tecnologias e arquivos

Neo4j Desktop 2.3.3, banco local Neo4j e Cypher 25, conforme as evidências. Não é necessário Aura, CSV ou Import.

- `criar_grafo.cypher`: script único de criação e população.
- `consultas.cypher`: consultas independentes de negócio e validação, não necessárias para criar o banco.
- `imgs/`: modelo conceitual e evidências reais.

## Execução no Neo4j Desktop

1. Inicie uma instância local (no teste: `streaming_graph_dio`).
2. Abra Query e selecione um banco vazio dedicado ao projeto (no teste: `neo4j`).
3. Abra [criar_grafo.cypher](criar_grafo.cypher), copie todo o conteúdo, cole no editor Query e clique em Run uma única vez. O Desktop executa as instruções separadas por ponto e vírgula.
4. Confira os resultados e as contagens. Não é necessário outro script de carga.

![Banco vazio e script no editor](imgs/executando%20script.png)

![Execução e totais de 44 nós e 66 relacionamentos](imgs/scripts_executados.png)

## Entendendo o script de criação

Os blocos abaixo reproduzem integralmente as instruções do script, na ordem de execução, para estudo. Não é necessário executá-los novamente se o arquivo completo já foi executado. A variável `n` representa um nó; `r`, um relacionamento. Os IDs são identificadores do projeto, não IDs internos do Neo4j. `MERGE` permite repetir a carga prevista sem duplicar os registros em execução sequencial; `SET` pode atualizar valores existentes. O script não apaga dados.

### 1. Restrição de unicidade — User

Cria uma constraint nomeada para a label `User`. `IF NOT EXISTS` evita recriar a restrição; `REQUIRE n.id IS UNIQUE` impede IDs repetidos dentro dessa label, mas não exige que a propriedade exista.

```cypher
// Streaming Knowledge Graph - DIO
// Script completo: constraints, nos e relacionamentos.
// Executar no banco selecionado no Neo4j Desktop.

CREATE CONSTRAINT user_id IF NOT EXISTS FOR (n:User) REQUIRE n.id IS UNIQUE;
```

### 2. Cadastro de User

Cadastra 3 nós iniciais com as propriedades id, name, age e city. `UNWIND` transforma a lista de mapas em linhas, `AS row` identifica cada mapa, `MERGE` encontra ou cria o nó pelo ID e `SET n += row` adiciona ou atualiza as propriedades sem apagar as demais.

```cypher
UNWIND [
  {id: 'U1', name: 'Marco', age: 35, city: 'Rio de Janeiro'},
  {id: 'U2', name: 'Ana', age: 28, city: 'São Paulo'},
  {id: 'U3', name: 'Carlos', age: 42, city: 'Curitiba'}
] AS row
MERGE (n:User {id: row.id})
SET n += row;
```

### 3. Restrição de unicidade — Movie

Cria uma constraint nomeada para a label `Movie`. `IF NOT EXISTS` evita recriar a restrição; `REQUIRE n.id IS UNIQUE` impede IDs repetidos dentro dessa label, mas não exige que a propriedade exista.

```cypher
CREATE CONSTRAINT movie_id IF NOT EXISTS FOR (n:Movie) REQUIRE n.id IS UNIQUE;
```

### 4. Cadastro de Movie

Cadastra 4 nós iniciais com as propriedades id, title, year e duration (minutos). `UNWIND` transforma a lista de mapas em linhas, `AS row` identifica cada mapa, `MERGE` encontra ou cria o nó pelo ID e `SET n += row` adiciona ou atualiza as propriedades sem apagar as demais.

```cypher
UNWIND [
  {id: 'M1', title: 'The Matrix', year: 1999, duration: 136},
  {id: 'M2', title: 'John Wick', year: 2014, duration: 101},
  {id: 'M3', title: 'Inception', year: 2010, duration: 148},
  {id: 'M4', title: 'Interstellar', year: 2014, duration: 169}
] AS row
MERGE (n:Movie {id: row.id})
SET n += row;
```

### 5. Restrição de unicidade — Series

Cria uma constraint nomeada para a label `Series`. `IF NOT EXISTS` evita recriar a restrição; `REQUIRE n.id IS UNIQUE` impede IDs repetidos dentro dessa label, mas não exige que a propriedade exista.

```cypher
CREATE CONSTRAINT series_id IF NOT EXISTS FOR (n:Series) REQUIRE n.id IS UNIQUE;
```

### 6. Cadastro de Series

Cadastra 2 nós iniciais com as propriedades id, title, year e seasons (temporadas). `UNWIND` transforma a lista de mapas em linhas, `AS row` identifica cada mapa, `MERGE` encontra ou cria o nó pelo ID e `SET n += row` adiciona ou atualiza as propriedades sem apagar as demais.

```cypher
UNWIND [
  {id: 'S1', title: 'Breaking Bad', year: 2008, seasons: 5},
  {id: 'S2', title: 'Stranger Things', year: 2016, seasons: 5}
] AS row
MERGE (n:Series {id: row.id})
SET n += row;
```

### 7. Restrição de unicidade — Genre

Cria uma constraint nomeada para a label `Genre`. `IF NOT EXISTS` evita recriar a restrição; `REQUIRE n.id IS UNIQUE` impede IDs repetidos dentro dessa label, mas não exige que a propriedade exista.

```cypher
CREATE CONSTRAINT genre_id IF NOT EXISTS FOR (n:Genre) REQUIRE n.id IS UNIQUE;
```

### 8. Cadastro de Genre

Cadastra 5 nós iniciais com as propriedades id e name. `UNWIND` transforma a lista de mapas em linhas, `AS row` identifica cada mapa, `MERGE` encontra ou cria o nó pelo ID e `SET n += row` adiciona ou atualiza as propriedades sem apagar as demais.

```cypher
UNWIND [
  {id: 'G1', name: 'Action'},
  {id: 'G2', name: 'Science Fiction'},
  {id: 'G3', name: 'Drama'},
  {id: 'G4', name: 'Crime'},
  {id: 'G5', name: 'Horror'}
] AS row
MERGE (n:Genre {id: row.id})
SET n += row;
```

### 9. Restrição de unicidade — Actor

Cria uma constraint nomeada para a label `Actor`. `IF NOT EXISTS` evita recriar a restrição; `REQUIRE n.id IS UNIQUE` impede IDs repetidos dentro dessa label, mas não exige que a propriedade exista.

```cypher
CREATE CONSTRAINT actor_id IF NOT EXISTS FOR (n:Actor) REQUIRE n.id IS UNIQUE;
```

### 10. Cadastro de Actor

Cadastra 7 nós iniciais com as propriedades id e name. `UNWIND` transforma a lista de mapas em linhas, `AS row` identifica cada mapa, `MERGE` encontra ou cria o nó pelo ID e `SET n += row` adiciona ou atualiza as propriedades sem apagar as demais.

```cypher
UNWIND [
  {id: 'A1', name: 'Keanu Reeves'},
  {id: 'A2', name: 'Laurence Fishburne'},
  {id: 'A3', name: 'Leonardo DiCaprio'},
  {id: 'A4', name: 'Matthew McConaughey'},
  {id: 'A5', name: 'Bryan Cranston'},
  {id: 'A6', name: 'Aaron Paul'},
  {id: 'A7', name: 'Millie Bobby Brown'}
] AS row
MERGE (n:Actor {id: row.id})
SET n += row;
```

### 11. Restrição de unicidade — Director

Cria uma constraint nomeada para a label `Director`. `IF NOT EXISTS` evita recriar a restrição; `REQUIRE n.id IS UNIQUE` impede IDs repetidos dentro dessa label, mas não exige que a propriedade exista.

```cypher
CREATE CONSTRAINT director_id IF NOT EXISTS FOR (n:Director) REQUIRE n.id IS UNIQUE;
```

### 12. Cadastro de Director

Cadastra 7 nós iniciais com as propriedades id e name. `UNWIND` transforma a lista de mapas em linhas, `AS row` identifica cada mapa, `MERGE` encontra ou cria o nó pelo ID e `SET n += row` adiciona ou atualiza as propriedades sem apagar as demais.

```cypher
UNWIND [
  {id: 'D1', name: 'Lana Wachowski'},
  {id: 'D2', name: 'Lilly Wachowski'},
  {id: 'D3', name: 'Chad Stahelski'},
  {id: 'D4', name: 'Christopher Nolan'},
  {id: 'D5', name: 'Vince Gilligan'},
  {id: 'D6', name: 'Matt Duffer'},
  {id: 'D7', name: 'Ross Duffer'}
] AS row
MERGE (n:Director {id: row.id})
SET n += row;
```

### 13. Histórico e avaliações — WATCHED

Localiza usuário e conteúdo pelos IDs com `MATCH`. `WHERE` limita o destino a Movie ou Series. `MERGE` cria ou reutiliza a ligação dirigida do usuário ao conteúdo; `SET r.rating` grava a nota no relacionamento, não no nó. São 9 ligações iniciais.

```cypher
UNWIND [
  {user_id: 'U1', content_id: 'M1', rating: 5},
  {user_id: 'U1', content_id: 'M2', rating: 4},
  {user_id: 'U1', content_id: 'S1', rating: 5},
  {user_id: 'U2', content_id: 'M1', rating: 4},
  {user_id: 'U2', content_id: 'M3', rating: 5},
  {user_id: 'U2', content_id: 'S2', rating: 5},
  {user_id: 'U3', content_id: 'M4', rating: 5},
  {user_id: 'U3', content_id: 'S1', rating: 4},
  {user_id: 'U3', content_id: 'M3', rating: 4}
] AS row
MATCH (a:User {id: row.user_id}), (b {id: row.content_id})
WHERE (b:Movie OR b:Series)
MERGE (a)-[r:WATCHED]->(b)
SET r.rating = row.rating;
```

### 14. Elenco — ACTED_IN

Localiza ator e conteúdo pelos IDs, filtra filmes ou séries e cria a ligação do ator ao conteúdo. São 8 ligações iniciais.

```cypher
UNWIND [
  {actor_id: 'A1', content_id: 'M1'},
  {actor_id: 'A1', content_id: 'M2'},
  {actor_id: 'A2', content_id: 'M1'},
  {actor_id: 'A3', content_id: 'M3'},
  {actor_id: 'A4', content_id: 'M4'},
  {actor_id: 'A5', content_id: 'S1'},
  {actor_id: 'A6', content_id: 'S1'},
  {actor_id: 'A7', content_id: 'S2'}
] AS row
MATCH (a:Actor {id: row.actor_id}), (b {id: row.content_id})
WHERE (b:Movie OR b:Series)
MERGE (a)-[r:ACTED_IN]->(b);
```

### 15. Direção — DIRECTED

Localiza diretor e conteúdo pelos IDs, filtra filmes ou séries e cria a ligação do diretor ao conteúdo. São 8 ligações iniciais.

```cypher
UNWIND [
  {director_id: 'D1', content_id: 'M1'},
  {director_id: 'D2', content_id: 'M1'},
  {director_id: 'D3', content_id: 'M2'},
  {director_id: 'D4', content_id: 'M3'},
  {director_id: 'D4', content_id: 'M4'},
  {director_id: 'D5', content_id: 'S1'},
  {director_id: 'D6', content_id: 'S2'},
  {director_id: 'D7', content_id: 'S2'}
] AS row
MATCH (a:Director {id: row.director_id}), (b {id: row.content_id})
WHERE (b:Movie OR b:Series)
MERGE (a)-[r:DIRECTED]->(b);
```

### 16. Gêneros — IN_GENRE

Localiza conteúdo e gênero pelos IDs. O filtro limita a origem a Movie ou Series; a seta aponta para Genre. Um conteúdo pode ter vários gêneros. São 11 ligações iniciais.

```cypher
UNWIND [
  {content_id: 'M1', genre_id: 'G1'},
  {content_id: 'M1', genre_id: 'G2'},
  {content_id: 'M2', genre_id: 'G1'},
  {content_id: 'M2', genre_id: 'G4'},
  {content_id: 'M3', genre_id: 'G2'},
  {content_id: 'M4', genre_id: 'G2'},
  {content_id: 'M4', genre_id: 'G3'},
  {content_id: 'S1', genre_id: 'G3'},
  {content_id: 'S1', genre_id: 'G4'},
  {content_id: 'S2', genre_id: 'G2'},
  {content_id: 'S2', genre_id: 'G5'}
] AS row
MATCH (a {id: row.content_id}), (b:Genre {id: row.genre_id})
WHERE (a:Movie OR a:Series)
MERGE (a)-[r:IN_GENRE]->(b);
```

## Complemento de dados adicionais

Os blocos seguintes fazem parte do mesmo arquivo de criação. Eles ampliam o catálogo e os usuários, aproveitando as restrições e os nós anteriores.

### 17. Usuários adicionais

Acrescenta sete usuários (U4 a U10), reutilizando a constraint User já criada.

```cypher
// Complemento de dados adicionais.
UNWIND [{id:'U4',name:'Julia',age:26,city:'Recife'},{id:'U5',name:'Pedro',age:31,city:'Rio de Janeiro'},{id:'U6',name:'Mariana',age:29,city:'São Paulo'},{id:'U7',name:'Lucas',age:33,city:'Curitiba'},{id:'U8',name:'Beatriz',age:24,city:'Salvador'},{id:'U9',name:'Rafael',age:40,city:'Brasília'},{id:'U10',name:'Clara',age:36,city:'Belo Horizonte'}] AS row
MERGE (n:User {id:row.id}) SET n += row;
```

### 18. Filmes adicionais

Acrescenta quatro filmes (M5 a M8), totalizando oito filmes e duas séries.

```cypher
UNWIND [{id:'M5',title:'The Dark Knight',year:2008,duration:152},{id:'M6',title:'The Prestige',year:2006,duration:130},{id:'M7',title:'Memento',year:2000,duration:113},{id:'M8',title:'Dunkirk',year:2017,duration:106}] AS row
MERGE (n:Movie {id:row.id}) SET n += row;
```

### 19. Atores adicionais

Acrescenta três atores (A8 a A10).

```cypher
UNWIND [{id:'A8',name:'Christian Bale'},{id:'A9',name:'Guy Pearce'},{id:'A10',name:'Fionn Whitehead'}] AS row
MERGE (n:Actor {id:row.id}) SET n += row;
```

### 20. Gêneros adicionais

Acrescenta Thriller e War (G6 e G7).

```cypher
UNWIND [{id:'G6',name:'Thriller'},{id:'G7',name:'War'}] AS row
MERGE (n:Genre {id:row.id}) SET n += row;
```

### 21. Avaliações adicionais

Acrescenta 14 ligações WATCHED. Cada lista interna contém ID do usuário, ID do conteúdo e nota. Os índices row[0], row[1] e row[2] acessam essas posições, começando em zero.

```cypher
UNWIND [['U4','M5',5],['U4','M1',4],['U5','M6',5],['U5','S1',4],['U6','M7',5],['U6','M3',4],['U7','M8',5],['U7','M4',4],['U8','M5',4],['U8','S2',5],['U9','M6',4],['U9','M7',5],['U10','M8',4],['U10','M2',5]] AS row
MATCH (u:User {id:row[0]}),(c {id:row[1]}) WHERE c:Movie OR c:Series
MERGE (u)-[r:WATCHED]->(c) SET r.rating=row[2];
```

### 22. Elenco adicional

Acrescenta quatro ligações ACTED_IN. Cada par contém ID do ator e ID do filme.

```cypher
UNWIND [['A8','M5'],['A8','M6'],['A9','M7'],['A10','M8']] AS row
MATCH (a:Actor {id:row[0]}),(m:Movie {id:row[1]}) MERGE (a)-[:ACTED_IN]->(m);
```

### 23. Direção adicional

Percorre quatro IDs de filmes e associa cada um ao diretor D4, Christopher Nolan, já cadastrado.

```cypher
UNWIND ['M5','M6','M7','M8'] AS id
MATCH (d:Director {id:'D4'}),(m:Movie {id:id}) MERGE (d)-[:DIRECTED]->(m);
```

### 24. Gêneros dos filmes adicionais

Acrescenta oito ligações IN_GENRE. Cada par contém ID do filme e ID do gênero.

```cypher
UNWIND [['M5','G1'],['M5','G4'],['M6','G3'],['M6','G6'],['M7','G6'],['M7','G4'],['M8','G7'],['M8','G3']] AS row
MATCH (m:Movie {id:row[0]}),(g:Genre {id:row[1]}) MERGE (m)-[:IN_GENRE]->(g);
```

## Validação e consultas de negócio

O banco criado apresentou 44 nós e 66 relacionamentos. A distribuição esperada é:

| Label | Quantidade |
|---|---:|
| User | 10 |
| Movie | 8 |
| Series | 2 |
| Genre | 7 |
| Actor | 10 |
| Director | 7 |
| **Total** | **44** |

| Relacionamento | Quantidade |
|---|---:|
| WATCHED | 23 |
| ACTED_IN | 12 |
| DIRECTED | 12 |
| IN_GENRE | 19 |
| **Total** | **66** |

Execute cada consulta abaixo separadamente em Query. Elas não alteram o banco.

### Visualizar o grafo completo

Retorna os nós e as ligações cadastradas.

```cypher
MATCH (a)-[r]->(b) RETURN a,r,b;
```

![Visualizar o grafo completo](imgs/01-visualizar%20grafo.png)

### Contagem por label

Agrupa os nós pelas labels e conta os registros.

```cypher
MATCH (n) RETURN labels(n) AS label, count(*) AS total;
```

![Contagem por label](imgs/02-contagem%20por%20label.png)

### Histórico do usuário

Retorna títulos e notas de Marco (U1).

```cypher
MATCH (u:User {id:'U1'})-[r:WATCHED]->(c) RETURN c.title, r.rating;
```

![Histórico do usuário](imgs/03-historico%20de%20usuario.png)

### Recomendação por gênero

Sugere conteúdos ainda não assistidos que compartilham gêneros com conteúdos avaliados com nota 4 ou 5. A pontuação conta gêneros distintos em comum.

```cypher
MATCH (u:User {id:'U1'})-[w:WATCHED]->(c)-[:IN_GENRE]->(g)<-[:IN_GENRE]-(rec)
WHERE w.rating >= 4 AND NOT EXISTS { MATCH (u)-[:WATCHED]->(rec) }
RETURN rec.title AS recommendation, count(DISTINCT g) AS score ORDER BY score DESC;
```

![Recomendação por gênero](imgs/04-recomendacao%20por%20genero.png)

### Quantidade de relacionamentos

Conta as ligações de cada tipo.

```cypher
MATCH ()-[r]->() RETURN type(r) AS tipo, count(*) AS total;
```

![Quantidade de relacionamentos](imgs/05-quantidade%20de%20relacionamentos%20por%20tipo.png)

### Conteúdos mais bem avaliados

Calcula a média das notas e o número de avaliações por título.

```cypher
MATCH (:User)-[r:WATCHED]->(c) RETURN c.title AS titulo, avg(r.rating) AS media, count(r) AS avaliacoes ORDER BY media DESC;
```

![Conteúdos mais bem avaliados](imgs/06-conteudos%20mais%20bem%20avaliados.png)

### Esquema do banco

Exibe o esquema de labels e tipos de relacionamentos, não os registros individuais.

```cypher
CALL db.schema.visualization();
```

![Esquema do banco](imgs/06-esquema%20do%20banco.png)

### Elenco e direção

Agrupa nomes distintos de atores e diretores por título; exige ambos os relacionamentos.

```cypher
MATCH (a:Actor)-[:ACTED_IN]->(c)<-[:DIRECTED]-(d:Director) RETURN c.title AS titulo, collect(DISTINCT a.name) AS elenco, collect(DISTINCT d.name) AS direcao;
```

### Constraints

Lista as seis restrições de unicidade esperadas.

```cypher
SHOW CONSTRAINTS;
```

![Verificação visual do esquema](imgs/verificacao.png)

## Decisões e dificuldades

A carga foi realizada diretamente por Cypher, sem importação CSV. Na primeira tentativa de verificar o esquema, duas consultas foram copiadas juntas com a palavra portuguesa `e` entre elas, causando erro de sintaxe. A solução foi executar `CALL db.schema.visualization();` e `MATCH (a)-[r]->(b) RETURN a,r,b;` separadamente. A carga não foi afetada.

## Dados e limitações

Usuários e avaliações fictícios. Filmes, séries, elenco, direção e gêneros são exemplos didáticos parciais. A recomendação é baseada em relacionamentos e não constitui um modelo de IA. As imagens são evidências fornecidas da execução local; as consultas reproduzidas nesta documentação podem ter diferenças de aliases ou formatação em relação às capturas.
