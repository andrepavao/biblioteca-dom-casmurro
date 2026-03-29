-- ============================================================
--  Biblioteca Municipal Dom Casmurro
--  Schema SQL - PostgreSQL
--  Versao 1.0 | Marco 2026
-- ============================================================
--  Como usar:
--  1. Crie o banco de dados:
--       CREATE DATABASE biblioteca;
--  2. Conecte ao banco 'biblioteca' no pgAdmin
--  3. Abra este arquivo no Query Tool (File > Open)
--  4. Execute com F5
-- ============================================================

-- Remove a tabela se ja existir (para recriar do zero)
DROP TABLE IF EXISTS livros;

-- Criacao da tabela principal
CREATE TABLE livros (
    id              SERIAL PRIMARY KEY,
    titulo          VARCHAR(200)  NOT NULL,
    autor           VARCHAR(150)  NOT NULL,
    isbn            VARCHAR(20)   UNIQUE NOT NULL,
    editora         VARCHAR(100),
    ano_publicacao  INTEGER,
    num_paginas     INTEGER,
    data_emprestimo DATE,
    data_devolucao  DATE,
    disponivel      CHAR(1) DEFAULT 'S' CHECK (disponivel IN ('S','N'))
);

-- ============================================================
--  Carga inicial: 51 livros do acervo
-- ============================================================
INSERT INTO livros (titulo, autor, isbn, editora, ano_publicacao, num_paginas) VALUES
('Dom Casmurro', 'Machado de Assis', '978-8535902778', 'Penguin', 1899, 256),
('O Cortiço', 'Aluísio Azevedo', '978-8572328654', 'Ática', 1890, 232),
('Memórias Póstumas de Brás Cubas', 'Machado de Assis', '978-8535910663', 'Penguin', 1881, 288),
('Iracema', 'José de Alencar', '978-8572327657', 'Ática', 1865, 128),
('O Guarani', 'José de Alencar', '978-8572327640', 'Ática', 1857, 384),
('Vidas Secas', 'Graciliano Ramos', '978-8572326643', 'Record', 1938, 176),
('Grande Sertão: Veredas', 'João Guimarães Rosa', '978-8535909289', 'Nova Fronteira', 1956, 624),
('Capitães da Areia', 'Jorge Amado', '978-8535911909', 'Companhia das Letras', 1937, 264),
('Gabriela, Cravo e Canela', 'Jorge Amado', '978-8535900279', 'Companhia das Letras', 1958, 368),
('A Hora da Estrela', 'Clarice Lispector', '978-8532506771', 'Rocco', 1977, 96),
('Perto do Coração Selvagem', 'Clarice Lispector', '978-8532506764', 'Rocco', 1943, 208),
('O Alquimista', 'Paulo Coelho', '978-8532511010', 'HarperCollins', 1988, 208),
('Ensaio sobre a Cegueira', 'José Saramago', '978-8535925357', 'Companhia das Letras', 1995, 352),
('O Nome da Rosa', 'Umberto Eco', '978-8532529848', 'Record', 1980, 592),
('1984', 'George Orwell', '978-8535914849', 'Companhia das Letras', 1949, 416),
('Admirável Mundo Novo', 'Aldous Huxley', '978-8535906936', 'Globo', 1932, 336),
('O Pequeno Príncipe', 'Antoine de Saint-Exupéry', '978-8532502766', 'Agir', 1943, 96),
('Cem Anos de Solidão', 'Gabriel García Márquez', '978-8535919349', 'Record', 1967, 448),
('Crime e Castigo', 'Fiódor Dostoiévski', '978-8535927535', 'Companhia das Letras', 1866, 608),
('Anna Kariênina', 'Liev Tolstói', '978-8535905144', 'Companhia das Letras', 1878, 960),
('O Morro dos Ventos Uivantes', 'Emily Brontë', '978-8532504463', 'Martin Claret', 1847, 320),
('Orgulho e Preconceito', 'Jane Austen', '978-8532504470', 'Martin Claret', 1813, 432),
('O Grande Gatsby', 'F. Scott Fitzgerald', '978-8535909531', 'Companhia das Letras', 1925, 192),
('Moby Dick', 'Herman Melville', '978-8535912340', 'Cosac Naify', 1851, 736),
('Ulisses', 'James Joyce', '978-8535907186', 'Penguin', 1922, 896),
('O Processo', 'Franz Kafka', '978-8535910589', 'Companhia das Letras', 1925, 272),
('A Metamorfose', 'Franz Kafka', '978-8525432148', 'L&PM', 1915, 128),
('O Estrangeiro', 'Albert Camus', '978-8501012234', 'Record', 1942, 144),
('A Náusea', 'Jean-Paul Sartre', '978-8501063991', 'Nova Fronteira', 1938, 256),
('O Senhor dos Anéis', 'J.R.R. Tolkien', '978-8533613379', 'Martins Fontes', 1954, 1216),
('Harry Potter e a Pedra Filosofal', 'J.K. Rowling', '978-8532530742', 'Rocco', 1997, 264),
('O Hobbit', 'J.R.R. Tolkien', '978-8533613287', 'Martins Fontes', 1937, 336),
('Duna', 'Frank Herbert', '978-8576572374', 'Aleph', 1965, 680),
('Neuromancer', 'William Gibson', '978-8576572459', 'Aleph', 1984, 296),
('Fahrenheit 451', 'Ray Bradbury', '978-8506080498', 'Globo', 1953, 256),
('O Fim da Eternidade', 'Isaac Asimov', '978-8576571773', 'Aleph', 1955, 256),
('Fundação', 'Isaac Asimov', '978-8576570905', 'Aleph', 1951, 320),
('Sapiens', 'Yuval Noah Harari', '978-8535925833', 'Companhia das Letras', 2011, 464),
('Homo Deus', 'Yuval Noah Harari', '978-8535928099', 'Companhia das Letras', 2015, 464),
('O Poder do Hábito', 'Charles Duhigg', '978-8539003853', 'Objetiva', 2012, 408),
('Thinking, Fast and Slow', 'Daniel Kahneman', '978-8532530647', 'Objetiva', 2011, 512),
('A Arte da Guerra', 'Sun Tzu', '978-8576844426', 'Jardim dos Livros', 500, 96),
('Pai Rico, Pai Pobre', 'Robert Kiyosaki', '978-8595081833', 'Alta Books', 1997, 280),
('O Monge e o Executivo', 'James C. Hunter', '978-8557170476', 'Sextante', 1998, 144),
('A Cabana', 'William P. Young', '978-8581630366', 'Arqueiro', 2007, 272),
('Código Da Vinci', 'Dan Brown', '978-8575421932', 'Sextante', 2003, 488),
('Inferno', 'Dan Brown', '978-8575424469', 'Arqueiro', 2013, 480),
('O Silêncio dos Inocentes', 'Thomas Harris', '978-8535910520', 'Companhia das Letras', 1988, 384),
('Sherlock Holmes: Obras Completas', 'Arthur Conan Doyle', '978-8525432667', 'L&PM', 1892, 1456),
('O Médico e o Monstro', 'Robert Louis Stevenson', '978-8525430823', 'L&PM', 1886, 128),
('Frankenstein', 'Mary Shelley', '978-8525431745', 'L&PM', 1818, 288);

-- ============================================================
--  Verificacao: deve retornar 51
-- ============================================================
SELECT COUNT(*) AS total_livros FROM livros;
