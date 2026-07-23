-- lista os nomes dos bancos de dados existentes
\list
--ou
\l

--Exibição do nome do banco de dados atual
SELECT current_database();

-- Mudança para outro banco de dados
\c another_db

CREATE DATABASE my_new_db;

DROP DATABASE my_new_db;

CREATE TABLE my_simple_table (
    id INTEGER,
    country VARCHAR(2),
    name VARCHAR(15)
);

INSERT INTO my_simple_table (id, country, name) VALUES (1, 'US', 'Sam');

--Exibição dos nomes das tabelas existentes
\dt

CREATE TABLE IF NOT EXISTS my_simple_table (
  id INTEGER,
  country VARCHAR(2),
  name VARCHAR(15)
);

-- Criação de tabela com restrições
CREATE TABLE another_table(
    country VARCHAR(2) NOT NULL,
    name VARCHAR(15) NOT NULL,
    CONSTRAINT pk_another_table
      PRIMARY KEY (country, name)
);

CREATE TABLE my_table (
    id INTEGER NOT NULL,
    country VARCHAR(2) DEFAULT 'CA'
      CONSTRAINT chk_country
      CHECK ( coutry IN ('CA','US')),
    name VARCHAR(15)
    cap_name VARCHAR(15),
    CONSTRAINT pk
        PRIMARY KEY (id),
    CONSTRAINT fk1
        FOREIGN KEY (country, name)
        REFERENCES another_table (country, name),
    CONSTRAINT unq_country_name
        UNIQUE (country, name),
    CONSTRAINT chk_upper_name
        CHECK (cap_name = UPPER(name))
);

-- Exibe colunas de uma tabela
\d olist.customers

-- Criação de um índice
CREATE INDEX my_index ON my_table (log_date);
-- Criação de um índice composto
CREATE INDEX my_index ON my_table (log_date, team);

-- Exclusão de um índice
DROP INDEX my_index;


