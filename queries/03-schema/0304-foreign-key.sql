-- 0304 - FOREIGN KEY

-- 1 = ligado, 0 = desligado. Vale por conexão, então confira sempre
PRAGMA foreign_keys = ON;
PRAGMA foreign_keys;

-- a dependente (aulas2) sai primeiro, depois a referenciada (cursos4)
DROP TABLE IF EXISTS "aulas2";
DROP TABLE IF EXISTS "cursos4";

CREATE TABLE "cursos4" (
  "id" INTEGER PRIMARY KEY,
  "nome" TEXT
) STRICT;

-- ---------- 1) sem CASCADE ----------
CREATE TABLE "aulas2" (
  "id" INTEGER PRIMARY KEY,
  "curso_id" INTEGER,
  "nome" TEXT,
  FOREIGN KEY ("curso_id") REFERENCES "cursos4" ("id")
) STRICT;

-- ERRO: o curso 1 ainda não existe
-- FOREIGN KEY constraint failed
-- INSERT INTO "aulas2" ("curso_id", "nome") VALUES (1, 'Fundamentos do HTML');

INSERT INTO "cursos4" ("nome") VALUES ('HTML');
INSERT INTO "aulas2" ("curso_id", "nome") VALUES (1, 'Fundamentos do HTML');

-- ERRO: o curso tem aula ligada a ele
-- FOREIGN KEY constraint failed
-- DELETE FROM "cursos4" WHERE "id" = 1;

-- ---------- 2) com CASCADE ----------
DROP TABLE "aulas2";

CREATE TABLE "aulas2" (
  "id" INTEGER PRIMARY KEY,
  "curso_id" INTEGER,
  "nome" TEXT,
  FOREIGN KEY ("curso_id") REFERENCES "cursos4" ("id") ON DELETE CASCADE ON UPDATE CASCADE
) STRICT;

INSERT INTO "aulas2" ("curso_id", "nome") VALUES (1, 'Fundamentos do HTML');

-- ON UPDATE CASCADE: mudou o id do curso, o curso_id da aula muda junto
UPDATE "cursos4" SET "id" = 2 WHERE "id" = 1;
SELECT * FROM "aulas2"; -- curso_id = 2

-- ON DELETE CASCADE: deletou o curso, as aulas dele vão junto
DELETE FROM "cursos4" WHERE "id" = 2;
SELECT * FROM "aulas2"; -- vazia
