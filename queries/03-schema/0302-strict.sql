-- 0302 - STRICT
DROP TABLE IF EXISTS "cursos2";

-- no modo STRICT o tipo da coluna passa a valer de verdade
CREATE TABLE "cursos2" (
  "id" INTEGER,
  "nome" TEXT,
  "preco" INTEGER
) STRICT;

-- funciona: '1' pode virar o número 1 sem perder nada
INSERT INTO "cursos2" ("id", "nome", "preco") VALUES ('1', 'PABLO', 200);

-- ERRO: 'a' não tem como virar número
-- cannot store TEXT value in INTEGER column cursos2.id
-- INSERT INTO "cursos2" ("id", "nome", "preco") VALUES ('a', 'PABLO', 200);

SELECT * FROM "cursos2";
