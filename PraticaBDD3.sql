DROP DATABASE IF EXISTS hotel_horizonte;
CREATE DATABASE IF NOT EXISTS hotel_horizonte;
USE hotel_horizonte;

-- Parte 1 — DDL: Criação do banco de dados --

CREATE TABLE categoria_quarto (
  id_categoria INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
  nome_categoria VARCHAR(50) NOT NULL UNIQUE,
  descricao VARCHAR(150),
  valor_diaria DECIMAL (10,2) NOT NULL
);

CREATE TABLE hospede (
  id_hospede INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
  nome_hospede VARCHAR(100) NOT NULL,
  cpf VARCHAR(14) NOT NULL UNIQUE,
  telefone VARCHAR(20) NOT NULL,
  email VARCHAR(100) 
);

CREATE TABLE quarto (
  id_quarto INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
  numero INT NOT NULL UNIQUE,
  andar INT,
  capacidade INT NOT NULL,
  status_quarto VARCHAR(30) NOT NULL,
  id_categoria INT NOT NULL,
  FOREIGN KEY (id_categoria) REFERENCES categoria_quarto(id_categoria)
);

CREATE TABLE funcionario (
  id_funcionario INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
  nome_funcionario VARCHAR(100) NOT NULL,
  cargo VARCHAR(50) NOT NULL,
  salario DECIMAL(10,2)
);

CREATE TABLE reserva (
  id_reserva INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
  data_checkin DATE NOT NULL,
  data_checkout DATE NOT NULL,
  quantidade_hospedes INT NOT NULL,
  status_reserva VARCHAR(30) NOT NULL,
  id_hospede INT NOT NULL,
  id_quarto INT NOT NULL,
  id_funcionario INT NOT NULL,
  FOREIGN KEY (id_hospede) REFERENCES hospede(id_hospede),
  FOREIGN KEY (id_quarto) REFERENCES quarto(id_quarto),
  FOREIGN KEY (id_funcionario) REFERENCES funcionario(id_funcionario)
);

CREATE TABLE servico_adicional (
  id_servico INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
  nome_servico VARCHAR(80) NOT NULL,
  preco DECIMAL(10,2) NOT NULL
);

CREATE TABLE reserva_servico (
  id_reserva_servico INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
  id_reserva INT NOT NULL,
  id_servico INT NOT NULL,
  quantidade INT NOT NULL,
  FOREIGN KEY (id_reserva) REFERENCES reserva(id_reserva),
  FOREIGN KEY (id_servico) REFERENCES servico_adicional(id_servico)
);

-- Parte 2 — DML: Manipulação de dados --

INSERT INTO categoria_quarto (id_categoria, nome_categoria, descricao, valor_diaria) VALUES (1, 'Econômico', 'Quarto básico', 150.00);
INSERT INTO categoria_quarto (id_categoria, nome_categoria, descricao, valor_diaria) VALUES (2, 'Standard', 'Quarto intermediário', 220.00);
INSERT INTO categoria_quarto (id_categoria, nome_categoria, descricao, valor_diaria) VALUES (3, 'Luxo', 'Quarto com varanda', 350.00);
INSERT INTO categoria_quarto (id_categoria, nome_categoria, descricao, valor_diaria) VALUES (4, 'Premium', 'Suíte com hidromassagem', 550.00);
INSERT INTO categoria_quarto (id_categoria, nome_categoria, descricao, valor_diaria) VALUES (6, 'Teste', 'categoria teste', 155.00);

INSERT INTO hospede (id_hospede, nome_hospede, cpf, telefone, email) VALUES (1, 'Ana Oliveira', '111.111.111-11', '71999990001', 'ana@email.com');
INSERT INTO hospede (id_hospede, nome_hospede, cpf, telefone, email) VALUES (2, 'Bruno Costa', '222.222.222-22', '71988880002', 'bruno@email.com');
INSERT INTO hospede (id_hospede, nome_hospede, cpf, telefone, email) VALUES (3, 'Camila Santos', '333.333.333-33', '71977770003', 'camila@email.com');
INSERT INTO hospede (id_hospede, nome_hospede, cpf, telefone, email) VALUES (4, 'Diego Almeida', '444.444.444-44', '71966660004', 'diego@email.com');
INSERT INTO hospede (id_hospede, nome_hospede, cpf, telefone, email) VALUES (5, 'Fernanda Lima', '555.555.555-55', '71955550005', 'fernanda@email.com');
INSERT INTO hospede (id_hospede, nome_hospede, cpf, telefone, email) VALUES (6, 'Hospede Teste', '666.666.666-66', '71966660006', 'teste@email.com');

INSERT INTO quarto (id_quarto, numero, andar, capacidade, status_quarto, id_categoria) VALUES (1, 101, 1, 2, 'DISPONÍVEL', 1);
INSERT INTO quarto (id_quarto, numero, andar, capacidade, status_quarto, id_categoria) VALUES (2, 102, 1, 3, 'OCUPADO', 2);
INSERT INTO quarto (id_quarto, numero, andar, capacidade, status_quarto, id_categoria) VALUES (3, 201, 2, 2, 'DISPONÍVEL', 3);
INSERT INTO quarto (id_quarto, numero, andar, capacidade, status_quarto, id_categoria) VALUES (4, 202, 2, 4, 'OCUPADO', 4);
INSERT INTO quarto (id_quarto, numero, andar, capacidade, status_quarto, id_categoria) VALUES (5, 301, 3, 2, 'MANUTENÇÃO', 2);
INSERT INTO quarto (id_quarto, numero, andar, capacidade, status_quarto, id_categoria) VALUES (6, 302, 3, 3, 'DISPONÍVEL', 3);

INSERT INTO funcionario (id_funcionario, nome_funcionario, cargo, salario) VALUES (1, 'Rafael Mendes', 'Recepicionista', 2200.00);
INSERT INTO funcionario (id_funcionario, nome_funcionario, cargo, salario) VALUES (2, 'Juliana Rocha', 'Gerente', 4500.00);
INSERT INTO funcionario (id_funcionario, nome_funcionario, cargo, salario) VALUES (3, 'Marcos Silva', 'Recepicionista', 2300.00);

INSERT INTO servico_adicional (id_servico, nome_servico, preco) VALUES (1, 'Café da manhã', 35.00);
INSERT INTO servico_adicional (id_servico, nome_servico, preco) VALUES (2, 'Lavanderia', 25.00);
INSERT INTO servico_adicional (id_servico, nome_servico, preco) VALUES (3, 'Estacionamento', 30.00);
INSERT INTO servico_adicional (id_servico, nome_servico, preco) VALUES (4, 'SPA', 120.00);
INSERT INTO servico_adicional (id_servico, nome_servico, preco) VALUES (5, 'Serviço de quarto', 40.00);
INSERT INTO servico_adicional (id_servico, nome_servico, preco) VALUES (6, 'Serviço TESTE', 10.00);

INSERT INTO reserva (id_reserva, data_checkin, data_checkout, quantidade_hospedes, status_reserva, id_hospede, id_quarto, id_funcionario) VALUES (1, '2026-12-20', '2026-12-23', 2, 'CONFIRMADA', 1, 1, 1);
INSERT INTO reserva (id_reserva, data_checkin, data_checkout, quantidade_hospedes, status_reserva, id_hospede, id_quarto, id_funcionario) VALUES (2, '2026-12-21', '2026-12-24', 2, 'EM ANDAMENTO', 2, 2, 3);
INSERT INTO reserva (id_reserva, data_checkin, data_checkout, quantidade_hospedes, status_reserva, id_hospede, id_quarto, id_funcionario) VALUES (3, '2026-12-22', '2026-12-25', 2, 'CONFIRMADA', 3, 3, 1);
INSERT INTO reserva (id_reserva, data_checkin, data_checkout, quantidade_hospedes, status_reserva, id_hospede, id_quarto, id_funcionario) VALUES (4, '2026-12-23', '2026-12-26', 3, 'CANCELADA', 4, 6, 3);
INSERT INTO reserva (id_reserva, data_checkin, data_checkout, quantidade_hospedes, status_reserva, id_hospede, id_quarto, id_funcionario) VALUES (5, '2026-12-24', '2026-12-28', 2, 'CONFIRMADA', 5, 4, 1);

INSERT INTO reserva_servico (id_reserva_servico, id_reserva, id_servico, quantidade) VALUES (1, 1, 1, 2);
INSERT INTO reserva_servico (id_reserva_servico, id_reserva, id_servico, quantidade) VALUES (2, 1, 3, 1);
INSERT INTO reserva_servico (id_reserva_servico, id_reserva, id_servico, quantidade) VALUES (3, 2, 2, 2);
INSERT INTO reserva_servico (id_reserva_servico, id_reserva, id_servico, quantidade) VALUES (4, 2, 5, 1);
INSERT INTO reserva_servico (id_reserva_servico, id_reserva, id_servico, quantidade) VALUES (5, 3, 4, 1);
INSERT INTO reserva_servico (id_reserva_servico, id_reserva, id_servico, quantidade) VALUES (6, 3, 1, 2);
INSERT INTO reserva_servico (id_reserva_servico, id_reserva, id_servico, quantidade) VALUES (7, 5, 3, 1);
INSERT INTO reserva_servico (id_reserva_servico, id_reserva, id_servico, quantidade) VALUES (8, 5, 4, 2);

-- Atualizando telefone --
UPDATE hospede
SET telefone = '71912345678'
WHERE id_hospede = 1;

-- Atualizando Salário --
UPDATE funcionario
SET salario = salario + (salario * 0.08 );

-- Atualizando status do quarto 301 --
UPDATE quarto 
SET status_quarto = 'DISPONÍVEL'
WHERE id_quarto = 5;

-- Atualizar status da reserva 4 --
UPDATE reserva
SET status_reserva = 'EM ANÁLISE'
WHERE id_reserva = 4;

-- Excluindo serviço sem registro --
DELETE FROM servico_adicional
WHERE id_servico = 6;

SELECT * FROM servico_adicional;

-- Parte 3 — JOINs: Consultas relacionais --

-- INNER JOIN --
SELECT
  c.nome_categoria,
  c.descricao,
  c.valor_diaria,
  q.numero,
  q.status_quarto
FROM quarto q
INNER JOIN categoria_quarto c ON c.id_categoria = q.id_categoria;

SELECT 
  r.id_reserva,
  h.nome_hospede,
  q.numero,
  c.nome_categoria,
  f.nome_funcionario,
  r.status_reserva
FROM reserva r
INNER JOIN hospede h ON h.id_hospede = r.id_hospede
INNER JOIN quarto q ON q.id_quarto = r.id_quarto
INNER JOIN categoria_quarto c ON c.id_categoria = q.id_categoria
INNER JOIN funcionario f ON f.id_funcionario = r.id_funcionario;

SELECT 
  r.id_reserva AS numero_reserva,
  h.nome_hospede,
  s.nome_servico,
  rs.quantidade,
  s.preco AS preco_unitario,
  (rs.quantidade * s.preco) AS valor_total
FROM reserva_servico rs
INNER JOIN reserva r ON rs.id_reserva = r.id_reserva
INNER JOIN hospede h ON r.id_hospede = h.id_hospede
INNER JOIN servico_adicional s ON rs.id_servico = s.id_servico;


-- LEFT JOIN --
SELECT
  r.id_reserva,
  h.nome_hospede
FROM hospede h
LEFT JOIN reserva r ON r.id_hospede = h.id_hospede;

-- RIGHT JOIN --
SELECT
  c.nome_categoria, 
  q.numero
FROM quarto q
RIGHT JOIN categoria_quarto c ON c.id_categoria = q.id_categoria;

-- Desafio --
SELECT
  h.nome_hospede,
  r.status_reserva
FROM hospede h 
INNER JOIN reserva r ON h.id_hospede = r.id_hospede
WHERE status_reserva = 'CONFIRMADA';

-- Parte 4 — FUNCTIONS: Funções armazenadas --

-- Cálculo de desconto --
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

-- Cálculo de hospedagem --
DELIMITER $$

  CREATE FUNCTION fn_calcular_diarias (
    p_data_entrada DATE,
    p_data_saida DATE,
    P_valor_diaria DECIMAL(10,2)
  )

  RETURNS DECIMAL(10,2)

  DETERMINISTIC

  BEGIN

    RETURN DATEDIFF(p_data_saida, p_data_entrada) * p_valor_diaria;

  END $$

DELIMITER ;

SELECT fn_calcular_desconto(350, 10) AS valor_do_desconto;
SELECT fn_calcular_diarias('2026-12-21', '2026-12-24', 220.00) AS valor_diarias;


-- Parte 5 — PROCEDURES: Procedimentos armazenados --

-- PROCEDURE IN --
DELIMITER $$
  
  CREATE PROCEDURE sp_atualizar_status_reserva (
    IN p_id_reserva INT,
    IN p_novo_status VARCHAR(30)
  )

  BEGIN 

    UPDATE reserva
    SET status_reserva = p_novo_status
    WHERE id_reserva = p_id_reserva;

  END $$


DELIMITER ;  

-- PROCEDURE OUT --
DELIMITER $$

  CREATE PROCEDURE sp_consultar_reservas_hospede (
    IN p_id_hospede INT,
    OUT p_quantidade_reserva INT
  )

  BEGIN

    SELECT COUNT(*) INTO p_quantidade_reserva 
    FROM reserva
    WHERE id_hospede =  p_id_hospede;

  END $$  

DELIMITER ;

-- PROCEDURE INOUT -- 
DELIMITER $$

  CREATE PROCEDURE sp_aplicar_taxa (
    INOUT p_valor_taxa DECIMAL(10,2)
  )

  BEGIN

  SET p_valor_taxa = p_valor_taxa + (p_valor_taxa * 0.10);

  END $$


DELIMITER ;

CALL sp_atualizar_status_reserva(2, 'CONFIRMADA');
SELECT * FROM reserva;

CALL sp_consultar_reservas_hospede(2,@total);
SELECT @total AS quantidade_reserva;

SET @taxa = 159.90;
CALL sp_aplicar_taxa(@taxa);
SELECT @taxa AS valor_com_taxa;
