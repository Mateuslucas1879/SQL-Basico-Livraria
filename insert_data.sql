INSERT INTO Autores(nome, nacionalidade) VALUES
('Jane Austen','Reino Unido'),
('James Gosling','Canada'),
('Dennis Ritchie','Estados Unidos');


INSERT INTO Livros(titulo, ano_publicacao) VALUES

('Orgulho e Preconceito ',1813),
('The Java Programming Language',1997),
('C Programming Language: ANSI C Version',1988);



INSERT INTO Usuarios(nome, email) VALUES
('Darita Soares', 'chuchuzinho@carloschagas.com'),
('Naruto Uzumaki','uzumaki@konoha.com'),
('Eric Cartman','petergriffin@southpark.com');

INSERT INTO LivroAutores(id_livro,id_autor) VALUES
(1,1),
(2,2),
(3,3);


INSERT INTO Emprestimo (id_usuario, id_livro, data_emprestimo, data_devolucao) VALUES
(1, 1, '2025-09-01', NULL),
(2, 2, '2025-09-15', '2025-09-28'),
(3, 3, '2025-09-20', NULL);



INSERT INTO Avaliacoes (id_usuario, id_livro, nota, comentario) VALUES
(1, 1, 5, 'Um clássico atemporal!'),
(2, 1, 4, 'Leitura envolvente, mas um pouco longa.'),
(3, 1, 5, 'Perfeito.'),
(1, 2, 3, 'Útil, mas um pouco datado.'),
(2, 3, 5, 'O livro que mudou a computação.');

SELECT
    L.titulo,
    ROUND(AVG(A.nota), 2) AS media_avaliacao
FROM
    Livros L
JOIN
    Avaliacoes A ON L.id_livro = A.id_livro
GROUP BY
    L.titulo
ORDER BY
    media_avaliacao DESC;