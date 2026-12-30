-- 0305 - RESTRIÇÕES (constraints)
DROP TABLE IF EXISTS "usuarios2";
DROP TABLE IF EXISTS "certificados";

-- NOT NULL -> não aceita nulo
-- UNIQUE   -> não repete
-- COLLATE  -> como o texto é comparado (NOCASE ignora maiúscula/minúscula)
-- DEFAULT  -> valor usado quando não passo nada (todo usuário nasce 'usuario', não admin)
-- CHECK    -> condição que o valor precisa cumprir
CREATE TABLE "usuarios2" (
  "id" INTEGER PRIMARY KEY,
  "email" TEXT NOT NULL COLLATE NOCASE UNIQUE,
  "nome" TEXT NOT NULL,
  "tipo" TEXT NOT NULL DEFAULT 'usuario' CHECK ("tipo" IN ('usuario', 'admin')),
  "vitalicio" INTEGER NOT NULL DEFAULT 0 CHECK ("vitalicio" IN (0, 1)),
  "criado" TEXT DEFAULT CURRENT_TIMESTAMP
) STRICT;

-- tipo, vitalicio e criado são preenchidos pelo DEFAULT
INSERT INTO "usuarios2" ("nome", "email") VALUES ('Pablo', 'pablo@email.com');

-- passando o valor, o DEFAULT é ignorado
INSERT INTO "usuarios2" ("nome", "email", "tipo") VALUES ('Pablo ADM', 'pablo@admin.com', 'admin');
INSERT INTO "usuarios2" ("nome", "email", "tipo", "vitalicio") VALUES ('Pablo Teste', 'pablo@teste.com', 'admin', 1);

-- ERRO (UNIQUE + NOCASE): Pablo@ e pablo@ são o mesmo e-mail
-- UNIQUE constraint failed: usuarios2.email
-- INSERT INTO "usuarios2" ("nome", "email") VALUES ('Pablo', 'Pablo@email.com');

-- ERRO (CHECK): tipo só aceita usuario ou admin
-- CHECK constraint failed: tipo
-- INSERT INTO "usuarios2" ("nome", "email", "tipo") VALUES ('Pablo', 'outro@teste.com', 'qualquer');

-- ERRO (CHECK): vitalicio só aceita 0 ou 1
-- CHECK constraint failed: vitalicio
-- INSERT INTO "usuarios2" ("nome", "email", "vitalicio") VALUES ('Pablo', 'outro@teste.com', 2);

SELECT * FROM "usuarios2";

-- UNIQUE composta: o que não pode repetir é o PAR usuário + curso
CREATE TABLE "certificados" (
  "id" INTEGER PRIMARY KEY,
  "usuario_id" INTEGER NOT NULL,
  "curso_id" INTEGER NOT NULL,
  UNIQUE ("usuario_id", "curso_id")
) STRICT;

INSERT INTO "certificados" ("usuario_id", "curso_id") VALUES (1, 1);
INSERT INTO "certificados" ("usuario_id", "curso_id") VALUES (2, 1); -- ok: mesmo curso, outro usuário
INSERT INTO "certificados" ("usuario_id", "curso_id") VALUES (1, 2); -- ok: mesmo usuário, outro curso

-- ERRO: esse par já existe
-- UNIQUE constraint failed: certificados.usuario_id, certificados.curso_id
-- INSERT INTO "certificados" ("usuario_id", "curso_id") VALUES (1, 1);

SELECT * FROM "certificados";
