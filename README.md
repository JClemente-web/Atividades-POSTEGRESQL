# 🗄️ Atividades SQL — PostgreSQL

> Repositório com atividades práticas de banco de dados relacional utilizando **PostgreSQL**, cobrindo desde modelagem e DDL até consultas avançadas com funções de agregação.

---

## 📋 Sumário

- [Sobre o Projeto](#sobre-o-projeto)
- [Tecnologias](#tecnologias)
- [Estrutura do Repositório](#estrutura-do-repositório)
- [Atividades](#atividades)
  - [Atividade 1 — DDL e Modelagem Relacional](#atividade-1--ddl-e-modelagem-relacional)
  - [Atividade 2 — DDL Avançado](#atividade-2--ddl-avançado)
  - [Atividade 3 — DML: Manipulação de Dados](#atividade-3--dml-manipulação-de-dados)
  - [Atividade 4 — Consultas com SELECT](#atividade-4--consultas-com-select)
  - [Atividade 5 — Funções de Agregação](#atividade-5--funções-de-agregação)
- [Como Executar](#como-executar)

---

## 📌 Sobre o Projeto

Este repositório reúne as atividades práticas desenvolvidas ao longo da disciplina de **Banco de Dados Relacional**, com foco na linguagem SQL aplicada ao **PostgreSQL**. As atividades evoluem progressivamente, abordando:

- Criação e organização de schemas e tabelas
- Relacionamentos entre entidades (1:N, N:M)
- Manipulação de dados com INSERT, UPDATE e DELETE
- Consultas com SELECT, JOINs e funções de agregação
- Boas práticas de normalização e integridade referencial

---

## 🛠️ Tecnologias

| Tecnologia | Versão |
|---|---|
| PostgreSQL | 14+ |
| SQL (DDL / DML / DQL) | ANSI SQL |

---

## 📁 Estrutura do Repositório

```
📦 sql-atividades
 ┣ 📂 Atividade 1
 ┃ ┣ 📄 Atividade1_questão_1.sql   → Entidades de sistema financeiro
 ┃ ┣ 📄 Atividade1_questão_2.sql   → Schema biblioteca
 ┃ ┣ 📄 Atividade1_questão_3.sql   → Schema financeiro (normalização)
 ┃ ┣ 📄 Atividade1_questão_4.sql   → Schema ecommerce (N:M)
 ┃ ┗ 📄 Atividade1_questão_5.sql   → Schema veículo (FK)
 ┣ 📄 Atividade_2.sql              → DDL avançado com ENUM e ALTER TABLE
 ┣ 📂 Atividade 3
 ┃ ┣ 📄 Atividade3_questão1.sql    → INSERT de dados
 ┃ ┣ 📄 Atividade3_questão_2.sql   → INSERT múltiplo
 ┃ ┣ 📄 Atividade3_questão_3.sql   → UPDATE
 ┃ ┣ 📄 Atividade3_questão_4.sql   → DELETE com FK (ON DELETE RESTRICT)
 ┃ ┗ 📄 Atividade3_questão_5.sql   → DELETE vs TRUNCATE
 ┣ 📄 Atividade_4.sql              → Consultas com SELECT
 ┗ 📄 Atividade_5.sql              → Funções de agregação e GROUP BY
```

---

## 📚 Atividades

### Atividade 1 — DDL e Modelagem Relacional

Criação de schemas e tabelas com relacionamentos entre entidades, utilizando chaves primárias, chaves estrangeiras e tipos de dados apropriados.

| Questão | Schema | Descrição |
|---|---|---|
| Q1 | `public` | Listagem das 10 entidades de um sistema financeiro |
| Q2 | `biblioteca` | Tabelas de livro, usuário e empréstimo |
| Q3 | `financeiro` | Normalização com tabelas cliente e compra |
| Q4 | `ecommerce` | Relacionamento N:M entre pedido e produto via tabela intermediária |
| Q5 | `veiculo` | Relacionamento 1:N entre pessoa e automóvel |

**Conceitos abordados:** `CREATE SCHEMA`, `CREATE TABLE`, `SERIAL PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `VARCHAR`, `DECIMAL`

---

### Atividade 2 — DDL Avançado

Construção de um sistema de biblioteca completo com recursos avançados de modelagem.

**Destaques:**
- Criação de tipo enumerado customizado com `CREATE TYPE ... AS ENUM`
- Uso de `FOREIGN KEY` entre as tabelas `usuario`, `livro` e `emprestimo`
- Evolução do schema com `ALTER TABLE ... ADD COLUMN`
- Uso de `DO $$ ... $$` para criação condicional do ENUM

**Tabelas:** `livro`, `usuario`, `emprestimo`

---

### Atividade 3 — DML: Manipulação de Dados

Operações de manipulação de dados utilizando as principais instruções DML.

| Questão | Operação | Descrição |
|---|---|---|
| Q1 | `INSERT` | Inserção de 10 livros clássicos e contemporâneos |
| Q2 | `INSERT` | Inserção múltipla de usuários |
| Q3 | `UPDATE` | Atualização de telefone de um usuário pelo `id` |
| Q4 | `DELETE` | Exclusão com integridade referencial (`ON DELETE RESTRICT`) |
| Q5 | `DELETE` vs `TRUNCATE` | Comparação entre deleção parcial e total; uso de `BEGIN/ROLLBACK` |

**Conceitos abordados:** `INSERT INTO`, `UPDATE SET WHERE`, `DELETE WHERE`, `TRUNCATE`, `BEGIN`, `ROLLBACK`, `ON DELETE RESTRICT`, tratamento de exceções com `RAISE NOTICE`

---

### Atividade 4 — Consultas com SELECT

Aplicação de consultas de projeção e recuperação de dados.

**Consultas realizadas:**
- Seleção de todos os campos da tabela `livro` (`id`, `titulo`, `autor`, `ano`)
- Projeção específica de `autor` e `titulo`

**Conceitos abordados:** `SELECT`, projeção de colunas, alias com `AS`

---

### Atividade 5 — Funções de Agregação

Sistema completo de biblioteca com foco em consultas analíticas utilizando funções de agregação e agrupamentos.

**Consultas implementadas:**

| # | Função | Descrição |
|---|---|---|
| 1 | `COUNT(*)` | Total de livros cadastrados |
| 2 | `AVG()` | Média de dias dos empréstimos |
| 3 | `MIN()` / `MAX()` | Livro mais antigo e mais recente |
| 4 | `GROUP BY` + `COUNT` | Total de empréstimos por usuário |
| 5 | `GROUP BY` + `COUNT` | Total de livros por gênero |

**Tabelas:** `livro` (com campo `genero`), `usuario`, `emprestimo`

**Conceitos abordados:** `COUNT`, `AVG`, `MIN`, `MAX`, `GROUP BY`, `LEFT JOIN`

---

## ▶️ Como Executar

### Pré-requisitos

- [PostgreSQL 14+](https://www.postgresql.org/download/) instalado
- Cliente SQL: [pgAdmin](https://www.pgadmin.org/), [DBeaver](https://dbeaver.io/) ou terminal `psql`

### Passos

1. **Clone o repositório:**
   ```bash
   git clone https://github.com/seu-usuario/sql-atividades.git
   cd sql-atividades
   ```

2. **Conecte ao PostgreSQL:**
   ```bash
   psql -U postgres
   ```

3. **Execute os scripts na ordem recomendada:**
   ```bash
   psql -U postgres -f "Atividade 1/Atividade1_questão_1.sql"
   psql -U postgres -f "Atividade_2.sql"
   # ... e assim por diante
   ```

   Ou abra os arquivos diretamente no seu cliente SQL (pgAdmin / DBeaver) e execute.

> ⚠️ **Atenção:** Alguns scripts utilizam `DROP TABLE IF EXISTS` no início para evitar conflitos. Execute sempre em um banco de dados de **desenvolvimento/teste**.

---

## 👤 Autor

Desenvolvido como parte das atividades práticas da disciplina de **Banco de Dados**.

---

## 📄 Licença

Este projeto está sob a licença [MIT](LICENSE).
