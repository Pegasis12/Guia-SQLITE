-- 0308 - EXERCÍCIO: modelagem de uma plataforma de cursos
-- Objetivo: criar as tabelas a partir dos JSONs da aula, com tipos, chaves e restrições.
PRAGMA foreign_keys = ON;

-- as dependentes saem primeiro
DROP TABLE IF EXISTS "certificates";
DROP TABLE IF EXISTS "lessons_completed";
DROP TABLE IF EXISTS "lessons";
DROP TABLE IF EXISTS "courses";
DROP TABLE IF EXISTS "users";

CREATE TABLE "users" (
  "id" INTEGER PRIMARY KEY,
  "name" TEXT NOT NULL,
  "password" TEXT NOT NULL,
  "email" TEXT COLLATE NOCASE UNIQUE NOT NULL,
  "created" TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
) STRICT;

CREATE TABLE "courses" (
  "id" INTEGER PRIMARY KEY,
  "slug" TEXT COLLATE NOCASE UNIQUE NOT NULL,
  "title" TEXT NOT NULL,
  "description" TEXT,
  "aulas" INTEGER NOT NULL,
  "horas" INTEGER NOT NULL,
  "created" TEXT DEFAULT CURRENT_TIMESTAMP
) STRICT;

-- o slug da aula só não pode repetir dentro do mesmo curso
CREATE TABLE "lessons" (
  "id" INTEGER PRIMARY KEY,
  "course_id" INTEGER NOT NULL,
  "slug" TEXT COLLATE NOCASE NOT NULL,
  "title" TEXT NOT NULL,
  "materia" TEXT NOT NULL,
  "materia_slug" TEXT COLLATE NOCASE NOT NULL,
  "seconds" INTEGER NOT NULL,
  "video" TEXT NOT NULL,
  "description" TEXT,
  "lesson_order" INTEGER NOT NULL,
  "free" INTEGER NOT NULL DEFAULT 0 CHECK ("free" IN (0,1)),
  "created" TEXT DEFAULT CURRENT_TIMESTAMP,
  UNIQUE ("course_id", "slug"),
  FOREIGN KEY ("course_id") REFERENCES "courses" ("id")
) STRICT;

-- chave primária composta: cada usuário conclui a mesma aula uma vez só
CREATE TABLE "lessons_completed" (
  "user_id" INTEGER NOT NULL,
  "course_id" INTEGER NOT NULL,
  "lesson_id" INTEGER NOT NULL,
  "completed" TEXT DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY ("user_id", "course_id", "lesson_id"),
  FOREIGN KEY ("user_id") REFERENCES "users" ("id") ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY ("course_id") REFERENCES "courses" ("id"),
  FOREIGN KEY ("lesson_id") REFERENCES "lessons" ("id")
) STRICT;

-- id em TEXT não é gerado sozinho, precisa ser informado
CREATE TABLE "certificates" (
  "id" TEXT NOT NULL PRIMARY KEY,
  "user_id" INTEGER NOT NULL,
  "course_id" INTEGER NOT NULL,
  "completed" TEXT DEFAULT CURRENT_TIMESTAMP,
  UNIQUE ("user_id", "course_id"),
  FOREIGN KEY ("user_id") REFERENCES "users" ("id") ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY ("course_id") REFERENCES "courses" ("id")
) STRICT;

-- senha em texto puro só porque é exercício: em um sistema real, guardar o hash
INSERT INTO "users" ("name", "password", "email") VALUES ('Pablo', 'senha-de-teste', 'pablo@email.com');

INSERT INTO
  "courses" ("slug", "title", "description", "aulas", "horas")
VALUES
  ('aprenda-html', 'Aprendendo HTML', 'Ótimo curso de HTML', 30, 20);

INSERT INTO
  "lessons" ("course_id", "slug", "title", "materia", "materia_slug", "seconds", "video", "description", "lesson_order", "free")
VALUES
  (1, 'fundamentos-html', 'Fundamentos HTML', 'Fundamentos HTML', 'fundamentos-html', 5000, 'fundamentoshtml.mp4', 'Top de linha', 3, 1);

INSERT INTO "lessons_completed" ("user_id", "course_id", "lesson_id") VALUES (1, 1, 1);
INSERT INTO "certificates" ("id", "user_id", "course_id") VALUES ('fkjshuikeh', 1, 1);

-- ERRO: esse usuário já concluiu essa aula
-- UNIQUE constraint failed: lessons_completed.user_id, lessons_completed.course_id, lessons_completed.lesson_id
-- INSERT INTO "lessons_completed" ("user_id", "course_id", "lesson_id") VALUES (1, 1, 1);

SELECT * FROM "users";
SELECT * FROM "courses";
SELECT * FROM "lessons";
SELECT * FROM "lessons_completed";
SELECT * FROM "certificates";

-- CASCADE: apagar o usuário leva junto as aulas concluídas e os certificados dele
-- DELETE FROM "users" WHERE "id" = 1;
