

-- AUTHORS

INSERT INTO authors (id, name, nationality)
VALUES
    (1, 'J. K. Rowling', 'Reino Unido'),
    (2, 'Stephen King', 'Estados Unidos'),
    (3, 'Agatha Christie', 'Reino Unido'),
    (4, 'Alexandre Raposo', 'Brasil'),
    (5, 'George Orwell', 'Reino Unido'),
    (6, 'Machado de Assis', 'Brasil'),
    (7, 'Clarice Lispector', 'Brasil'),
    (8, 'Robert C. Martin', 'Estados Unidos'),
    (9, 'J. R. R. Tolkien', 'Reino Unido'),
    (10, 'Neil Gaiman', 'Reino Unido');


-- CATEGORIES


INSERT INTO categories (id, name)
VALUES
    (1, 'Fantasia'),
    (2, 'Suspense'),
    (3, 'Romance'),
    (4, 'Ficção'),
    (5, 'Terror'),
    (6, 'Programação'),
    (7, 'Literatura Brasileira'),
    (8, 'Aventura');


-- PUBLISHERS


INSERT INTO publishers (id, name)
VALUES
    (1, 'Rocco'),
    (2, 'Intrínseca'),
    (3, 'Companhia das Letras'),
    (4, 'DarkSide Books'),
    (5, 'Globo Livros'),
    (6, 'Aleph'),
    (7, 'HarperCollins'),
    (8, 'Editora Record');


-- BOOKS

INSERT INTO books (
    id,
    title,
    isbn,
    year_publication,
    quantity_total,
    quantity_available,
    id_category,
    id_publisher
)
VALUES
    (
        1,
        'Harry Potter e a Pedra Filosofal',
        '978-8532530783',
        2000,
        10,
        8,
        1,
        1
    ),

    (
        2,
        'Harry Potter e a Câmara Secreta',
        '978-8532511010',
        2000,
        8,
        8,
        1,
        1
    ),

    (
        3,
        'Harry Potter e o Prisioneiro de Azkaban',
        '978-8532512062',
        2000,
        7,
        5,
        1,
        1
    ),

    (
        4,
        'O Iluminado',
        '978-8560280944',
        2012,
        7,
        5,
        5,
        2
    ),

    (
        5,
        'It: A Coisa',
        '978-8560280692',
        2014,
        6,
        4,
        5,
        2
    ),

    (
        6,
        'O Homem de Giz',
        '978-8551009772',
        2018,
        7,
        6,
        2,
        2
    ),

    (
        7,
        'O Assassinato de Roger Ackroyd',
        '978-8525425431',
        2014,
        5,
        4,
        2,
        3
    ),

    (
        8,
        'Morte no Nilo',
        '978-8525425400',
        2014,
        5,
        5,
        2,
        3
    ),

    (
        9,
        '1984',
        '978-8535914849',
        2009,
        10,
        7,
        4,
        3
    ),

    (
        10,
        'A Revolução dos Bichos',
        '978-8535909555',
        2007,
        8,
        8,
        4,
        3
    ),

    (
        11,
        'Dom Casmurro',
        '978-8535925690',
        2019,
        6,
        5,
        7,
        3
    ),

    (
        12,
        'Memórias Póstumas de Brás Cubas',
        '978-8535925706',
        2019,
        5,
        5,
        7,
        3
    ),

    (
        13,
        'A Hora da Estrela',
        '978-8520922732',
        2020,
        6,
        4,
        7,
        5
    ),

    (
        14,
        'Clean Code',
        '978-0132350884',
        2008,
        10,
        9,
        6,
        6
    ),

    (
        15,
        'O Senhor dos Anéis',
        '978-8595084759',
        2019,
        9,
        7,
        1,
        7
    ),

    (
        16,
        'O Hobbit',
        '978-8595084742',
        2019,
        8,
        8,
        1,
        7
    ),

    (
        17,
        'Deuses Americanos',
        '978-8551003732',
        2017,
        6,
        5,
        4,
        8
    ),

    (
        18,
        'Coraline',
        '978-8551003671',
        2016,
        5,
        3,
        8,
        8
    );


-- USERS

INSERT INTO users (
    id,
    name,
    email,
    phone,
    date_register
)
VALUES
    (
        1,
        'Vanessa Silva Moreira',
        'vanessa1415@gmail.com',
        '(61) 99999-8888',
        '2026-08-01'
    ),

    (
        2,
        'Otávio Ortiz',
        'otavio00@gmail.com',
        '(75) 99999-7777',
        '2026-08-02'
    ),

    (
        3,
        'Michelle Moreira Lisboa',
        'lisboamichelle@gmail.com',
        '(66) 99999-6666',
        '2026-08-03'
    ),

    (
        4,
        'Lucas Almeida',
        'lucas.almeida@gmail.com',
        '(61) 98888-1111',
        '2026-08-04'
    ),

    (
        5,
        'Mariana Souza',
        'mariana.souza@gmail.com',
        '(61) 97777-2222',
        '2026-08-05'
    ),

    (
        6,
        'Pedro Henrique',
        'pedro.henrique@gmail.com',
        '(61) 96666-3333',
        '2026-08-06'
    ),

    (
        7,
        'Beatriz Costa',
        'beatriz.costa@gmail.com',
        '(61) 95555-4444',
        '2026-08-07'
    ),

    (
        8,
        'Rafael Mendes',
        'rafael.mendes@gmail.com',
        '(61) 94444-5555',
        '2026-08-07'
    );


-- LOANS

INSERT INTO loans (
    id,
    date_loan,
    date_return,
    id_user,
    status
)
VALUES
    -- Vanessa possui 3 empréstimos
    (1, '2026-07-01', '2026-07-10', 1, 'Devolvido'),
    (2, '2026-07-20', NULL, 1, 'Ativo'),
    (3, '2026-08-01', NULL, 1, 'Ativo'),

    -- Otávio possui 2 empréstimos
    (4, '2026-06-15', '2026-06-25', 2, 'Devolvido'),
    (5, '2026-07-25', NULL, 2, 'Atrasado'),

    -- Michelle
    (6, '2026-07-05', '2026-07-15', 3, 'Devolvido'),

    -- Lucas
    (7, '2026-08-02', NULL, 4, 'Ativo'),

    -- Mariana
    (8, '2026-07-10', NULL, 5, 'Atrasado'),

    -- Pedro
    (9, '2026-07-28', '2026-08-04', 6, 'Devolvido'),

    -- Beatriz
    (10, '2026-08-03', NULL, 7, 'Ativo'),

    -- Rafael
    (11, '2026-07-18', NULL, 8, 'Atrasado');


-- LOANS_BOOKS

INSERT INTO loans_books (
    id,
    id_book,
    id_loan,
    quantity
)
VALUES

    -- Empréstimo 1 - Vanessa
  
    (1, 1, 1, 1),
    (2, 4, 1, 1),

    -- Empréstimo 2 - Vanessa

    (3, 3, 2, 1),
    (4, 7, 2, 1),

    -- Empréstimo 3 - Vanessa

    (5, 9, 3, 1),
    (6, 14, 3, 1),

    -- Empréstimo 4 - Otávio
  
    (7, 2, 4, 1),

    -- Empréstimo 5 - Otávio

    (8, 5, 5, 1),
    (9, 15, 5, 1),

    -- Empréstimo 6 - Michelle

    (10, 6, 6, 1),
    (11, 8, 6, 1),

    -- Empréstimo 7 - Lucas

    (12, 11, 7, 1),
    (13, 12, 7, 1),

    -- Empréstimo 8 - Mariana

    (14, 3, 8, 1),
    (15, 17, 8, 1),

    -- Empréstimo 9 - Pedro

    (16, 10, 9, 1),

    -- Empréstimo 10 - Beatriz

    (17, 1, 10, 1),
    (18, 18, 10, 1),

    -- Empréstimo 11 - Rafael

    (19, 4, 11, 1),
    (20, 15, 11, 1);


-- BOOKS_AUTHORS


INSERT INTO books_authors (
    id,
    id_author,
    id_book
)
VALUES

    -- J. K. Rowling → vários livros

    (1, 1, 1),
    (2, 1, 2),
    (3, 1, 3),

    -- Stephen King → vários livros

    (4, 2, 4),
    (5, 2, 5),

    -- Agatha Christie → vários livros

    (6, 3, 7),
    (7, 3, 8),

    -- Alexandre Raposo → vários livros

    (8, 4, 6),
    (9, 4, 18),

    -- George Orwell → vários livros

    (10, 5, 9),
    (11, 5, 10),

    -- Machado de Assis → vários livros

    (12, 6, 11),
    (13, 6, 12),

    -- Clarice Lispector

    (14, 7, 13),
=
    -- Robert C. Martin

    (15, 8, 14),

    -- J. R. R. Tolkien → vários livros

    (16, 9, 15),
    (17, 9, 16),

    -- Neil Gaiman → vários livros

    (18, 10, 17),
    (19, 10, 18),

    -- LIVROS COM VÁRIOS AUTORES


    -- Livro 6 possui Alexandre Raposo + Neil Gaiman
    (20, 10, 6),

    -- Livro 14 possui Robert C. Martin + Alexandre Raposo
    (21, 4, 14);