
-- *PARTE 1: DDL e DML Essencial* --

-- 1º Estrutura e Relacionamentos - DDL --
CREATE TABLE ciclista (
  id_ciclista INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
  nome VARCHAR(120) NOT NULL,
  telefone VARCHAR(20) NOT NULL
);

CREATE TABLE manutencao_ebike (
  id_manutencao INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
  descricao VARCHAR(120) NOT NULL,
  valor_base DECIMAL(10,2) NOT NULL
);

CREATE TABLE ordem_revisao (
  id_ordem INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
  data_abertura DATE NOT NULL,
  status_ordem VARCHAR(30) NOT NULL,
  id_ciclista INT NOT NULL,
  id_manutencao INT NOT NULL,
  FOREIGN KEY (id_ciclista) REFERENCES ciclista(id_ciclista),
  FOREIGN KEY (id_manutencao) REFERENCES manutencao_ebike(id_manutencao)
);

-- Alteração da tabela ordem_revisao --
ALTER TABLE ordem_revisao
ADD observacoes VARCHAR(255);

-- 2º Carga, Atualização e Exclusão com Segurança - DML --
INSERT INTO ciclista (id_ciclista, nome, telefone) VALUES (1, 'Adriane', '7198524138');
INSERT INTO ciclista (id_ciclista, nome, telefone) VALUES (2, 'Keyse', '71912345678');
INSERT INTO ciclista (id_ciclista, nome, telefone) VALUES (3, 'Lara', '71945784521');

INSERT INTO manutencao_ebike (id_manutencao, descricao, valor_base) VALUES (1, 'revisão desistema elétrico', 105.90);
INSERT INTO manutencao_ebike (id_manutencao, descricao, valor_base) VALUES (2, 'sangria de freio hidráulico', 110.99);
INSERT INTO manutencao_ebike (id_manutencao, descricao, valor_base) VALUES (3, 'diagnóstico de bateria', 100.00);
INSERT INTO manutencao_ebike (id_manutencao, descricao, valor_base) VALUES (4, 'Ajuste de freio', 85.00);

INSERT INTO ordem_revisao (id_ordem, id_ciclista, id_manutencao, status_ordem, observacoes, data_abertura) VALUES (1, 2, 3, 'AGUARDANDO', 'Bike aro 20', '2026-12-15');
INSERT INTO ordem_revisao (id_ordem, id_ciclista, id_manutencao, status_ordem, observacoes, data_abertura) VALUES (2, 3, 1, 'CONFIRMADO', 'Bike aro 23', '2026-12-16');

-- Deletando serviço com do id 2 --
DELETE FROM manutencao_ebike
WHERE id_manutencao = 2;

-- Atualizando valor do serviço --
UPDATE manutencao_ebike
SET valor_base = 90.90
WHERE id_manutencao = 3;

-- Atualizando status da ordem de serviço --
UPDATE ordem_revisao
SET status_ordem = 'CONFIRMADO'
WHERE id_ordem = 1;


-- *PARTE 2: Consultas com JOIN - DQL* --

-- 3º INNER JOIN - Ordens Consolidadas --
SELECT o.id_ordem, c.nome, m.descricao, m.valor_base, o.status_ordem
FROM ciclista c

INNER JOIN ordem_revisao o
ON o.id_ciclista = c.id_ciclista

INNER JOIN manutencao_ebike m
ON m.id_manutencao = o.id_manutencao;

-- 4º LEFT JOIN - Ciclistas com ou sem Ordem --
SELECT c.nome, c.telefone, o.id_ordem, o.status_ordem
FROM ciclista c

LEFT JOIN ordem_revisao o
ON o.id_ciclista = c.id_ciclista;

-- 5º RIGHT JOIN - Manutenções com ou sem Ordem --
SELECT m.descricao, m.valor_base, o.id_ordem, o.status_ordem
FROM ordem_revisao o

RIGHT JOIN manutencao_ebike m
ON m.id_manutencao = o.id_manutencao;


-- *Parte 3: FUNCTION e PROCEDURE* --

--6º Criação de FUNCTION --

DELIMITER $$

  CREATE FUNCTION fn_com_desconto (
    p_valor DECIMAL(10,2),
    p_percentual DECIMAL(5,2)
  )
  RETURNS DECIMAL(10,2)

  DETERMINISTIC

  BEGIN

    RETURN p_valor - (p_valor * p_percentual / 100);

  END $$

DELIMITER ;

SELECT fn_com_desconto(90.90, 10);


-- 7º Criação de PROCEDURE --

DELIMITER $$

  CREATE PROCEDURE sp_atualizar_status_odem (
    IN p_id_ordem INT,
    IN p_novo_status VARCHAR(30)
  )

  BEGIN

    UPDATE ordem_revisao 
    SET status_ordem = p_novo_status
    WHERE id_ordem = p_id_ordem;

  END $$

DELIMITER ;

CALL sp_atualizar_status_odem(1,'DESISTÊNCIA');

SELECT * FROM ordem_revisao;


