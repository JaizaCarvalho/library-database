-- CONSULTAS SQL - SISTEMA DE GERENCIAMENTO DE BIBLIOTECA

-- 1. CONSULTAS SIMPLES

-- 1.1 - Lista todos os usuários
SELECT *
FROM users;

-- 1.2 - Lista todos os autores
SELECT *
FROM authors;

-- 1.3 - Lista todas as categorias
SELECT *
FROM categories;

-- 1.4 - Lista todas as editoras
SELECT *
FROM publishers;

-- 1.5 - Lista todos os livros
SELECT *
FROM books;

-- 1.6 - Lista todos os empréstimos
SELECT *
FROM loans;

-- 1.7 - Lista todos os itens dos empréstimos
SELECT *
FROM loans_books;

-- 1.8 - Lista todos os relacionamentos entre livros e autores
SELECT *
FROM books_authors;

-- 2. CONSULTAS UTILIZANDO INNER JOIN

-- 2.1 - Mostra usuário, livro, autor, categoria, editora e status do empréstimo
SELECT
users.name AS 'Nome usuário',
books.title AS 'Livro',
authors.name AS 'Autor',
categories.name AS 'Categoria',
publishers.name AS 'Editora',
loans.status AS 'Status do empréstimo'
FROM authors
INNER JOIN books_authors
ON books_authors.id_author = authors.id
INNER JOIN books
ON books.id = books_authors.id_book
INNER JOIN categories
ON categories.id = books.id_category
INNER JOIN publishers
ON publishers.id = books.id_publisher
INNER JOIN loans_books
ON loans_books.id_book = books.id
INNER JOIN loans
ON loans.id = loans_books.id_loan
INNER JOIN users
ON users.id = loans.id_user;

-- 2.2 - Mostra usuário, livro e autor
SELECT
users.name AS 'Nome usuário',
books.title AS 'Livro',
authors.name AS 'Autor'
FROM users
INNER JOIN loans
ON loans.id_user = users.id
INNER JOIN loans_books
ON loans_books.id_loan = loans.id
INNER JOIN books
ON books.id = loans_books.id_book
INNER JOIN books_authors
ON books_authors.id_book = books.id
INNER JOIN authors
ON authors.id = books_authors.id_author;

-- 2.3 - Mostra os empréstimos ativos
SELECT
users.name AS 'Nome usuário',
books.title AS 'Livro',
loans.status AS 'Status do empréstimo'
FROM users
INNER JOIN loans
ON loans.id_user = users.id
INNER JOIN loans_books
ON loans_books.id_loan = loans.id
INNER JOIN books
ON books.id = loans_books.id_book
WHERE loans.status = 'Ativo';

-- 2.4 - Mostra os empréstimos devolvidos
SELECT
users.name AS 'Nome usuário',
books.title AS 'Livro',
loans.status AS 'Status do empréstimo'
FROM users
INNER JOIN loans
ON loans.id_user = users.id
INNER JOIN loans_books
ON loans_books.id_loan = loans.id
INNER JOIN books
ON books.id = loans_books.id_book
WHERE loans.status = 'Devolvido';

-- 2.5 - Mostra autor, livro, categoria e editora
SELECT
authors.name AS 'Nome autor',
books.title AS 'Livro',
categories.name AS 'Categoria',
publishers.name AS 'Editora'
FROM authors
INNER JOIN books_authors
ON books_authors.id_author = authors.id
INNER JOIN books
ON books_authors.id_book = books.id
INNER JOIN categories
ON books.id_category = categories.id
INNER JOIN publishers
ON books.id_publisher = publishers.id;

-- 3. CONSULTAS COM FILTROS E CONTAGENS

-- 3.1 - Quantidade de empréstimos de um usuário específico (ID 1)
SELECT
COUNT(id) AS 'Quantidade de empréstimos'
FROM loans
WHERE id_user = 1;

-- 3.2 - Lista os livros e suas respectivas categorias
SELECT
books.title AS 'Livro',
categories.name AS 'Categoria'
FROM books
INNER JOIN categories
ON categories.id = books.id_category;

-- 3.3 - Quantidade de livros por categoria
SELECT
categories.name AS 'Categoria',
COUNT(books.id) AS 'Quantidade de livros'
FROM books
INNER JOIN categories
ON categories.id = books.id_category
GROUP BY categories.id;

-- 4. CONSULTAS COM GROUP BY, ORDER BY E FUNÇÕES DE AGREGAÇÃO

-- 4.1 - Quantidade de livros associados aos empréstimos de cada usuário
SELECT
users.name AS 'Nome usuário',
COUNT(books.id) AS 'Quantidade de livros'
FROM users
INNER JOIN loans
ON loans.id_user = users.id
INNER JOIN loans_books
ON loans_books.id_loan = loans.id
INNER JOIN books
ON books.id = loans_books.id_book
GROUP BY users.id;

-- 4.2 - Quantidade de livros cadastrados por autor
SELECT
authors.name AS 'Nome autor',
COUNT(books.id) AS 'Quantidade de livros deste autor'
FROM authors
INNER JOIN books_authors
ON books_authors.id_author = authors.id
INNER JOIN books
ON books_authors.id_book = books.id
GROUP BY authors.id;

-- 4.3 - Livros que possuem mais de um autor
SELECT
books.title AS 'Livro',
COUNT(authors.id) AS 'Quantidade de autores'
FROM books
INNER JOIN books_authors
ON books_authors.id_book = books.id
INNER JOIN authors
ON authors.id = books_authors.id_author
GROUP BY books.id
HAVING COUNT(authors.id) > 1;


-- Livros do mais antigo para o mais recente

SELECT 
    books.title AS 'Livro',
    books.year_publication AS 'Ano de publicação'
FROM books
ORDER BY books.year_publication;


-- Livros com maior quantidade disponível

SELECT 
    books.title AS 'Livro',
    books.quantity_available AS 'Quantidade disponível'
FROM books
ORDER BY books.quantity_available DESC;


-- Os 5 livros com maior quantidade disponível

SELECT 
    books.title AS 'Livro',
    books.quantity_available AS 'Quantidade disponível'
FROM books
ORDER BY books.quantity_available DESC
LIMIT 5;


-- Os 3 autores com mais livros

SELECT 
    authors.name AS 'Autor', 
    COUNT(books.id) AS 'Quantidade de livros deste autor'
FROM authors
INNER JOIN books_authors 
    ON books_authors.id_author = authors.id
INNER JOIN books 
    ON books.id = books_authors.id_book
GROUP BY authors.name
ORDER BY COUNT(books.id) DESC
LIMIT 3;


-- Quantidade de empréstimos por usuário

SELECT 
    users.name AS 'Usuário', 
    COUNT(loans.id) AS 'Quantidade de empréstimos'
FROM users
INNER JOIN loans 
    ON users.id = loans.id_user
GROUP BY users.id;


-- Categorias com livros emprestados

SELECT DISTINCT 
    categories.name AS 'Categoria'
FROM categories
INNER JOIN books 
    ON books.id_category = categories.id
INNER JOIN loans_books 
    ON loans_books.id_book = books.id
INNER JOIN loans 
    ON loans.id = loans_books.id_loan;


-- Quantidade de empréstimos por categoria

SELECT 
    categories.name AS 'Categoria', 
    COUNT(loans.id) AS 'Quantidade de empréstimos'
FROM categories
INNER JOIN books 
    ON books.id_category = categories.id
INNER JOIN loans_books 
    ON loans_books.id_book = books.id
INNER JOIN loans 
    ON loans.id = loans_books.id_loan
GROUP BY categories.id
ORDER BY `Quantidade de empréstimos` DESC;


-- Quantidade de empréstimos por livro

SELECT 
    books.title AS 'Livro',
    COUNT(loans.id) AS 'Quantidade de empréstimos'
FROM books
INNER JOIN loans_books 
    ON loans_books.id_book = books.id
INNER JOIN loans 
    ON loans.id = loans_books.id_loan
GROUP BY books.id
ORDER BY `Quantidade de empréstimos` DESC;


-- Livros emprestados mais de uma vez

SELECT 
    books.title AS 'Livro',
    COUNT(loans.id) AS 'Quantidade de empréstimos'
FROM books
INNER JOIN loans_books 
    ON loans_books.id_book = books.id
INNER JOIN loans 
    ON loans.id = loans_books.id_loan
GROUP BY books.id
HAVING COUNT(loans.id) > 1
ORDER BY `Quantidade de empréstimos` DESC;


-- Livros devolvidos

SELECT 
    books.title AS 'Livro', 
    loans.status AS 'Status',
    COUNT(loans.id) AS 'Quantidade de empréstimos'
FROM books
INNER JOIN loans_books 
    ON loans_books.id_book = books.id
INNER JOIN loans 
    ON loans.id = loans_books.id_loan
WHERE loans.status = 'Devolvido'
GROUP BY books.id
ORDER BY `Quantidade de empréstimos` DESC;


-- Quantidade de exemplares emprestados por usuário

SELECT 
    users.name AS 'Usuário', 
    SUM(loans_books.quantity) AS 'Quantidade de exemplares emprestados'
FROM users
INNER JOIN loans 
    ON loans.id_user = users.id
INNER JOIN loans_books 
    ON loans_books.id_loan = loans.id
GROUP BY users.id;


-- Quantidade de exemplares emprestados por livro

SELECT 
    books.title AS 'Livro',
    SUM(loans_books.quantity) AS 'Quantidade de exemplares emprestados'
FROM books
INNER JOIN loans_books 
    ON loans_books.id_book = books.id
GROUP BY books.id
ORDER BY `Quantidade de exemplares emprestados` DESC;


-- Quantidade de exemplares em empréstimos ativos por usuário

SELECT 
    users.name AS 'Usuário',
    SUM(loans_books.quantity) AS 'Quantidade de exemplares emprestados'
FROM users
INNER JOIN loans 
    ON loans.id_user = users.id
INNER JOIN loans_books 
    ON loans_books.id_loan = loans.id
WHERE loans.status = 'Ativo'
GROUP BY users.id;