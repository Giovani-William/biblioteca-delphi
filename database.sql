-- Database: biblioteca

-- Drop tables if they exist to start fresh
DROP TABLE IF EXISTS livros;
DROP TABLE IF EXISTS usuarios;
DROP TABLE IF EXISTS generos;
DROP TABLE IF EXISTS autores;
DROP TABLE IF EXISTS editoras;

-- Table: editoras
CREATE TABLE editoras (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

-- Table: autores
CREATE TABLE autores (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

-- Table: generos
CREATE TABLE generos (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

-- Table: usuarios
CREATE TABLE usuarios (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    senha VARCHAR(50)
);

-- Table: livros
CREATE TABLE livros (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    id_editora INTEGER REFERENCES editoras(id),
    id_autor INTEGER REFERENCES autores(id),
    id_genero INTEGER REFERENCES generos(id),
    data_cadastro DATE DEFAULT CURRENT_DATE,
    valor DECIMAL(10, 2)
);

-- Insert some sample data
INSERT INTO editoras (nome) VALUES ('ATICA'), ('MOLECA'), ('SARAIVA');
INSERT INTO autores (nome) VALUES ('SERGIO'), ('MARIA'), ('LORENA');
INSERT INTO generos (nome) VALUES ('ROMANCE'), ('HISTORIA DO BRASIL'), ('IDIOMAS');
INSERT INTO livros (titulo, id_editora, id_autor, id_genero, data_cadastro, valor) VALUES 
('AAA', 3, 2, 1, '2020-10-10', 200.00),
('BBB', 2, 1, 2, '2020-11-11', 300.00),
('CCC', 1, 3, 3, '2020-12-12', 400.00);
