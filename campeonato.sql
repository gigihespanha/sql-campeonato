-- =========================================
-- USAR O BANCO
-- =========================================
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'CAMPEONATO')
BEGIN
    CREATE DATABASE CAMPEONATO;
END
GO

USE CAMPEONATO;
GO

-- =========================================
-- APAGAR TABELAS SE JÁ EXISTIREM
-- (ordem correta: filha -> pai)
-- =========================================

IF OBJECT_ID('Games', 'U') IS NOT NULL
    DROP TABLE Games;
GO

IF OBJECT_ID('Players', 'U') IS NOT NULL
    DROP TABLE Players;
GO

-- =========================================
-- CRIAR TABELA PLAYERS
-- =========================================

CREATE TABLE Players (
    id INT IDENTITY(1,1) NOT NULL,
    name VARCHAR(50) NOT NULL,
    date_registration DATE,
    date_last_access DATE,
    salary DECIMAL(10,2),
    PRIMARY KEY (id)
);
GO

-- =========================================
-- INSERIR DADOS NA PLAYERS
-- =========================================

INSERT INTO Players (name, date_registration, date_last_access, salary)
VALUES 
('Camila de Almeida Campos', '2022-09-08', '2022-10-25', 1450.79),
('Oswaldo Cruz de Melo Santos', '2022-09-09', '2022-10-25', 1450.79),
('Gabriel dos Santos Silva', '2022-06-22', '2022-10-25', 10204.50),
('João Neto Aparecido dos Santos', '2022-04-22', '2022-10-25', 5789.50),
('Melanie Vanessa Duarte', '2022-10-22', '2022-10-25', 7655.50),
('Guilherme Amaral','2022-10-22', '2022-10-25', 5000);
GO

-- =========================================
-- CRIAR TABELA GAMES
-- =========================================

CREATE TABLE Games (
    id INT NOT NULL,
    id_player INT,
    date_game DATE,
    PRIMARY KEY (id),
    FOREIGN KEY (id_player) REFERENCES Players(id)
);
GO

-- =========================================
-- INSERIR PARTIDAS
-- =========================================

INSERT INTO Games
VALUES (1, 5, '2023-10-22');

INSERT INTO Games
VALUES (2, 6, '2022-11-22');
GO

-- =========================================
-- TESTAR JOIN
-- =========================================

SELECT *
FROM Players P
JOIN Games G ON G.id_player = P.id;
GO