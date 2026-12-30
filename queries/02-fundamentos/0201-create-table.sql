-- 0201 - CREATE TABLE
DROP TABLE IF EXISTS cursos;

-- cria uma tabela só com os nomes das colunas, sem tipo
CREATE TABLE cursos (id, nome, aulas);

-- deleta a tabela inteira (estrutura + dados)
DROP TABLE cursos;

-- cria a tabela definindo o tipo e se a coluna pode ou não ser nula
CREATE TABLE cursos (
  id INTEGER NOT NULL,
  nome TEXT NOT NULL,
  aulas INTEGER
);

-- retorna as informações das colunas da tabela
PRAGMA TABLE_INFO('cursos');
