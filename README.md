# Guia SQLite

Guia de estudo de SQLite, do primeiro `CREATE TABLE` à modelagem de um banco completo. Cada assunto tem uma explicação curta aqui e um arquivo `.sql` para rodar e testar.

A ordem e a numeração seguem o curso [Banco de Dados SQLite](https://www.origamid.com/slide/banco-de-dados-sqlite/), da Origamid. Este guia não é o material oficial, que está no link.

## Conteúdo

| Aula | Assunto | Query |
|---|---|---|
| 0102 | Primeiro teste | [0102-primeiro-teste.sql](queries/01-introducao/0102-primeiro-teste.sql) |
| 0201 | [Create Table](#create-table) | [0201-create-table.sql](queries/02-fundamentos/0201-create-table.sql) |
| 0202 | [Insert](#insert) | [0202-insert.sql](queries/02-fundamentos/0202-insert.sql) |
| 0203 | [Delete](#delete) | [0203-delete.sql](queries/02-fundamentos/0203-delete.sql) |
| 0204 | [Select](#select) | [0204-select.sql](queries/02-fundamentos/0204-select.sql) |
| 0205 | [Update](#update) | [0205-update.sql](queries/02-fundamentos/0205-update.sql) |
| 0206 | [Exercício: loja](#exercício-loja) | [0206-exercicio-loja.sql](queries/02-fundamentos/0206-exercicio-loja.sql) |
| 0301 | [Tipos de dados](#tipos-de-dados) | [0301-tipos-de-dados.sql](queries/03-schema/0301-tipos-de-dados.sql) |
| 0302 | [Strict](#strict) | [0302-strict.sql](queries/03-schema/0302-strict.sql) |
| 0303 | [Primary Key](#primary-key) | [0303-primary-key.sql](queries/03-schema/0303-primary-key.sql) |
| 0303 | [Rowid](#rowid) | [0303-rowid.sql](queries/03-schema/0303-rowid.sql) |
| 0304 | [Foreign Key](#foreign-key) | [0304-foreign-key.sql](queries/03-schema/0304-foreign-key.sql) |
| 0305 | [Restrições](#restrições) | [0305-restricoes.sql](queries/03-schema/0305-restricoes.sql) |
| 0306 | [Modelagem de dados](#modelagem-de-dados) | só teoria |
| 0307 | [Normalização](#normalização) | só teoria |
| 0308 | [Exercício: plataforma de cursos](#exercício-plataforma-de-cursos) | [0308-modelagem-exercicio.sql](queries/03-schema/0308-modelagem-exercicio.sql) |

**Em breve:** select avançado (0401), performance, transactions, JSON e o projeto LMS.

## Como rodar

1. Crie um banco vazio, por exemplo `db/db.sqlite`, e abra no [Beekeeper Studio](https://www.beekeeperstudio.io/) (ou outro cliente SQLite).
2. Rode os arquivos na ordem. Quando um depende de outro, está escrito no topo.

- Os arquivos que criam tabelas começam com `DROP TABLE IF EXISTS`, então dá pra rodar de novo do zero. **Isso apaga os dados daquela tabela.**
- Comandos que dão erro de propósito estão comentados, com a mensagem do SQLite em cima. Descomente para ver o erro.
- As tabelas `STRICT` precisam do SQLite 3.37 ou mais novo.

---

## Fundamentos

### Create Table

`CREATE TABLE` cria a tabela e suas colunas. Cada coluna pode ter um tipo e restrições.

```sql
CREATE TABLE cursos (
  id INTEGER NOT NULL,
  nome TEXT NOT NULL,
  aulas INTEGER
);
```

| Comando | O que faz |
|---|---|
| `DROP TABLE cursos;` | apaga a tabela inteira, estrutura e dados |
| `PRAGMA TABLE_INFO('cursos');` | mostra as colunas, os tipos e quais são `NOT NULL` |

Todo comando termina com `;`.

### Insert

Os valores seguem a mesma ordem das colunas. Dá para inserir várias linhas de uma vez:

```sql
INSERT INTO
  "cursos" ("id", "nome", "aulas")
VALUES
  (1, 'HTML', 10),
  (2, 'CSS', 12);
```

- Coluna `NOT NULL` que fica de fora dá erro: `NOT NULL constraint failed: cursos.id`.
- Sem uma regra de unicidade, rodar o mesmo `INSERT` duas vezes duplica as linhas.

**Aspas**

| Escrita | Significado |
|---|---|
| `'HTML'` | texto |
| `"nome"` | nome de tabela ou coluna |
| `10` | número |

As aspas duplas são opcionais, mas evitam conflito com palavras-chave: `CREATE TABLE insert (id);` dá erro de sintaxe.

### Delete

```sql
DELETE FROM "cursos" WHERE "id" = 1; -- só essa linha
DELETE FROM "cursos";                -- todas as linhas
```

`DELETE` apaga linhas e a tabela continua existindo. `DROP TABLE` apaga a tabela.

> **Pegadinha:** `DELETE FROM "cursos" WHERE 'nome' = 'PHP';` não apaga nada e não dá erro. Com aspas simples, ele compara o texto `nome` com o texto `PHP`, o que é sempre falso. O certo é `"nome"`.

### Select

```sql
SELECT * FROM "cursos";                             -- todas as colunas
SELECT "id", "nome" FROM "cursos";                  -- só algumas
SELECT * FROM "cursos" LIMIT 2;                     -- no máximo 2 linhas
SELECT * FROM "cursos" WHERE "nome" = 'JavaScript'; -- com filtro
```

Operadores de comparação: `=`, `!=`, `>`, `<`, `>=`, `<=`.

Por padrão, `=` diferencia maiúsculas de minúsculas em textos: `'javascript'` não encontra `'JavaScript'`.

Para combinar condições, com os cursos HTML (10 aulas), CSS (12) e JavaScript (120):

| Condição | Regra | Retorna |
|---|---|---|
| `"id" = 2 AND "aulas" > 10` | todas verdadeiras | CSS |
| `"id" = 2 AND "aulas" > 15` | todas verdadeiras | nada |
| `"id" = 2 OR "aulas" > 10` | pelo menos uma | CSS e JavaScript |

### Update

```sql
UPDATE "cursos" SET "nome" = 'HTML e CSS', "aulas" = 20 WHERE "id" = 1;
```

> **Cuidado:** sem `WHERE`, tanto o `UPDATE` quanto o `DELETE` afetam a tabela inteira. Vale rodar um `SELECT` com o mesmo `WHERE` antes, para ver o que vai mudar.

### Exercício: loja

Três tabelas: `produtos`, `clientes` e `compras`. A compra guarda só os ids do cliente e do produto, em vez de repetir os dados deles.

```sql
SELECT "nome" FROM "produtos" WHERE "preco" > 400;  -- Notebook e Smartphone
SELECT * FROM "compras" WHERE "cliente_id" = 2;     -- compras do João
```

Nesse modelo ainda é preciso saber de cabeça que o João é o id 2, e nada impede uma compra com um cliente que não existe. A segunda parte se resolve com [Foreign Key](#foreign-key).

---

## Schema

### Tipos de dados

O SQLite guarda cada valor em um destes tipos:

| Tipo | Guarda |
|---|---|
| `INTEGER` | inteiros, booleanos (0 e 1), timestamps |
| `TEXT` | textos, datas, JSON |
| `REAL` | números com casas decimais |
| `BLOB` | dados binários |
| `NULL` | ausência de valor |

**Afinidade:** em uma tabela comum, o tipo da coluna é uma preferência, não uma obrigação. O SQLite tenta converter o valor e, se não conseguir, guarda do jeito que veio. Por isso ele aceita tipos de outros bancos, como `VARCHAR` e `DATETIME`.

O que acontece ao inserir valores de tipos trocados, conferido com `typeof()`:

| Coluna | Afinidade | Valor inserido | Valor guardado |
|---|---|---|---|
| `TINYINT` | INTEGER | `'0'` | `0` (integer) |
| `VARCHAR(100)` | TEXT | `999` | `'999'` (text) |
| `DECIMAL(10, 2)` | NUMERIC | `'200.50'` | `200.5` (real) |
| `DATETIME` | NUMERIC | `2049` | `2049` (integer) |
| `DATETIME` | NUMERIC | `'26/12/2026'` | `'26/12/2026'` (text) |

A mesma coluna `DATETIME` fica com um número em uma linha e um texto na outra. Também não existe tipo de data: em texto, o melhor formato é `AAAA-MM-DD`, que ordena corretamente.

### Strict

Com `STRICT` no final do `CREATE TABLE`, o tipo passa a valer de verdade.

```sql
CREATE TABLE "cursos2" (
  "id" INTEGER,
  "nome" TEXT,
  "preco" INTEGER
) STRICT;
```

| Valor para o `id` | Resultado |
|---|---|
| `'1'` | aceita e converte para `1` |
| `'a'` | erro: `cannot store TEXT value in INTEGER column cursos2.id` |

Tipos permitidos: `INT`, `INTEGER`, `REAL`, `TEXT`, `BLOB` e `ANY`. `VARCHAR` ou `DATETIME` dão erro já na criação.

### Primary Key

Identifica cada linha da tabela: não repete e não fica nula.

```sql
CREATE TABLE "cursos3" (
  "id" INTEGER PRIMARY KEY,
  "nome" TEXT,
  "preco" INTEGER
) STRICT;

INSERT INTO "cursos3" ("nome", "preco") VALUES ('HTML', 200); -- id gerado sozinho
```

O id gerado é o maior da tabela + 1. Se a última linha for apagada, o id dela é usado de novo na próxima inserção.

### Rowid

Toda tabela tem uma coluna escondida, `rowid`, que identifica a linha (a exceção são as criadas com `WITHOUT ROWID`). O `*` não mostra, tem que pedir pelo nome:

```sql
SELECT "rowid", * FROM "aulas";
```

| Definição | Relação com o rowid |
|---|---|
| `INTEGER PRIMARY KEY` | a coluna é um apelido do `rowid`, e o id é gerado sozinho |
| `INT PRIMARY KEY` | é uma coluna separada, e o id não é gerado |

### Foreign Key

Liga uma tabela a outra e impede referências para algo que não existe.

```sql
FOREIGN KEY ("curso_id") REFERENCES "cursos4" ("id")
```

Situações que dão `FOREIGN KEY constraint failed`:

- inserir uma aula com um `curso_id` que não existe;
- apagar um curso que ainda tem aulas.

Para remover as tabelas, a dependente (`aulas2`) sai antes da referenciada (`cursos4`).

> **Atenção:** a checagem é ligada por conexão, e no SQLite puro ela costuma vir desligada. `PRAGMA foreign_keys;` mostra o estado (1 = ligada) e `PRAGMA foreign_keys = ON;` liga.

**Cascade:** em vez de dar erro, repete a ação nas linhas dependentes.

```sql
FOREIGN KEY ("curso_id") REFERENCES "cursos4" ("id") ON DELETE CASCADE ON UPDATE CASCADE
```

| Regra | Efeito |
|---|---|
| `ON UPDATE CASCADE` | o id do curso mudou de 1 para 2, o `curso_id` das aulas também muda |
| `ON DELETE CASCADE` | o curso foi apagado, as aulas dele também são |

### Restrições

| Restrição | Regra | Exemplo |
|---|---|---|
| `NOT NULL` | não aceita nulo | `"nome" TEXT NOT NULL` |
| `UNIQUE` | não repete | `"email" TEXT UNIQUE` |
| `COLLATE NOCASE` | compara sem diferenciar maiúsculas | `"email" TEXT COLLATE NOCASE` |
| `DEFAULT` | valor usado quando nenhum é passado | `"tipo" TEXT DEFAULT 'usuario'` |
| `CHECK` | condição que o valor precisa cumprir | `CHECK ("vitalicio" IN (0, 1))` |

Todas juntas:

```sql
CREATE TABLE "usuarios2" (
  "id" INTEGER PRIMARY KEY,
  "email" TEXT NOT NULL COLLATE NOCASE UNIQUE,
  "nome" TEXT NOT NULL,
  "tipo" TEXT NOT NULL DEFAULT 'usuario' CHECK ("tipo" IN ('usuario', 'admin')),
  "vitalicio" INTEGER NOT NULL DEFAULT 0 CHECK ("vitalicio" IN (0, 1)),
  "criado" TEXT DEFAULT CURRENT_TIMESTAMP
) STRICT;
```

- **`UNIQUE` + `NOCASE`:** sem o `NOCASE`, `pablo@email.com` e `Pablo@email.com` entrariam como dois usuários. Ele só vale para letras sem acento: `É` e `é` continuam diferentes.
- **`DEFAULT`:** todo usuário nasce como `usuario`, e virar `admin` precisa ser explícito.
- **`CURRENT_TIMESTAMP`:** grava data e hora em UTC, 3 horas à frente de Brasília.
- **`CHECK`:** deixa passar `NULL`. Por isso o `vitalicio` também tem `NOT NULL`.

**Unique composta**

```sql
UNIQUE ("usuario_id", "curso_id")
```

O que não pode repetir é o par, não cada coluna sozinha:

| usuario_id | curso_id | Resultado |
|---|---|---|
| 1 | 1 | ok |
| 2 | 1 | ok: mesmo curso, outro usuário |
| 1 | 2 | ok: mesmo usuário, outro curso |
| 1 | 1 | erro: o par já existe |

Só com `UNIQUE ("curso_id")`, cada curso teria um único certificado no sistema inteiro.

### Modelagem de dados

O caminho entre a ideia do sistema e o `CREATE TABLE`:

| Etapa | Pergunta que responde | No exercício da plataforma de cursos |
|---|---|---|
| Requisitos | o que o sistema precisa guardar? | quem concluiu cada aula |
| Conceitual | quais entidades existem e como se ligam? | usuário conclui aula, aula pertence a curso |
| Lógica | quais tipos, chaves e regras? | `course_id` é inteiro e aponta para `courses` |
| Física | como fica no SQLite? | `CREATE TABLE ... STRICT` |

**Cardinalidade** é quantos de um lado se ligam a quantos do outro:

| Relação | Exemplo | Onde fica a chave estrangeira |
|---|---|---|
| um para muitos | um curso tem várias aulas | na tabela do lado "muitos" (`lessons`) |
| muitos para muitos | vários usuários concluem várias aulas | em uma tabela no meio (`lessons_completed`) |

### Normalização

Organizar as tabelas para não repetir informação. Se um dado está em um lugar só, não tem como ficar diferente em outro.

| Forma | Problema | Solução |
|---|---|---|
| 1FN | vários valores em uma célula, como `'[1,2,3]'` | uma linha por valor, em outra tabela |
| 2FN | a coluna depende só de parte da chave composta | mover para a tabela dona daquela parte |
| 3FN | a coluna depende de outra que não é chave | separar em uma tabela própria |

- **2FN:** em `lessons_completed`, guardar o título do curso seria repetição, porque ele depende só do `course_id`.
- **3FN:** em `lessons`, o `materia_slug` acompanha a `materia`, e não a aula. No modelo mais normalizado, existiria uma tabela de matérias.
- **Tabela de referência:** para valores fixos que se repetem, como o status de um pedido, cria uma tabela só para eles e guarda o id.

### Exercício: plataforma de cursos

O desafio é modelar o banco de uma plataforma de cursos com cinco tabelas: `users`, `courses`, `lessons`, `lessons_completed` e `certificates`. Vale tentar criar as tabelas só com as regras abaixo antes de abrir a query.

| Regra | Como garantir |
|---|---|
| slug do curso é único | `UNIQUE` na coluna |
| slug da aula é único dentro do curso | `UNIQUE ("course_id", "slug")` |
| `free` é booleano | `CHECK ("free" IN (0,1))` |
| a mesma aula não é concluída duas vezes | `PRIMARY KEY ("user_id", "course_id", "lesson_id")` |
| um certificado por usuário em cada curso | `UNIQUE ("user_id", "course_id")` |
| apagou o usuário, o progresso vai junto | `ON DELETE CASCADE` |

Erros de sintaxe comuns nesse exercício:

- **Parêntese antes da hora:** o `ON DELETE CASCADE` faz parte da `FOREIGN KEY`. Um `)` antes dele fecha o `CREATE TABLE`.
- **Vírgula sobrando:** o último item antes do `)` não leva vírgula.

---

## Referências

- [Curso Banco de Dados SQLite, Origamid](https://www.origamid.com/slide/banco-de-dados-sqlite/)
- [Tipos de dados no SQLite](https://www.sqlite.org/datatype3.html)
