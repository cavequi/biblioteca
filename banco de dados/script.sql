create database if not exists biblioteca;
use biblioteca;

create table if not exists livros (
	id int not null auto_increment primary key,
	titulo varchar(255) not null,
	autor varchar(255) not null,
	ano_publicacao int not null,
	isbn varchar(20) unique,
	genero varchar(100),
	exemplares int default 0,
	atualizado_em datetime not null
);

insert into livros (titulo, autor, ano_publicacao, isbn, genero, exemplares, atualizado_em) values
('1984', 'George Orwell', 1949, '9780451524935', 'Dystopian', 5, now()),
('To Kill a Mockingbird', 'Harper Lee', 1960, '9780060935467', 'Fiction', 3, now()),
('Pride and Prejudice', 'Jane Austen', 1813, '9780141040349', 'Romance', 4, now()),
('The Great Gatsby', 'F. Scott Fitzgerald', 1925, '9780743273565', 'Fiction', 2, now()),
('Moby Dick', 'Herman Melville', 1851, '9781503280786', 'Adventure', 3, now()),
('The Catcher in the Rye', 'J.D. Salinger', 1951, '9780316769488', 'Fiction', 4, now()),
('War and Peace', 'Leo Tolstoy', 1869, '9781853260629', 'Historical', 2, now()),
('Crime and Punishment', 'Fyodor Dostoevsky', 1866, '9780486415871', 'Crime', 3, now()),
('The Hobbit', 'J.R.R. Tolkien', 1937, '9780547928227', 'Fantasy', 6, now()),
('Brave New World', 'Aldous Huxley', 1932, '9780060850524', 'Dystopian', 4, now());
