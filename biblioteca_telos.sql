-- Criar banco de dados 

CREATE DATABASE biblioteca_telos;

-- Usar o banco de dados
USE biblioteca_telos;




-- Criar as tabelas Books, Users, e Loans




CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    genre VARCHAR(50),
    published_year INT
);





CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);






CREATE TABLE Loans (
    loan_id INT PRIMARY KEY NOT NULL,
    book_id INT NOT NULL,
    user_id INT NOT NULL,
    loan_date DATE NOT NULL,
    return_date DATE NULL,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);


-- Imprimir tabelas
-- Pode imprimir tabelas apos qualquer tipo de atualização



SELECT * FROM Books;

SELECT * FROM Users;

SELECT * FROM Loans;




-- GERENCIAMENTO DE LIVROS




-- Inserir livros

INSERT INTO Books(book_id, title, author, genre, published_year)
VALUES
(1, 'Dom Casmurro', 'Machado de Assis', 'Romance', 1899),
(2, '1984', 'George Orwell', 'Fiction', 1949),
(3, 'O Hobbit', 'J.R.R. Tolkien', 'Fantasy', 1937),
(4, 'Senhor dos Anéis', 'J.R.R. Tolkien', 'Fantasy', 1954),
(5, 'Capitães da Areia', 'Jorge Amado', 'Romance', 1937),
(6, 'A Revolução dos Bichos', 'George Orwell', 'Fiction', 1945);


-- Imprimir tabela

SELECT * FROM Books;




-- ATUALIZAR INFORMÇÕES DE LIVROS



-- Atualizar ano de qualquer livro

UPDATE Books
SET published_year = 1950
WHERE book_id = 2;

-- Imprimir tabela

SELECT * FROM Books;




-- Reverter o ano do livro alterado

UPDATE Books
SET published_year = 1949
WHERE book_id = 2;

-- Imprimir tabela

SELECT * FROM Books;





-- Atualizar o gênero de qualquer livro

UPDATE Books
SET genre = 'Infantil'
WHERE book_id = 5;


-- Imprimir tabela

SELECT * FROM Books;





-- Restaurar o gênero do livro escolhido

UPDATE Books
SET genre = 'Romance'
WHERE book_id = 5;



-- Imprimir tabela

SELECT * FROM Books;




-- Deletar qualquer livro escolhido

Delete FROM Books
WHERE book_id = 3;


-- Imprimir tabela

SELECT * FROM Books;





-- Inserir novamente o livro "O Hobbit"

INSERT INTO Books (book_id, title, author, genre, published_year)
VALUES (3, 'O Hobbit', 'J.R.R. Tolkien', 'Fantasy', 1937);


-- Imprimir tabela

SELECT * FROM Books;





-- Buscar livros por titulo, autor e genero

SELECT *
FROM Books
WHERE title = 'Dom Casmurro';



SELECT *
FROM Books
WHERE author = 'George Orwell';


SELECT *
FROM Books
WHERE genre = 'Fantasy';





-- GERENCIAMENTO DE USUARIOS





-- Adicionar usuarios

INSERT INTO Users (user_id, name, email) VALUES
(1, 'Ana Silva', 'ana@email.com'),
(2, 'Carlos Souza', 'carlos@email.com'),
(3, 'João Pereira', 'joao@email.com'),
(4, 'Maria Oliveira', 'maria@email.com'),
(5, 'Lucas Almeida', 'lucas@email.com'),
(6, 'Fernanda Costa', 'fernanda@email.com');

-- Imprimir tabela

SELECT * FROM Users;



-- ATULIZAR INFROMAÇÕES DE USUARIOS


-- Atualizar email de qualquer usuario escolhido


UPDATE Users
SET email = 'ana.silva@email.com'
WHERE user_id = 1;


-- Imprimir tabela

SELECT * FROM Users;



-- Restaurar email do usuario escolhido

UPDATE Users
SET email = 'ana@email.com'
WHERE user_id = 1;


-- Imprimir tabela

SELECT * FROM Users;

-- ATUALIZAR USUARIOS


-- Atualizar nome do usuario escolhido


UPDATE Users
SET name = 'Lucas A. Silva'
WHERE user_id = 5;



-- Imprimir tabela

SELECT * FROM Users;





-- Restaurar nome de usuario escolhido


UPDATE Users
SET name = 'Lucas Almeida'
WHERE User_id = 5;



-- Imprimir tabela

SELECT * FROM Users;



-- EXCLUIR USUARIOS


DELETE FROM Users 
WHERE user_id = 2;


-- Imprimir tabela

SELECT * FROM Users;



-- Restaurar usuario escolhido


INSERT INTO  Users (user_id, name, email)
VALUES (2, 'Carlos Souza', 'carlos@email.com');


-- Imprimir tabela

SELECT * FROM Users;



-- BUSCAR USUARIOS POR NOME E EMAIL


SELECT * FROM Users 
WHERE name = 'Ana Silva';


SELECT * FROm Users 
WHERE email = 'joao@email.com';



-- EMPRESTIMOS DE LIVROS



-- Verificar disponibilidade de livro


SELECT *
FROM Loans
WHERE book_id = 1
  AND return_date IS NULL;





-- EMPRÉSTIMO DE LIVROS


-- Registrar empréstimos


INSERT INTO Loans (loan_id, book_id, user_id, loan_date, return_date) VALUES
(10, 1, 1, '2024-01-10', NULL),        -- ainda emprestado
(11, 2, 1, '2024-01-05', '2024-01-12'),-- devolvido
(12, 4, 3, '2024-02-01', NULL),        -- ainda emprestado
(13, 5, 3, '2024-01-20', '2024-01-30'),-- devolvido
(14, 6, 3, '2024-02-10', NULL),        -- ainda emprestado
(15, 1, 4, '2024-01-15', '2024-01-25');


-- Conferir empréstimos

SELECT * FROM Loans;





-- Registrar devolução de livros


UPDATE Loans
SET return_date = GETDATE()
WHERE loan_id = 1;


-- Emprestimos ativos

SELECT *
FROM Loans
WHERE return_date IS NULL;



SELECT *
FROM Loans;




-- RELATORIOS


-- Relatorios de livros emprestados e devolvidos


SELECT 
    Books.title AS Livro,
    Users.name AS Usuario,
    Loans.loan_date AS Data_Emprestimo,
    Loans.return_date AS Data_Devolucao
FROM Loans
JOIN Books ON Loans.book_id = Books.book_id
JOIN Users ON Loans.user_id = Users.user_id;


-- Relatorio de livros atualmente emprestados

SELECT 
    Books.title AS Livro,
    Users.name AS Usuario,
    Loans.loan_date AS Data_Emprestimo
FROM Loans
JOIN Books ON Loans.book_id = Books.book_id
JOIN Users ON Loans.user_id = Users.user_id
WHERE Loans.return_date IS NULL;



-- Relatorio de usuario com mais emprestimos de livros



SELECT 
    Users.name AS Usuario,
    COUNT(Loans.loan_id) AS Total_Emprestimos
FROM Users
JOIN Loans ON Users.user_id = Loans.user_id
GROUP BY Users.name
ORDER BY Total_Emprestimos DESC;




SELECT * FROM Loans;

-- Usuarios que fizeram mais de um emprestimo

SELECT name
FROM Users
WHERE user_id IN (
    SELECT user_id
    FROM Loans
    GROUP BY user_id
    HAVING COUNT(loan_id) > 1
);




-- Retorna total de emprestimos de um usuario

CREATE FUNCTION fn_total_emprestimos_usuario (@user_id INT)
RETURNS INT
AS
BEGIN
    DECLARE @total INT;

    SELECT @total = COUNT(*)
    FROM Loans
    WHERE user_id = @user_id;

    RETURN @total;
END;



SELECT 
    name AS Usuario,
    dbo.fn_total_emprestimos_usuario(user_id) AS Total_Emprestimos
FROM Users;




































