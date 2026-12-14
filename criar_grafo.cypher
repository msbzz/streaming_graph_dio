// Restrição de unicidade — User
// Cria uma constraint nomeada para a label `User`. `IF NOT EXISTS` evita recriar a restrição; `REQUIRE n.id IS UNIQUE` impede IDs repetidos dentro dessa label, mas não exige que a propriedade exista.
// Streaming Knowledge Graph - DIO
// Script completo: constraints, nos e relacionamentos.
// Executar no banco selecionado no Neo4j Desktop.

CREATE CONSTRAINT user_id IF NOT EXISTS FOR (n:User) REQUIRE n.id IS UNIQUE;

// Cadastro de User
// Cadastra 3 nós iniciais com as propriedades id, name, age e city. `UNWIND` transforma a lista de mapas em linhas, `AS row` identifica cada mapa, `MERGE` encontra ou cria o nó pelo ID e `SET n += row` adiciona ou atualiza as propriedades sem apagar as demais.
UNWIND [
  {id: 'U1', name: 'Marco', age: 35, city: 'Rio de Janeiro'},
  {id: 'U2', name: 'Ana', age: 28, city: 'São Paulo'},
  {id: 'U3', name: 'Carlos', age: 42, city: 'Curitiba'}
] AS row
MERGE (n:User {id: row.id})
SET n += row;

// Restrição de unicidade — Movie
// Cria uma constraint nomeada para a label `Movie`. `IF NOT EXISTS` evita recriar a restrição; `REQUIRE n.id IS UNIQUE` impede IDs repetidos dentro dessa label, mas não exige que a propriedade exista.
CREATE CONSTRAINT movie_id IF NOT EXISTS FOR (n:Movie) REQUIRE n.id IS UNIQUE;

// Cadastro de Movie
// Cadastra 4 nós iniciais com as propriedades id, title, year e duration (minutos). `UNWIND` transforma a lista de mapas em linhas, `AS row` identifica cada mapa, `MERGE` encontra ou cria o nó pelo ID e `SET n += row` adiciona ou atualiza as propriedades sem apagar as demais.
UNWIND [
  {id: 'M1', title: 'The Matrix', year: 1999, duration: 136},
  {id: 'M2', title: 'John Wick', year: 2014, duration: 101},
  {id: 'M3', title: 'Inception', year: 2010, duration: 148},
  {id: 'M4', title: 'Interstellar', year: 2014, duration: 169}
] AS row
MERGE (n:Movie {id: row.id})
SET n += row;

// Restrição de unicidade — Series
// Cria uma constraint nomeada para a label `Series`. `IF NOT EXISTS` evita recriar a restrição; `REQUIRE n.id IS UNIQUE` impede IDs repetidos dentro dessa label, mas não exige que a propriedade exista.
CREATE CONSTRAINT series_id IF NOT EXISTS FOR (n:Series) REQUIRE n.id IS UNIQUE;

// Cadastro de Series
// Cadastra 2 nós iniciais com as propriedades id, title, year e seasons (temporadas). `UNWIND` transforma a lista de mapas em linhas, `AS row` identifica cada mapa, `MERGE` encontra ou cria o nó pelo ID e `SET n += row` adiciona ou atualiza as propriedades sem apagar as demais.
UNWIND [
  {id: 'S1', title: 'Breaking Bad', year: 2008, seasons: 5},
  {id: 'S2', title: 'Stranger Things', year: 2016, seasons: 5}
] AS row
MERGE (n:Series {id: row.id})
SET n += row;

// Restrição de unicidade — Genre
// Cria uma constraint nomeada para a label `Genre`. `IF NOT EXISTS` evita recriar a restrição; `REQUIRE n.id IS UNIQUE` impede IDs repetidos dentro dessa label, mas não exige que a propriedade exista.
CREATE CONSTRAINT genre_id IF NOT EXISTS FOR (n:Genre) REQUIRE n.id IS UNIQUE;

// Cadastro de Genre
// Cadastra 5 nós iniciais com as propriedades id e name. `UNWIND` transforma a lista de mapas em linhas, `AS row` identifica cada mapa, `MERGE` encontra ou cria o nó pelo ID e `SET n += row` adiciona ou atualiza as propriedades sem apagar as demais.
UNWIND [
  {id: 'G1', name: 'Action'},
  {id: 'G2', name: 'Science Fiction'},
  {id: 'G3', name: 'Drama'},
  {id: 'G4', name: 'Crime'},
  {id: 'G5', name: 'Horror'}
] AS row
MERGE (n:Genre {id: row.id})
SET n += row;

// Restrição de unicidade — Actor
// Cria uma constraint nomeada para a label `Actor`. `IF NOT EXISTS` evita recriar a restrição; `REQUIRE n.id IS UNIQUE` impede IDs repetidos dentro dessa label, mas não exige que a propriedade exista.
CREATE CONSTRAINT actor_id IF NOT EXISTS FOR (n:Actor) REQUIRE n.id IS UNIQUE;

// Cadastro de Actor
// Cadastra 7 nós iniciais com as propriedades id e name. `UNWIND` transforma a lista de mapas em linhas, `AS row` identifica cada mapa, `MERGE` encontra ou cria o nó pelo ID e `SET n += row` adiciona ou atualiza as propriedades sem apagar as demais.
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

// Restrição de unicidade — Director
// Cria uma constraint nomeada para a label `Director`. `IF NOT EXISTS` evita recriar a restrição; `REQUIRE n.id IS UNIQUE` impede IDs repetidos dentro dessa label, mas não exige que a propriedade exista.
CREATE CONSTRAINT director_id IF NOT EXISTS FOR (n:Director) REQUIRE n.id IS UNIQUE;

// Cadastro de Director
// Cadastra 7 nós iniciais com as propriedades id e name. `UNWIND` transforma a lista de mapas em linhas, `AS row` identifica cada mapa, `MERGE` encontra ou cria o nó pelo ID e `SET n += row` adiciona ou atualiza as propriedades sem apagar as demais.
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

// Histórico e avaliações — WATCHED
// Localiza usuário e conteúdo pelos IDs com `MATCH`. `WHERE` limita o destino a Movie ou Series. `MERGE` cria ou reutiliza a ligação dirigida do usuário ao conteúdo; `SET r.rating` grava a nota no relacionamento, não no nó. São 9 ligações iniciais.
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

// Elenco — ACTED_IN
// Localiza ator e conteúdo pelos IDs, filtra filmes ou séries e cria a ligação do ator ao conteúdo. São 8 ligações iniciais.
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

// Direção — DIRECTED
// Localiza diretor e conteúdo pelos IDs, filtra filmes ou séries e cria a ligação do diretor ao conteúdo. São 8 ligações iniciais.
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

// Gêneros — IN_GENRE
// Localiza conteúdo e gênero pelos IDs. O filtro limita a origem a Movie ou Series; a seta aponta para Genre. Um conteúdo pode ter vários gêneros. São 11 ligações iniciais.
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

// Usuários adicionais
// Acrescenta sete usuários (U4 a U10), reutilizando a constraint User já criada.
// Complemento de dados adicionais.
UNWIND [{id:'U4',name:'Julia',age:26,city:'Recife'},{id:'U5',name:'Pedro',age:31,city:'Rio de Janeiro'},{id:'U6',name:'Mariana',age:29,city:'São Paulo'},{id:'U7',name:'Lucas',age:33,city:'Curitiba'},{id:'U8',name:'Beatriz',age:24,city:'Salvador'},{id:'U9',name:'Rafael',age:40,city:'Brasília'},{id:'U10',name:'Clara',age:36,city:'Belo Horizonte'}] AS row
MERGE (n:User {id:row.id}) SET n += row;

// Filmes adicionais
// Acrescenta quatro filmes (M5 a M8), totalizando oito filmes e duas séries.
UNWIND [{id:'M5',title:'The Dark Knight',year:2008,duration:152},{id:'M6',title:'The Prestige',year:2006,duration:130},{id:'M7',title:'Memento',year:2000,duration:113},{id:'M8',title:'Dunkirk',year:2017,duration:106}] AS row
MERGE (n:Movie {id:row.id}) SET n += row;

// Atores adicionais
// Acrescenta três atores (A8 a A10).
UNWIND [{id:'A8',name:'Christian Bale'},{id:'A9',name:'Guy Pearce'},{id:'A10',name:'Fionn Whitehead'}] AS row
MERGE (n:Actor {id:row.id}) SET n += row;

// Gêneros adicionais
// Acrescenta Thriller e War (G6 e G7).
UNWIND [{id:'G6',name:'Thriller'},{id:'G7',name:'War'}] AS row
MERGE (n:Genre {id:row.id}) SET n += row;

// Avaliações adicionais
// Acrescenta 14 ligações WATCHED. Cada lista interna contém ID do usuário, ID do conteúdo e nota. Os índices row[0], row[1] e row[2] acessam essas posições, começando em zero.
UNWIND [['U4','M5',5],['U4','M1',4],['U5','M6',5],['U5','S1',4],['U6','M7',5],['U6','M3',4],['U7','M8',5],['U7','M4',4],['U8','M5',4],['U8','S2',5],['U9','M6',4],['U9','M7',5],['U10','M8',4],['U10','M2',5]] AS row
MATCH (u:User {id:row[0]}),(c {id:row[1]}) WHERE c:Movie OR c:Series
MERGE (u)-[r:WATCHED]->(c) SET r.rating=row[2];

// Elenco adicional
// Acrescenta quatro ligações ACTED_IN. Cada par contém ID do ator e ID do filme.
UNWIND [['A8','M5'],['A8','M6'],['A9','M7'],['A10','M8']] AS row
MATCH (a:Actor {id:row[0]}),(m:Movie {id:row[1]}) MERGE (a)-[:ACTED_IN]->(m);

// Direção adicional
// Percorre quatro IDs de filmes e associa cada um ao diretor D4, Christopher Nolan, já cadastrado.
UNWIND ['M5','M6','M7','M8'] AS id
MATCH (d:Director {id:'D4'}),(m:Movie {id:id}) MERGE (d)-[:DIRECTED]->(m);

// Gêneros dos filmes adicionais
// Acrescenta oito ligações IN_GENRE. Cada par contém ID do filme e ID do gênero.
UNWIND [['M5','G1'],['M5','G4'],['M6','G3'],['M6','G6'],['M7','G6'],['M7','G4'],['M8','G7'],['M8','G3']] AS row
MATCH (m:Movie {id:row[0]}),(g:Genre {id:row[1]}) MERGE (m)-[:IN_GENRE]->(g);
