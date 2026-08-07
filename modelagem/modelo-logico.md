

# Modelo Lógico

## Diagrama Entidade-Relacionamento

![DER](DER.png)

---

## Descrição

Este documento apresenta o modelo lógico do banco de dados do projeto **Sistema de Gerenciamento de Biblioteca**.

---

## Tabela: AUTHORS

| Campo | Tipo | Restrição |
| :----- | :--- | :--------- |
| id | INT | PK, AUTO_INCREMENT |
| name | VARCHAR(100) | NOT NULL |
| nationality | VARCHAR(50) | NULL |

**Relacionamento:**

- Um autor pode possuir vários livros (1:N).

---

## Tabela: CATEGORIES

| Campo | Tipo | Restrição |
| :----- | :--- | :--------- |
| id | INT | PK, AUTO_INCREMENT |
| name | VARCHAR(100) | NOT NULL |

**Relacionamento:**

- Uma categoria pode possuir vários livros (1:N).

---

## Tabela: PUBLISHERS

| Campo | Tipo | Restrição |
| :----- | :--- | :--------- |
| id | INT | PK, AUTO_INCREMENT |
| name | VARCHAR(100) | NOT NULL |

**Relacionamento:**

- Uma editora pode publicar vários livros (1:N).

---

## Tabela: BOOKS

| Campo | Tipo | Restrição |
| :----- | :--- | :--------- |
| id | INT | PK, AUTO_INCREMENT |
| title | VARCHAR(150) | NOT NULL |
| isbn | VARCHAR(20) | UNIQUE |
| year_publication | INT | NULL |
| quantity_total | INT | NOT NULL |
| quantity_available | INT | NOT NULL |
| id_author | INT | FK |
| id_category | INT | FK |
| id_publisher | INT | FK |

**Relacionamentos:**

- Um livro pertence a um único autor.
- Um livro pertence a uma única categoria.
- Um livro pertence a uma única editora.
- Um livro pode aparecer em vários empréstimos.

---

## Tabela: USERS

| Campo | Tipo | Restrição |
| :----- | :--- | :--------- |
| id | INT | PK, AUTO_INCREMENT |
| name | VARCHAR(100) | NOT NULL |
| email | VARCHAR(100) | UNIQUE, NOT NULL |
| phone | VARCHAR(20) | NULL |
| date_register | DATE | NOT NULL |

**Relacionamento:**

- Um usuário pode realizar vários empréstimos (1:N).

---

## Tabela: LOANS

| Campo | Tipo | Restrição |
| :----- | :--- | :--------- |
| id | INT | PK, AUTO_INCREMENT |
| id_user | INT | FK |
| date_loan | DATE | NOT NULL |
| date_devolution | DATE | NULL |
| status | VARCHAR(20) | NOT NULL |

**Relacionamentos:**

- Um empréstimo pertence a um único usuário.
- Um empréstimo pode conter um ou vários livros.

---

## Tabela: LOANS_BOOKS

| Campo | Tipo | Restrição |
| :----- | :--- | :--------- |
| id | INT | PK, AUTO_INCREMENT |
| id_loan | INT | FK |
| id_book | INT | FK |
| quantity | INT | NOT NULL |

**Relacionamentos:**

- Cada registro associa um livro a um empréstimo.
- Implementa o relacionamento N:N entre empréstimos e livros.

---

# Resumo dos Relacionamentos

| Origem | Destino | Cardinalidade |
| :------ | :------ | :------------ |
| AUTHORS | BOOKS | 1:N |
| CATEGORIES | BOOKS | 1:N |
| PUBLISHERS | BOOKS | 1:N |
| USERS | LOANS | 1:N |
| LOANS | LOANS_BOOKS | 1:N |
| BOOKS | LOANS_BOOKS | 1:N |


