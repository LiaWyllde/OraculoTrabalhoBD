USE Oraculo;
GO
CREATE TYPE MensagemType AS TABLE
(
    id    INT,
    tipo  VARCHAR(100),
    frase VARCHAR(1024),
    autor VARCHAR(250),
    obra  VARCHAR(250)
);
GO

/*
 SEMPRE QUE SUBIR O BANCO DE NOVO NO DOCKER TEM QUE LEMBRAR DE CRIAR DE NOVO A TABELA TEMPORARIA
 POR FAVOR, NAO ESQUECA DE CRIAR ELA

 Isso e necessario para trabalhar direto no banco, para a JPA a SP cria a tabela na execucao (sessao)
 */
CREATE TABLE #mensagens_sorteadas
(
    id    INT,
    tipo  VARCHAR(100),
    frase VARCHAR(1024),
    autor VARCHAR(250),
    obra  VARCHAR(250)
);
GO

-- Conta de administracao
INSERT INTO admin (usuario, senha)
VALUES ('admin', 'UhR@n?M1');
GO
/*
    Triggers para regras de negocio
 */
CREATE TRIGGER t_updt_del_mensagem_estudo
    ON mensagem_estudo
    INSTEAD OF UPDATE, DELETE
    AS
BEGIN
    RAISERROR ('Não são permitidos modificações ou exclusões', 16, 1)
END
GO

CREATE OR ALTER TRIGGER t_updt_del_mensagem_trabalho
    ON mensagem_trabalho
    INSTEAD OF UPDATE, DELETE
    AS
BEGIN
    RAISERROR ('Não são permitidos modificações ou exclusões', 16, 1)
END
GO

CREATE OR ALTER TRIGGER t_updt_del_mensagem_vida_pessoal
    ON mensagem_vida_pessoal
    INSTEAD OF UPDATE, DELETE
    AS
BEGIN
    RAISERROR ('Não são permitidos modificações ou exclusões', 16, 1)
END
GO

CREATE OR ALTER TRIGGER t_updt_del_candidato
    ON candidato
    INSTEAD OF UPDATE, DELETE
    AS
BEGIN
    RAISERROR ('Não são permitidos modificações ou exclusões', 16, 1)
END
GO

/*
    VIEW para listar todas as mensagens com tipo

    acho que ela e desnecessaria, mas ta aqui, vai que a gente usa
 */

CREATE VIEW v_mensagens
AS
SELECT me.id    AS ID,
       me.frase AS Frase,
       me.obra  AS Obra,
       me.autor AS Autor,
       tm.tipo  AS Tipo
FROM mensagem_estudo me
         INNER JOIN tipo_mensagem tm ON me.id = tm.id

UNION

SELECT mt.id    AS ID,
       mt.frase AS Frase,
       mt.obra  AS Obra,
       mt.autor AS Autor,
       tm.tipo  AS Tipo
FROM mensagem_trabalho mt
         INNER JOIN tipo_mensagem tm ON mt.id = tm.id
UNION


SELECT mvp.id    AS ID,
       mvp.frase AS Frase,
       mvp.obra  AS Obra,
       mvp.autor AS Autor,
       tm.tipo   AS Tipo
FROM mensagem_vida_pessoal mvp
         INNER JOIN tipo_mensagem tm ON mvp.id = tm.id

GO

/*
 SPs e UDFs
 */
-- SP que sorteia o id da mensagem sorteada
CREATE PROCEDURE sp_sorteia_id(@tabela MensagemType READONLY, @id INT OUTPUT)
AS
BEGIN

    SELECT @id = id FROM @tabela ORDER BY NEWID();
END
GO

-- FN que sorteia a mensagem baseado no id que foi sorteado pela SP
CREATE FUNCTION fn_sorteia_mensagem(@tabela MensagemType READONLY, @id INT)
    RETURNS @mensagem TABLE
                      (
                          id    INT,
                          frase VARCHAR(1024),
                          autor VARCHAR(250),
                          obra  VARCHAR(250)
                      )
AS
BEGIN
    INSERT INTO @mensagem SELECT id, frase, autor, obra FROM @tabela WHERE id = @id;
    RETURN
END
GO

-- SP de controle
CREATE PROCEDURE spSorteiaMensagem(@tipo VARCHAR(100))
AS
BEGIN
    IF OBJECT_ID('tempdb..#mensagens_sorteadas') IS NULL
        BEGIN
            CREATE TABLE #mensagens_sorteadas
            (
                id    INT,
                tipo  VARCHAR(100),
                frase VARCHAR(1024),
                autor VARCHAR(250),
                obra  VARCHAR(250)
            );
        END

    DECLARE @tabela MensagemType

    IF @tipo LIKE '%Estudo'
        BEGIN
            INSERT INTO @tabela(id, frase, autor, obra) SELECT id, frase, autor, obra FROM mensagem_estudo
        END

    ELSE
        IF @tipo LIKE '%Trabalho'
            BEGIN
                INSERT INTO @tabela(id, frase, autor, obra) SELECT id, frase, autor, obra FROM mensagem_trabalho
            END

        ELSE
            IF @tipo LIKE '%VidaPessoal'
                BEGIN
                    INSERT INTO @tabela(id, frase, autor, obra) SELECT id, frase, autor, obra FROM mensagem_vida_pessoal
                END

            ELSE
                BEGIN
                    RAISERROR (N'Tipo de mensagem inválido, tipos aceitos: Vida Pessoal, Estudo e Trabalho', 16, 1);
                END


    DELETE t
    FROM @tabela t
             INNER JOIN #mensagens_sorteadas mt ON t.id = mt.id AND t.frase = mt.frase
    WHERE t.id = mt.id
      AND t.frase = mt.frase;

    DECLARE @id INT;
    EXEC sp_sorteia_id @tabela, @id OUTPUT;

    DECLARE @mensagem MensagemType;

    INSERT INTO @mensagem (id, frase, autor, obra)
    SELECT id, frase, autor, obra
    FROM fn_sorteia_mensagem(@tabela, @id);

    UPDATE @mensagem SET tipo = @tipo WHERE id = @id;

    DECLARE @count INT;
    SELECT @count = COUNT(*)
    FROM #mensagens_sorteadas
    WHERE tipo = @tipo;

    IF @count >= 3
        BEGIN
            -- FIFO de mensagens sorteadas
            DELETE TOP (1) FROM #mensagens_sorteadas WHERE tipo = @tipo;
        END

    INSERT INTO #mensagens_sorteadas (id, tipo, frase, autor, obra)
    SELECT TOP 1 id, @tipo, frase, autor, obra
    FROM @mensagem;

    SELECT *
    FROM @mensagem;
END
GO

-- SP Login Admin
CREATE PROCEDURE spLogin(@usuario VARCHAR(100), @senha VARCHAR(100), @mensagem VARCHAR(MAX) OUTPUT)
AS
BEGIN
    DECLARE @usuarioBanco VARCHAR(MAX)
    DECLARE @senhaBanco VARCHAR(MAX)

    IF @usuario IS NULL OR @senha IS NULL
        BEGIN
            RAISERROR (N'Login e senha são obrigatórios', 16, 1)
        END

    SELECT @usuarioBanco = usuario FROM admin WHERE usuario = @usuario
    SELECT @senhaBanco = senha FROM admin WHERE senha = @senha

    IF @usuarioBanco = @usuario
        BEGIN
            IF @senhaBanco = @senha
                BEGIN
                    SET @Mensagem = 'Login aprovado'
                END
            ELSE
                BEGIN
                    SET @Mensagem = 'Senha Incorreta. Tente novamente'
                END
        END
    ELSE
        BEGIN
            SET @Mensagem = N'Usuário incorreto'
        END
END
GO

-- DECLARE @out VARCHAR(MAX)
-- EXEC spLogin 'admin', 'UhR@n?M1', @out OUTPUT
-- PRINT (@out)


EXEC spSorteiaMensagem 'Trabalho'

SELECT *
FROM #mensagens_sorteadas
