-- =========================
-- Testes de consultas
-- =========================

-- 1. Listar todos os livros com autores
SELECT * FROM vw_livros_autores;

-- 2. Ver histórico completo de empréstimos
SELECT * FROM vw_emprestimos_detalhes;

-- 3. Ver total de empréstimos por usuário
SELECT * FROM vw_total_emprestimos_por_usuario;

-- 4. Ver livros ainda emprestados (ativos)
SELECT * FROM vw_emprestimos_ativos;

-- =========================
-- Testes de triggers
-- =========================

-- 5. Inserir um empréstimo novo e verificar se o livro fica indisponível
INSERT INTO Emprestimos (id_usuario, id_livro, data_emprestimo)
VALUES (1, 2, CURRENT_DATE);

SELECT id_livro, titulo, disponivel
FROM Livros
WHERE id_livro = 2;

-- 6. Atualizar um empréstimo para devolver o livro e verificar se volta a disponível
UPDATE Emprestimos
SET data_devolucao = CURRENT_DATE
WHERE id_emprestimo = (SELECT MAX(id_emprestimo) FROM Emprestimos);

SELECT id_livro, titulo, disponivel
FROM Livros
WHERE id_livro = 2;

-- =========================
-- Testes adicionais
-- =========================

-- 7. Testar atualização de e-mail
UPDATE Usuarios
SET email = 'teste@biblioteca.com'
WHERE id_usuario = 1;

SELECT * FROM Usuarios WHERE id_usuario = 1;

-- 8. Testar exclusão de empréstimos já devolvidos (caso queira simular limpeza)
DELETE FROM Emprestimos
WHERE data_devolucao IS NOT NULL;

SELECT * FROM Emprestimos;
