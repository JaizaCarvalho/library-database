CREATE TABLE authors (
    id INT AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    nationality VARCHAR(70) NOT NULL,

    CONSTRAINT pk_authors
        PRIMARY KEY (id)
);


CREATE TABLE categories (
    id INT AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,

    CONSTRAINT pk_categories
        PRIMARY KEY (id),

    CONSTRAINT uk_categories_name
        UNIQUE (name)
);


CREATE TABLE publishers (
    id INT AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,

    CONSTRAINT pk_publishers
        PRIMARY KEY (id)
);


CREATE TABLE books (
    id INT AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    isbn VARCHAR(17) NOT NULL,
    year_publication INT,
    quantity_total INT NOT NULL,
    quantity_available INT NOT NULL,

    id_category INT NOT NULL,
    id_publisher INT NOT NULL,

    CONSTRAINT pk_books
        PRIMARY KEY (id),

    CONSTRAINT uk_books_isbn
        UNIQUE (isbn),

    CONSTRAINT fk_books_category
        FOREIGN KEY (id_category) REFERENCES categories(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_books_publisher
        FOREIGN KEY (id_publisher) REFERENCES publishers(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT chk_books_quantity_available
        CHECK (quantity_available >= 0),

    CONSTRAINT chk_books_quantity_total
        CHECK (quantity_total >= 0),

    CONSTRAINT chk_books_quantity_limit
        CHECK (quantity_available <= quantity_total)
);


CREATE TABLE users (
    id INT AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    date_register DATE NOT NULL,

    CONSTRAINT pk_users
        PRIMARY KEY (id),

    CONSTRAINT uk_users_email
        UNIQUE (email),

    CONSTRAINT uk_users_phone
        UNIQUE (phone)
);


CREATE TABLE loans (
    id INT AUTO_INCREMENT,
    date_loan DATE NOT NULL,
    date_return DATE,
    id_user INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Ativo',

    CONSTRAINT pk_loans
        PRIMARY KEY (id),

    CONSTRAINT fk_loans_user
        FOREIGN KEY (id_user) REFERENCES users(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT chk_loans_dates
     CHECK (date_return IS NULL OR date_return >= date_loan),
    
    CONSTRAINT chk_status_loans 
    CHECK (status IN ('Ativo','Devolvido','Atrasado'))
);


CREATE TABLE loans_books (
    id INT AUTO_INCREMENT,
    id_book INT NOT NULL,
    id_loan INT NOT NULL,
    quantity INT NOT NULL COMMENT "Quantidade de exemplares desse livro que estão associados a esse emprestimo",

    CONSTRAINT pk_loans_books
        PRIMARY KEY (id),

    CONSTRAINT fk_loans_books_book
        FOREIGN KEY (id_book) REFERENCES books(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_loans_books_loan
        FOREIGN KEY (id_loan) REFERENCES loans(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT uk_loans_books
        UNIQUE (id_loan, id_book),

    CONSTRAINT chk_loans_books_quantity
        CHECK (quantity > 0)

);


CREATE TABLE books_authors (
    id INT AUTO_INCREMENT,
    id_author INT NOT NULL,
    id_book INT NOT NULL,

    CONSTRAINT pk_books_authors
        PRIMARY KEY (id),

    CONSTRAINT fk_books_authors_author
        FOREIGN KEY (id_author) REFERENCES authors(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_books_authors_book
        FOREIGN KEY (id_book) REFERENCES books(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT uk_books_authors
        UNIQUE (id_author, id_book)
);