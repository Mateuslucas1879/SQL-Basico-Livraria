-- Função da trigger
CREATE OR REPLACE FUNCTION atualizar_disponibilidade_livro()
RETURNS TRIGGER AS $$
BEGIN
    IF (TG_OP = 'INSERT') THEN
        UPDATE Livros SET disponivel = FALSE WHERE id_livro = NEW.id_livro;
        RETURN NEW;
    END IF;

    IF (TG_OP = 'UPDATE') THEN
        IF NEW.data_devolucao IS NOT NULL THEN
            UPDATE Livros SET disponivel = TRUE WHERE id_livro = NEW.id_livro;
        END IF;
        RETURN NEW;
    END IF;

    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

-- Trigger de empréstimo
CREATE OR REPLACE TRIGGER trg_livro_emprestado
AFTER INSERT ON Emprestimos
FOR EACH ROW
EXECUTE FUNCTION atualizar_disponibilidade_livro();

-- Trigger de devolução
CREATE OR REPLACE TRIGGER trg_livro_devolvido
AFTER UPDATE OF data_devolucao ON Emprestimos
FOR EACH ROW
EXECUTE FUNCTION atualizar_disponibilidade_livro();
