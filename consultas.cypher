// Visualizar o grafo completo
MATCH (a)-[r]->(b) RETURN a,r,b;

// Contagem por label
MATCH (n) RETURN labels(n) AS label, count(*) AS total;

// Histórico do usuário
MATCH (u:User {id:'U1'})-[r:WATCHED]->(c) RETURN c.title, r.rating;

// Recomendação por gênero
MATCH (u:User {id:'U1'})-[w:WATCHED]->(c)-[:IN_GENRE]->(g)<-[:IN_GENRE]-(rec)
WHERE w.rating >= 4 AND NOT EXISTS { MATCH (u)-[:WATCHED]->(rec) }
RETURN rec.title AS recommendation, count(DISTINCT g) AS score ORDER BY score DESC;

// Quantidade de relacionamentos
MATCH ()-[r]->() RETURN type(r) AS tipo, count(*) AS total;

// Conteúdos mais bem avaliados
MATCH (:User)-[r:WATCHED]->(c) RETURN c.title AS titulo, avg(r.rating) AS media, count(r) AS avaliacoes ORDER BY media DESC;

// Esquema do banco
CALL db.schema.visualization();

// Elenco e direção
MATCH (a:Actor)-[:ACTED_IN]->(c)<-[:DIRECTED]-(d:Director) RETURN c.title AS titulo, collect(DISTINCT a.name) AS elenco, collect(DISTINCT d.name) AS direcao;

// Constraints
SHOW CONSTRAINTS;
