CREATE TABLE IF NOT EXISTS Autores(
    id_autor SERIAl PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    nacionalidade VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS Categorias (
    id_categoria SERIAL PRIMARY KEY,
    nome VARCHAR(50) NOT NULL
);


CREATE TABLE IF NOT EXISTS Livros (
    id_livro SERIAL PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    ano_publicacao INT CHECK (ano_publicacao BETWEEN 1450 AND EXTRACT(YEAR FROM CURRENT_DATE)),
    isbn VARCHAR(13) UNIQUE,
    disponivel BOOLEAN DEFAULT TRUE,
    id_categoria INT REFERENCES Categorias(id_categoria)
    

);

CREATE TABLE IF NOT EXISTS Usuarios (
    id_usuario SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS Emprestimo (
    id_emprestimos SERIAL PRIMARY KEY,
    id_usuario INT NOT NULL REFERENCES Usuarios(id_usuario),
    id_livro INT NOT NULL REFERENCES Livros(id_livro),
    data_emprestimo DATE NOT NULL DEFAULT CURRENT_DATE,
    data_devolucao DATE
    
);




CREATE TABLE IF NOT EXISTS Funcionarios (
    id_funcionario SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(50) NOT NULL, 
    data_contratacao DATE DEFAULT CURRENT_DATE
);




CREATE TABLE IF NOT EXISTS Avaliacoes (
    id_avaliacao SERIAL PRIMARY KEY,
    id_usuario INT NOT NULL REFERENCES Usuarios(id_usuario) ON DELETE CASCADE,
    id_livro INT NOT NULL REFERENCES Livros(id_livro) ON DELETE CASCADE,
    nota INT CHECK(nota BETWEEN 1 AND 5),
    comentario TEXT,
    UNIQUE (id_usuario, id_livro)
);


CREATE TABLE IF NOT EXISTS LivroAutores (
    id_livro INT REFERENCES Livros(id_livro) ON DELETE CASCADE,
    id_autor INT REFERENCES Autores(id_autor) ON DELETE CASCADE,
    PRIMARY KEY (id_livro, id_autor)
);


