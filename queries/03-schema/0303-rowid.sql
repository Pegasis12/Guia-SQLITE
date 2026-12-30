-- 0303 - ROWID
-- Depende de: 0303-primary-key.sql
DROP TABLE IF EXISTS "aulas";

-- toda tabela tem uma coluna escondida chamada rowid (menos as WITHOUT ROWID)
CREATE TABLE "aulas" (
  "curso_id" INTEGER,
  "nome" TEXT
);

INSERT INTO "aulas" ("curso_id", "nome") VALUES (1, 'Fundamentos do HTML');
INSERT INTO "aulas" ("curso_id", "nome") VALUES (1, 'Fundamentos do CSS');

-- o * não mostra o rowid, tem que pedir pelo nome
SELECT "rowid", * FROM "aulas";

-- com INTEGER PRIMARY KEY, o id É o rowid (apelido); com INT PRIMARY KEY não
SELECT "rowid", * FROM "cursos3";
