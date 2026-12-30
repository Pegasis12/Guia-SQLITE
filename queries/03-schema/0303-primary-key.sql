-- 0303 - PRIMARY KEY
DROP TABLE IF EXISTS "cursos3";

-- chave primária: identifica cada linha, não repete e não fica nula
CREATE TABLE "cursos3" (
  "id" INTEGER PRIMARY KEY,
  "nome" TEXT,
  "preco" INTEGER
) STRICT;

-- não passei o id: ele é gerado sozinho (maior id da tabela + 1)
INSERT INTO "cursos3" ("nome", "preco") VALUES ('HTML', 200);
INSERT INTO "cursos3" ("nome", "preco") VALUES ('HTML', 200);

SELECT * FROM "cursos3"; -- ids 1 e 2
