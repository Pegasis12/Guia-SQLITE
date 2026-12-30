-- 0203 - DELETE
-- Depende de: 0202-insert.sql

-- deleta só as linhas que batem com a condição
DELETE FROM "cursos" WHERE "id" = 1;

-- PEGADINHA: não deleta nada e não dá erro!
-- 'nome' com aspas simples é o texto "nome", não a coluna
DELETE FROM "cursos" WHERE 'nome' = 'CSS';

-- agora sim, "nome" com aspas duplas é a coluna
DELETE FROM "cursos" WHERE "nome" = 'CSS';

SELECT * FROM "cursos";

-- sem WHERE deleta TODAS as linhas (a tabela continua existindo)
DELETE FROM "cursos";

-- devolve os dados pra usar nas próximas aulas
INSERT INTO
  "cursos" ("id", "nome", "aulas")
VALUES
  (1, 'HTML', 10),
  (2, 'CSS', 12),
  (3, 'JavaScript', 120);
