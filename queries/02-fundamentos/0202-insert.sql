-- 0202 - INSERT
-- Depende de: 0201-create-table.sql

-- seleciona e retorna tudo da tabela
SELECT * FROM cursos;

-- insere vários registros de uma vez
-- se executar mais de uma vez, duplica: ainda não tem regra pro id ser único
INSERT INTO
  "cursos" ("id", "nome", "aulas")
VALUES
  (1, 'HTML', 10),
  (2, 'CSS', 12),
  (3, 'JavaScript', 120);

-- ERRO: o id é NOT NULL, então não pode ficar de fora
-- NOT NULL constraint failed: cursos.id
-- INSERT INTO cursos (nome, aulas) VALUES ('CSS', 12);

-- ERRO: insert é palavra-chave, por isso é boa prática usar "" nos identificadores
-- near "insert": syntax error
-- CREATE TABLE insert (id);

-- aspas simples = texto | aspas duplas = nome de tabela/coluna | número vai sem aspas
SELECT * FROM "cursos";
