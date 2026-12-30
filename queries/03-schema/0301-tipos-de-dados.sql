-- 0301 - TIPOS DE DADOS
DROP TABLE IF EXISTS "produtos2";

-- sem STRICT, o SQLite aceita nomes de tipo de outros bancos (VARCHAR, DATETIME...)
-- e usa eles só pra decidir a afinidade da coluna
CREATE TABLE "produtos2" (
  "id" INT,
  "descontinuado" TINYINT,
  "nome" VARCHAR(100),
  "preco" DECIMAL(10, 2),
  "descricao" TEXT,
  "data_criacao" DATETIME
);

INSERT INTO
  "produtos2" ("id", "descontinuado", "nome", "preco", "descricao", "data_criacao")
VALUES
  (1, 0, 'Notebook', 200.5, null, '26/12/2026');

-- tipos trocados de propósito: ele converte conforme a afinidade
INSERT INTO
  "produtos2" ("id", "descontinuado", "nome", "preco", "descricao", "data_criacao")
VALUES
  ('1', '0', 999, '200.50', 100, 2049);

SELECT * FROM "produtos2";

-- typeof mostra o tipo que realmente foi armazenado em cada valor
SELECT
  "id", typeof("descontinuado"), typeof("nome"), typeof("preco"), typeof("descricao"), typeof("data_criacao")
FROM
  "produtos2";
