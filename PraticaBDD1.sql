DROP DATABASE IF EXISTS oficina_pratica;
CREATE DATABASE IF NOT EXISTS oficina_pratica;
USE oficina_pratica;

-- 1º DDL: Criação das Tabelas --

CREATE TABLE cliente (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    email VARCHAR(100)
);

CREATE TABLE veiculo (
    id_veiculo INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    modelo VARCHAR(80) NOT NULL,
    placa VARCHAR(10) NOT NULL,
    id_cliente INT,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);

CREATE TABLE ordem_servico (
    id_ordem INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    data_abertura DATE NOT NULL,
    status_ordem VARCHAR(30) NOT NULL,
    valor_total DECIMAL(10,2),
    id_veiculo INT,
    FOREIGN KEY (id_veiculo) REFERENCES veiculo(id_veiculo)
);


-- 2º DML: Manipulação de Dados --

INSERT INTO cliente (id_cliente, nome, telefone, email) VALUES (1, 'Claudio', '7458558','claudio@gmail.com');
INSERT INTO cliente (id_cliente, nome, telefone, email) VALUES (2, 'Ana', '7785462','ana@gmail.com');
INSERT INTO cliente (id_cliente, nome, telefone, email) VALUES (3, 'Vanessa', '76655884','nessa@gmail.com');
INSERT INTO cliente (id_cliente, nome, telefone, email) VALUES (4, 'Valentin', '545123866','valentin@gmail.com');
INSERT INTO cliente (id_cliente, nome, telefone, email) VALUES (5, 'Vivian', '45468482','vivi@gmail.com');

INSERT INTO veiculo (id_veiculo, id_cliente, modelo, placa) VALUES (1, '2', 'Voyage','AXT-125');
INSERT INTO veiculo (id_veiculo, id_cliente, modelo, placa) VALUES (2, '4', 'Virtus','WWA-587');
INSERT INTO veiculo (id_veiculo, id_cliente, modelo, placa) VALUES (3, '1', 'Nivus','ABC-123');
INSERT INTO veiculo (id_veiculo, id_cliente, modelo, placa) VALUES (4, '1', 'Prisma','ADD-524');

INSERT INTO ordem_servico (id_ordem, id_veiculo, status_ordem, valor_total, data_abertura) VALUES (1, 1, 'AGUARDANDO', 750.00, '2026-12-19');
INSERT INTO ordem_servico (id_ordem, id_veiculo, status_ordem, valor_total, data_abertura) VALUES (2, 3, 'AGENDADO', 1100.50, '2026-12-16');

-- Atalizando Status --
UPDATE ordem_servico
SET status_ordem = 'CONCLUÍDO'
WHERE id_ordem = 1;

-- Deletando cliente sem vículo vinculado --
DELETE FROM cliente 
WHERE id_cliente = 5;

-- 3º INNER JOIN --

SELECT c.nome, v.modelo, v.placa, o.status_ordem
FROM cliente c

INNER JOIN veiculo v
ON v.id_cliente = c.id_cliente

INNER JOIN ordem_servico o
ON o.id_veiculo = v.id_veiculo; 

-- 4º LEFT JOIN --

SELECT c.nome, v.modelo, v.placa
FROM cliente c

LEFT JOIN veiculo v
ON v.id_cliente = c.id_cliente;

-- 5º RIGHT JOIN --

SELECT o.id_ordem, o.data_abertura, o.status_ordem, v.modelo
FROM veiculo v 

RIGHT JOIN ordem_servico o
ON o.id_veiculo = v.id_veiculo;

-- 6º FUNCTION --

DELIMITER $$

    CREATE FUNCTION fn_calcular_desconto (
        p_valor DECIMAL(10,2),
        p_percentual DECIMAL(5,2)
    )
    RETURNS DECIMAL(10,2)

    DETERMINISTIC

    BEGIN

        RETURN p_valor * p_percentual / 100;

    END $$

DELIMITER ;

SELECT fn_calcular_desconto(1100.50, 20) AS  valor_desconto;

-- 7º PROCEDURE com IN --

DELIMITER $$

    CREATE PROCEDURE sp_atualizar_status (
        IN p_id_ordem INT,
        IN p_novo_status VARCHAR(30)
    )

    BEGIN

        UPDATE ordem_servico
        SET status_ordem = p_novo_status
        WHERE id_ordem = p_id_ordem;

    END $$

DELIMITER ;

CALL sp_atualizar_status(2, 'REMARCADO');

SELECT * FROM ordem_servico;

-- 8º PROCEDURE com OUT --

DELIMITER $$

CREATE PROCEDURE sp_contar_ordem (
    OUT p_total INT 
)
BEGIN

SELECT COUNT(*) INTO p_total
FROM ordem_servico;

END $$

DELIMITER ;

CALL sp_contar_ordem(@total);
SELECT @total AS ordens_cadastradas;
