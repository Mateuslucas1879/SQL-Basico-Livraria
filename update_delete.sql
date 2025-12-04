UPDATE Usuarios
SET email = 'chuchuzinho@carloschagas.com'
WHERE nome = 'Darita Soares';


UPDATE Livros
SET titulo = '1813 - Orgulho e Preconceito'
WHERE titulo = 'Orgulho e Preconceito ';


DELETE FROM Emprestimo
WHERE data_devolucao IS NOT NULL;


DELETE FROM Usuarios
WHERE nome = 'Sr Burns';