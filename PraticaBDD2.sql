DROP DATABASE IF EXISTS clinica_veterinaria;
CREATE DATABASE IF NOT EXISTS clinica_veterinaria;
USE clinica_veterinaria;

-- Questão 1 — DDL: Criação das tabelas --

CREATE TABLE tutor (
    id_tutor INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    nome_tutor VARCHAR(100) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    email VARCHAR(100)
);

CREATE TABLE animal (
    id_animal INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    nome_animal VARCHAR(80) NOT NULL,
    especie VARCHAR(50) NOT NULL,
    idade INT,
    id_tutor INT,
    FOREIGN KEY (id_tutor) REFERENCES tutor(id_tutor)
);

CREATE TABLE consulta (
    id_consulta INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    data_consulta DATE NOT NULL,
    valor_consulta DECIMAL(10,2),
    id_animal INT,
    FOREIGN KEY (id_animal) REFERENCES animal(id_animal)
);

    ALTER TABLE consulta
    ADD diagnostico VARCHAR(200);


-- Questão 2 — DML: Manipulação de dados --

INSERT INTO tutor (id_tutor, nome_tutor, telefone, email) VALUES (1, 'Jenifer', '71985247895', 'jenii@gmail.com');
INSERT INTO tutor (id_tutor, nome_tutor, telefone, email) VALUES (2, 'Lara', '71912345678', 'lara@gmail.com');
INSERT INTO tutor (id_tutor, nome_tutor, telefone, email) VALUES (3, 'Rafael', '71925849631', 'fael@gmail.com');
INSERT INTO tutor (id_tutor, nome_tutor, telefone, email) VALUES (4, 'Felipe', '71912548965', 'fp@gmail.com');
INSERT INTO tutor (id_tutor, nome_tutor, telefone, email) VALUES (5, 'Amanda', '71985217412', 'amanda@gmail.com');

INSERT INTO animal (id_animal, id_tutor, nome_animal, especie, idade) VALUES (1, 2, 'Chico Dolar', 'Cachorro', 2);
INSERT INTO animal (id_animal, id_tutor, nome_animal, especie, idade) VALUES (2, 2, 'Luiza Sonsa', 'Cachorro', 3);
INSERT INTO animal (id_animal, id_tutor, nome_animal, especie, idade) VALUES (3, 4, 'Armandinho', 'Papagaio', 1);
INSERT INTO animal (id_animal, id_tutor, nome_animal, especie, idade) VALUES (4, 4, 'Bella Haddid', 'Gato', 4);
INSERT INTO animal (id_animal, id_tutor, nome_animal, especie, idade) VALUES (5, 1, 'Bebê', 'Gato', 2);

INSERT INTO consulta (id_consulta, id_animal, diagnostico, valor_consulta, data_consulta) VALUES (1, 2, 'Patinha trazeira esquerda quebrada', 250.90, '2026-12-15');
INSERT INTO consulta (id_consulta, id_animal, diagnostico, valor_consulta, data_consulta) VALUES (2, 4, 'Infecção', 355.90, '2026-12-17');
INSERT INTO consulta (id_consulta, id_animal, diagnostico, valor_consulta, data_consulta) VALUES (3, 5, 'Unha encravada', 99.90, '2026-12-19');

-- Atualizando valor --
UPDATE consulta 
SET valor_consulta = 105.80
WHERE id_consulta = 3;

-- Deletando tutor sem animal vinculado --
DELETE FROM tutor
WHERE id_tutor = 5;

-- Questão 3 — INNER JOIN --

SELECT t.nome_tutor, a.nome_animal, a.especie, c.data_consulta, c.diagnostico
FROM tutor t

INNER JOIN animal a
ON a.id_tutor = t.id_tutor

INNER JOIN consulta c
ON c.id_animal = a.id_animal;


-- Questão 4 — LEFT JOIN --
SELECT t.nome_tutor, a.nome_animal, a.especie
FROM tutor t

LEFT JOIN animal a
ON a.id_tutor = t.id_tutor;

-- Questão 5 — RIGHT JOIN --
SELECT c.id_consulta, c.data_consulta, c.diagnostico, a.nome_animal
FROM animal a

RIGHT JOIN consulta c
ON c.id_animal = a.id_animal;

-- Questão 6 — FUNCTION --
DELIMITER $$

    CREATE FUNCTION fn_calcular_valor_final(
        p_valor DECIMAL(10,2),
        p_desconto DECIMAL(5,2)
    )

    RETURNS DECIMAL(10,2)

    DETERMINISTIC 

    BEGIN

        RETURN p_valor - (p_valor * p_desconto / 100);

    END $$

DELIMITER ;

SELECT fn_calcular_valor_final(355.90, 20) AS valor_com_desconto;

-- Questão 7 — PROCEDURE com IN --

DELIMITER $$

    CREATE PROCEDURE sp_atualizar_diagnostico(
        IN p_id_consulta INT,
        IN p_novo_diagnostico VARCHAR(200)
    )

    BEGIN 

        UPDATE consulta
        SET diagnostico = p_novo_diagnostico
        WHERE id_consulta = p_id_consulta;


    END $$

DELIMITER ;

CALL sp_atualizar_diagnostico(1,'Remover gesso');
SELECT * FROM consulta;

-- Questão 8 — PROCEDURE com OUT --

DELIMITER $$

    CREATE PROCEDURE sp_total_consultas(
        OUT p_quantidade INT
    )

    BEGIN 

        SELECT COUNT(*) INTO p_quantidade
        FROM consulta;

    END $$

DELIMITER ;

CALL sp_total_consultas(@total);
SELECT @total AS quantidade_consultas;