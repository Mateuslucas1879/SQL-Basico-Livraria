SELECT
    Livros.titulo,
    Autores.nome AS autor
FROM
    Livros
JOIN
    LivroAutores ON Livros.id_livro = LivroAutores.id_livro
JOIN
    Autores ON LivroAutores.id_autor = Autores.id_autor;



SELECT
    Usuarios.nome AS usuario,
    Livros.titulo AS livro,
    Emprestimo.data_emprestimo
FROM
    Emprestimo
JOIN
    Usuarios ON Emprestimo.id_usuario = Usuarios.id_usuario
JOIN
    Livros ON Emprestimo.id_livro = Livros.id_livro;


SELECT
    Usuarios.nome,
    COUNT(*) AS total_emprestimos
FROM
    Emprestimo
JOIN
    Usuarios ON Emprestimo.id_usuario = Usuarios.id_usuario
GROUP BY
    Usuarios.nome;
