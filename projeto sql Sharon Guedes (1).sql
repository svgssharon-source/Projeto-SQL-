USE biblioteca;

create TABLE usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    endereco VARCHAR(150),
    data_cadastro DATE NOT NULL
) ENGINE=InnoDB;

CREATE TABLE categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE livro (
    id_livro INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    ano_publicacao INT,
    disponivel TINYINT(1) NOT NULL,
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria)
) ENGINE=InnoDB;

CREATE TABLE emprestimo (
    id_emprestimo INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT,
    id_livro INT,
    data_emprestimo DATE NOT NULL,
    data_prevista_devolucao DATE NOT NULL,
    data_devolucao DATE,
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario),
    FOREIGN KEY (id_livro) REFERENCES livro(id_livro)
) ENGINE=InnoDB;
USE biblioteca;

INSERT INTO categoria (nome_categoria) VALUES
('Romance'),
('Terror'),
('Fantasia'),
('Ciência'),
('História');

INSERT INTO usuario (nome, telefone, endereco, data_cadastro) VALUES
('Ana Silva', '11987654321', 'Rua A, 123', '2023-02-10'),
('Pedro Souza', '11911112222', 'Rua B, 200', '2023-05-15'),
('Julia Santos', '11922223333', 'Rua C, 555', '2023-09-22');

INSERT INTO livro (titulo, ano_publicacao, disponivel, id_categoria) VALUES
('Dom Casmurro', 1899, 1, 1),
('It - A Coisa', 1986, 1, 2),
('O Hobbit', 1937, 1, 3),
('Breve História do Tempo', 1988, 1, 4),
('A Segunda Guerra Mundial', 2010, 1, 5);

INSERT INTO emprestimo (id_usuario, id_livro, data_emprestimo, data_prevista_devolucao, data_devolucao) VALUES
(1, 1, '2024-01-10', '2024-01-20', NULL),
(2, 3, '2024-01-11', '2024-01-21', '2024-01-18'),
(3, 2, '2024-01-14', '2024-01-24', NULL);

USE biblioteca;

SELECT l.titulo, c.nome_categoria
FROM livro l
JOIN categoria c ON l.id_categoria = c.id_categoria;

SELECT e.id_emprestimo, u.nome, l.titulo
FROM emprestimo e
JOIN usuario u ON e.id_usuario = u.id_usuario
JOIN livro l ON e.id_livro = l.id_livro
WHERE e.data_devolucao IS NULL;

SELECT titulo, ano_publicacao
FROM livro
ORDER BY ano_publicacao ASC;

SELECT nome, data_cadastro
FROM usuario
ORDER BY data_cadastro DESC
LIMIT 3;

SELECT u.nome, l.titulo, e.data_emprestimo
FROM emprestimo e
JOIN usuario u ON e.id_usuario = u.id_usuario
JOIN livro l ON e.id_livro = l.id_livro
WHERE u.nome = 'Ana Silva';

USE biblioteca;

UPDATE usuario
SET telefone = '11999998888'
WHERE id_usuario = 1;

UPDATE livro
SET id_categoria = 5
WHERE id_livro = 3;

UPDATE emprestimo
SET data_devolucao = '2024-01-22'
WHERE id_emprestimo = 1;

USE biblioteca;

DELETE FROM usuario
WHERE id_usuario = 3;

DELETE FROM categoria
WHERE id_categoria = 4;

DELETE FROM emprestimo
WHERE id_emprestimo = 2;
USE biblioteca;

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE emprestimo;
DROP TABLE livro;
DROP TABLE categoria;
DROP TABLE usuario;

SET FOREIGN_KEY_CHECKS = 1;

DROP DATABASE biblioteca;
