SELECT
    Livros.titulo,
    Autores.nome AS autor,
    Livros.ano_publicacao
FROM
    Livros
JOIN
    LivroAutores ON Livros.id_livro = LivroAutores.id_livro
JOIN
    Autores ON LivroAutores.id_autor = Autores.id_autor
ORDER BY
    Livros.ano_publicacao;


SELECT
    Usuarios.nome,
    COUNT(Emprestimo.id_emprestimo) AS total_emprestimo
FROM
    Usuarios
LEFT JOIN
    Emprestimo ON Usuarios.id_usuario = Emprestimo.id_usuario
GROUP BY
    Usuarios.nome
ORDER BY
    total_emprestimo DESC;

SELECT
    Livros.titulo,
    Usuarios.nome AS usuario,
    Emprestimo.data_emprestimo
FROM
    Emprestimo
JOIN
    Livros ON Emprestimo.id_livro = Livros.id_livro
JOIN
    Usuarios ON Emprestimo.id_usuario = Usuarios.id_usuario
WHERE
    Emprestimo.data_devolucao IS NULL
ORDER BY
    Emprestimo.data_emprestimo;


SELECT
    Autores.nome AS autor,
    COUNT(LivroAutores.id_livro) AS total_livros
FROM
    Autores
LEFT JOIN
    LivroAutores ON Autores.id_autor = LivroAutores.id_autor
GROUP BY
    Autores.nome
ORDER BY
    total_livros DESC;

    SELECT
    Livros.titulo,
    Emprestimo.data_emprestimo,
    Emprestimo.data_devolucao
FROM
    Emprestimo
JOIN
    Usuarios ON Emprestimo.id_usuario = Usuarios.id_usuario
JOIN
    Livros ON Emprestimo.id_livro = Livros.id_livro
WHERE
    Usuarios.nome = 'Darita';