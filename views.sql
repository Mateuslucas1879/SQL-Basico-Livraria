-- View 1: livros e seus autores
CREATE OR REPLACE VIEW vw_livros_autores AS
SELECT
    L.id_livro,
    L.titulo,
    A.nome AS autor,
    L.ano_publicacao
FROM Livros L
JOIN LivroAutores LA ON L.id_livro = LA.id_livro
JOIN Autores A ON LA.id_autor = A.id_autor
ORDER BY L.titulo;

-- View 2: detalhes de empréstimos
CREATE OR REPLACE VIEW vw_emprestimos_detalhes AS
SELECT
    E.id_emprestimo,
    U.nome AS usuario,
    L.titulo AS livro,
    E.data_emprestimo,
    E.data_devolucao
FROM Emprestimos E
JOIN Usuarios U ON E.id_usuario = U.id_usuario
JOIN Livros L ON E.id_livro = L.id_livro
ORDER BY E.data_emprestimo DESC;

-- View 3: total de empréstimos por usuário
CREATE OR REPLACE VIEW vw_total_emprestimos_por_usuario AS
SELECT
    U.id_usuario,
    U.nome AS usuario,
    COUNT(E.id_emprestimo) AS total_emprestimos
FROM Usuarios U
LEFT JOIN Emprestimos E ON U.id_usuario = E.id_usuario
GROUP BY U.id_usuario, U.nome
ORDER BY total_emprestimos DESC;

-- View 4 (opcional): empréstimos ativos
CREATE OR REPLACE VIEW vw_emprestimos_ativos AS
SELECT
    E.id_emprestimo,
    U.nome AS usuario,
    L.titulo AS livro,
    E.data_emprestimo,
    CURRENT_DATE - E.data_emprestimo AS dias_em_aberto
FROM Emprestimos E
JOIN Usuarios U ON E.id_usuario = U.id_usuario
JOIN Livros L ON E.id_livro = L.id_livro
WHERE E.data_devolucao IS NULL
ORDER BY E.data_emprestimo;
