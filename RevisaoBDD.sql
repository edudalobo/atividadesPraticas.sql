DROP DATABASE IF EXISTS db_oficina; -- DROP: exclui uma DATABASE caso ela já exista --
CREATE DATABASE IF NOT EXISTS db_oficina; -- CREATE: cria uma DATABASE caso ela não exista --
USE db_oficina; -- USE: utiliza e salva todas as informações na DATABASE informada --

-- *PARTE 1: DDL E DML ESSENCIAL*--

-- Criando tabela cliente --
CREATE TABLE cliente (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    nome VARCHAR(120) NOT NULL,
    telefone VARCHAR(20) NOT NULL
);

-- Criando tabela servico --
CREATE TABLE servico (
    id_servico INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    descricao VARCHAR(120) NOT NULL,
    valor_base DECIMAL(10,2) NOT NULL
);

-- Criando tabela ordem_servico --
CREATE TABLE ordem_servico (
    id_os INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    data_abertura DATE NOT NULL,
    status_os VARCHAR(30) NOT NULL,
    id_cliente INT NOT NULL,
    id_servico INT NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
    FOREIGN KEY (id_servico) REFERENCES servico(id_servico)
);

-- Alterando da tabela ordem_servico --
ALTER TABLE ordem_servico
ADD observacoes VARCHAR(255);

-- Inserindo clientes --
INSERT INTO cliente(nome, telefone) VALUES ('Claudio', '719852478');
INSERT INTO cliente(nome, telefone) VALUES ('Magna', '71986457845');
INSERT INTO cliente(nome, telefone) VALUES ('Gabriela', '71978451236');

-- Inserindo serviços --
INSERT INTO servico(descricao, valor_base) VALUES ('Revisao Completa', 750.00 );
INSERT INTO servico(descricao, valor_base) VALUES ('Troca de Oleo', 99.99 );
INSERT INTO servico(descricao, valor_base) VALUES ('Alinhamento', 110.50 );

-- Inserindo ordem de serviços --
INSERT INTO ordem_servico(id_cliente, id_servico, status_os, observacoes, data_abertura)
VALUES (1, 2, 'Aguardando', 'Aguardando confirmação do cliente', '2026-12-15');

INSERT INTO ordem_servico(id_cliente, id_servico, status_os, observacoes, data_abertura)
VALUES (3, 1, 'Confirmado', 'Cliente chegará as 10;00hr', '2026-12-16');

-- Alterando valor do serviço 1 (Revisão Completa) --
UPDATE servico
SET valor_base = 730.99 WHERE id_servico = 1;

-- Alterando status da ordem de serviço 2 --
UPDATE ordem_servico
SET status_os = 'Confirmado' WHERE id_os = 2;

-- Deletando cliente 2 --
DELETE FROM cliente WHERE id_cliente = 2; -- A cláusula WHERE é importante para que não ocorra o risco de nenhuma alteração ou exclusão acidental de todos os dados de uma tabela de uma vez só! --

-- *PARTE 2: CONSULTAS COM JOIN* -- 

-- Consulta INNER JOIN --
SELECT os.id_os, c.nome, s.descricao, s.valor_base, os.status_os
FROM ordem_servico os

INNER JOIN cliente c
ON os.id_cliente = c.id_cliente

INNER JOIN servico s
ON os.id_servico = s.id_servico;

-- Consulta LEFT JOIN --
SELECT c.nome, c.telefone, os.id_os, os.status_os
FROM cliente c

LEFT JOIN ordem_servico os
ON c.id_cliente = os.id_cliente;

-- Consulta RIGTH JOIN --
SELECT s.descricao, s.valor_base, os.id_os, os.status_os
FROM ordem_servico os

RIGHT JOIN servico s 
ON s.id_servico = os.id_servico;

-- *PARTE 3: FUNCTION E PROCEDURE* --


-- Criando função para calcular um valor com desconto --
DELIMITER //

CREATE FUNCTION fn_valor_com_desconto (
    p_valor DECIMAL(10,2),
    p_percentual DECIMAL(5,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC 
BEGIN

    DECLARE valor_desconto DECIMAL(10,2);

    SET valor_desconto = p_valor - (p_valor * p_percentual / 100);
    
    RETURN valor_desconto;

END //

DELIMITER ;

SELECT fn_valor_com_desconto(110.50, 20);


-- Criando um procedimento para atualizar status da ordem de serviço --
DELIMITER //

CREATE PROCEDURE sp_atualizar_status_os(
    IN p_id_os INT,
    IN p_novo_status VARCHAR(30)
)

BEGIN 
    UPDATE ordem_servico
    SET status_os = p_novo_status
    WHERE id_os = p_id_os;

END //

DELIMITER ;

CALL sp_atualizar_status_os(1, 'Remarcado');

-- Checando atualização do  status da ordem de serviço --
SELECT * FROM ordem_servico;
