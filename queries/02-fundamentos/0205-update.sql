-- 0205 - UPDATE
-- Depende de: 0202-insert.sql

SELECT * FROM "cursos";

-- atualiza nome e aulas somente do curso com id 1
-- sem o WHERE, atualizaria a tabela inteira
UPDATE "cursos" SET "nome" = 'HTML e CSS', "aulas" = 20 WHERE "id" = 1;

SELECT * FROM "cursos";
