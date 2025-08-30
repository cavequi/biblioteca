# Biblioteca Municipal — Sistema de Gerenciamento de Livros

Este projeto é uma aplicação completa para gerenciar livros de uma biblioteca, com frontend em HTML/JS puro, backend em Spring Boot e banco de dados MySQL.

---

## Pré-requisitos

Instale em sua máquina:

- **Java 17+**  
- **Maven**  
- **MySQL**  
- **Navegador moderno** (Chrome, Firefox, Edge)  

---

## Banco de Dados

1. Abra o MySQL Workbench (ou outro cliente MySQL).  
2. Execute o arquivo `script.sql` que acompanha o projeto.  

> Este script cria o banco `biblioteca`, a tabela `livros` com os campos necessários e insere 10 registros.

---

## Backend (Spring Boot)

1. Abra o arquivo `application.properties` e configure os dados do MySQL:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/biblioteca?useSSL=false&serverTimezone=UTC
spring.datasource.username=root        # altere se necessário
spring.datasource.password=SUA_SENHA  # altere para a senha do MySQL
server.port=8080
```

2. Abra o projeto em sua IDE (IntelliJ, Eclipse ou VSCode).  
3. Compile e execute, em qualquer terminal (pode ser do Windows, VS Code, ou qualquer outra IDE, desde que o Maven esteja instalado):

```bash
mvn spring-boot:run
```

4. Teste se está funcionando acessando:  
`http://localhost:8080/api/livros` (deve retornar 10 livros inicialmente).

---

## Frontend

1. Abra o arquivo `index.html` no navegador.  
2. O frontend se comunica automaticamente com o backend em `http://localhost:8080/api/livros`.

---

## Testando a Aplicação

- **Cadastrar livro:** preencher o formulário e clicar em “Salvar”.  
- **Editar livro:** clicar em “Editar” na tabela.  
- **Deletar livro:** clicar em “Deletar” na tabela.  
- **Pesquisar:** digitar na caixa de busca para filtrar por título, autor, ISBN ou gênero.

---

## Dicas

- Se o frontend não conseguir acessar o backend, verifique se o Spring Boot está rodando na porta 8080.
- IDs são gerados automaticamente pelo MySQL (auto increment).  
- Campos obrigatórios: **Título** e **Autor**.

