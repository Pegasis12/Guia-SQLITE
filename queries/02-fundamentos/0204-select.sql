-- 0204 - SELECT
-- Depende de: 0202-insert.sql

-- * traz todas as colunas
SELECT * FROM "cursos";

-- ou só as colunas que passarmos
SELECT "id", "nome" FROM "cursos";

-- LIMIT limita o número de linhas
SELECT "id", "nome" FROM "cursos" LIMIT 1;
SELECT * FROM "cursos" LIMIT 2;

-- WHERE filtra as linhas com base em uma condição
-- a busca de texto com = é case sensitive: 'javascript' não encontraria nada
SELECT "id", "nome" FROM "cursos" WHERE "id" = 3;
SELECT "id", "nome" FROM "cursos" WHERE "nome" = 'JavaScript';
SELECT "id", "nome" FROM "cursos" WHERE "id" > 1;
SELECT "id", "nome" FROM "cursos" WHERE "id" >= 1;

-- AND: todas as condições precisam ser verdadeiras
SELECT * FROM "cursos" WHERE "id" = 2 AND "aulas" > 10; -- 1 linha
SELECT * FROM "cursos" WHERE "id" = 2 AND "aulas" > 15; -- nenhuma linha

-- OR: basta uma ser verdadeira
SELECT * FROM "cursos" WHERE "id" = 2 OR "aulas" > 10; -- 2 linhas
