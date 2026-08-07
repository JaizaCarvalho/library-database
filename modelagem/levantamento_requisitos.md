# 📋 Levantamento de Requisitos

## Objetivo

Desenvolver um banco de dados para um Sistema de Gerenciamento de Biblioteca, permitindo o controle de livros, autores, editoras, categorias, usuários e empréstimos.

---

## Requisitos Funcionais

O sistema deve permitir:

- Cadastrar autores;
- Cadastrar editoras;
- Cadastrar categorias;
- Cadastrar livros;
- Cadastrar usuários;
- Registrar empréstimos;
- Registrar devoluções;
- Consultar livros disponíveis;
- Consultar histórico de empréstimos;
- Identificar livros emprestados.

---

## Regras de Negócio

- Um autor pode escrever vários livros.
- Uma editora pode publicar vários livros.
- Uma categoria pode conter vários livros.
- Um usuário pode realizar vários empréstimos.
- Um empréstimo pode conter um ou mais livros.
- Um livro pode participar de vários empréstimos ao longo do tempo.
- A quantidade disponível de um livro não pode ser negativa.