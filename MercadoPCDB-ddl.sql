-- =========================================================================
-- ARQUIVO: MercadoPCDB-ddl.sql
-- PROJETO: Mercadinho de Vendas no Varejo - Piquiri Celeste
-- DESCRIÇÃO: Definição da Estrutura do Banco de Dados (DDL) com Atributos Derivados
-- =========================================================================

DROP DATABASE IF EXISTS MercadoPC;
CREATE DATABASE MercadoPC
    DEFAULT CHARACTER SET utf8mb4
    -- define o alfabeto padrão da base de dados
    DEFAULT COLLATE utf8mb4_unicode_ci;
    -- define as regras de comparação e ordenação dos textos (WHERE e ORDER BY). 
    -- Garante a ordem alfabética correta com acentos (unicode) e ignora diferenças 
    -- entre maiúsculas e minúsculas (ci = case insensitive).

USE MercadoPC;

-- =========================================================================
-- 1. TABELA CATEGORIA (Entidade Forte)
-- =========================================================================
CREATE TABLE Categoria (
    idCategoria INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nomeCategoria VARCHAR(60) NOT NULL,
    descricao VARCHAR(200) NOT NULL,
    corredor VARCHAR(20) NOT NULL DEFAULT 'Corredor Geral',
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT pk_categoria PRIMARY KEY (idCategoria),
    CONSTRAINT uq_categoria_nome UNIQUE (nomeCategoria)
);

-- =========================================================================
-- 2. TABELA FORNECEDOR (Entidade Forte)
-- =========================================================================
CREATE TABLE Fornecedor (
    idFornecedor INT UNSIGNED NOT NULL AUTO_INCREMENT,
    razaoSocial VARCHAR(120) NOT NULL,
    cnpj CHAR(14) NOT NULL,
    telefone VARCHAR(15) NOT NULL,
    email VARCHAR(100) NOT NULL,
    CONSTRAINT pk_fornecedor PRIMARY KEY (idFornecedor),
    CONSTRAINT uq_fornecedor_cnpj UNIQUE (cnpj),
    CONSTRAINT uq_fornecedor_email UNIQUE (email),
    CONSTRAINT chk_fornecedor_cnpj CHECK (CHAR_LENGTH(cnpj) = 14)
);

-- =========================================================================
-- 3. TABELA FUNCIONARIO (Entidade Forte)
-- =========================================================================
CREATE TABLE Funcionario (
    idFuncionario INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nome VARCHAR(125) NOT NULL,
    cpf CHAR(11) NOT NULL,
    cargo VARCHAR(50) NOT NULL DEFAULT 'Operador de Caixa',
    turno ENUM('Manhã', 'Tarde', 'Noite') NOT NULL,
    -- ENUM é um tipo de dado de texto que restringe uma coluna a uma lista fixa de valores válidos, 
    -- bloqueando qualquer opção fora dela e padronizando os registos.
    salario DECIMAL(10, 2) NOT NULL,
    CONSTRAINT pk_funcionario PRIMARY KEY (idFuncionario),
    CONSTRAINT uq_funcionario_cpf UNIQUE (cpf),
    CONSTRAINT chk_funcionario_cpf CHECK (CHAR_LENGTH(cpf) = 11),
    CONSTRAINT chk_funcionario_salario CHECK (salario >= 1412.00)
);

-- =========================================================================
-- 4. TABELA CLIENTE (Entidade Forte - Base Original Expandida)
-- =========================================================================
CREATE TABLE Cliente (
    CPF VARCHAR(11) NOT NULL,
    nome VARCHAR(125) NOT NULL,
    telefone VARCHAR(15) NOT NULL,
    dataNascimento DATE NOT NULL,
    dataCadastro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- TIMESTAMP guarda data e hora completas (AAAA-MM-DD HH:MM:SS) de um registo e 
    -- pode preencher-se automaticamente com DEFAULT CURRENT_TIMESTAMP, ajustando-se 
    -- ao fuso horário do servidor.
    pontosFidelidade INT UNSIGNED NOT NULL DEFAULT 0,
    CONSTRAINT pk_cliente PRIMARY KEY (CPF),
    CONSTRAINT chk_cliente_cpf CHECK (CHAR_LENGTH(CPF) = 11)
);

-- =========================================================================
-- 5. TABELA PRODUTO (Entidade Fraca / Dependente de Categoria e Fornecedor)
-- =========================================================================
CREATE TABLE Produto (
    idProduto INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nomeProduto VARCHAR(100) NOT NULL,
    classe VARCHAR(40) NOT NULL,
    precoUnitario DECIMAL(10, 2) NOT NULL,
    estoqueAtual INT UNSIGNED NOT NULL DEFAULT 0,
    idCategoria INT UNSIGNED NOT NULL,
    idFornecedor INT UNSIGNED NOT NULL,
    CONSTRAINT pk_produto PRIMARY KEY (idProduto),
    CONSTRAINT fk_produto_categoria
        FOREIGN KEY (idCategoria) REFERENCES Categoria(idCategoria),
    CONSTRAINT fk_produto_fornecedor
        FOREIGN KEY (idFornecedor) REFERENCES Fornecedor(idFornecedor),
    CONSTRAINT chk_produto_preco CHECK (precoUnitario > 0)
);

-- =========================================================================
-- 6. TABELA COMPRA (Lado "N" do Relacionamento 1:N com Cliente e Funcionario)
-- valorTotal é um ATRIBUTO DERIVADO (calculado pela soma dos subtotais em ItemCompra)
-- =========================================================================
CREATE TABLE Compra (
    idCompra INT UNSIGNED NOT NULL,
    dataCompra DATE NOT NULL,
    horaCompra TIME NOT NULL DEFAULT '08:00:00',
    valorTotal DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    statusCompra ENUM('Aberta', 'Finalizada', 'Cancelada') NOT NULL DEFAULT 'Finalizada',
    CPF VARCHAR(11) NOT NULL,
    idFuncionario INT UNSIGNED NOT NULL,
    CONSTRAINT pk_compra PRIMARY KEY (idCompra),
    CONSTRAINT fk_cliente
        FOREIGN KEY (CPF) REFERENCES Cliente(CPF),
    CONSTRAINT fk_compra_funcionario
        FOREIGN KEY (idFuncionario) REFERENCES Funcionario(idFuncionario),
    CONSTRAINT chk_compra_total CHECK (valorTotal >= 0)
);

-- =========================================================================
-- 7. TABELA ITEMCOMPRA (Tabela Associativa N:N entre Compra e Produto)
-- subtotal é um ATRIBUTO DERIVADO (coluna gerada: quantidade * precoAplicado)
-- =========================================================================
CREATE TABLE ItemCompra (
    idItemCompra INT UNSIGNED NOT NULL AUTO_INCREMENT,
    idCompra INT UNSIGNED NOT NULL,
    idProduto INT UNSIGNED NOT NULL,
    quantidade INT UNSIGNED NOT NULL,
    precoAplicado DECIMAL(10, 2) NOT NULL,
    subtotal DECIMAL(10, 2) GENERATED ALWAYS AS (quantidade * precoAplicado) STORED,
    CONSTRAINT pk_item_compra PRIMARY KEY (idItemCompra),
    CONSTRAINT uq_compra_produto UNIQUE (idCompra, idProduto),
    CONSTRAINT fk_item_compra
        FOREIGN KEY (idCompra) REFERENCES Compra(idCompra),
    CONSTRAINT fk_item_produto
        FOREIGN KEY (idProduto) REFERENCES Produto(idProduto),
    CONSTRAINT chk_item_qtd CHECK (quantidade > 0),
    CONSTRAINT chk_item_preco CHECK (precoAplicado > 0)
);

-- =========================================================================
-- 8. TABELA PAGAMENTO (Registro Financeiro Vinculado à Compra)
-- valorPago é um ATRIBUTO DERIVADO (sincronizado com o valorTotal da Compra)
-- =========================================================================
CREATE TABLE Pagamento (
    idPagamento INT UNSIGNED NOT NULL AUTO_INCREMENT,
    idCompra INT UNSIGNED NOT NULL,
    formaPagamento ENUM('Pix', 'Cartão de Crédito', 'Cartão de Débito', 'Dinheiro') NOT NULL,
    valorPago DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    dataHoraPagamento TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    statusPagamento ENUM('Aprovado', 'Pendente', 'Estornado') NOT NULL DEFAULT 'Aprovado',
    CONSTRAINT pk_pagamento PRIMARY KEY (idPagamento),
    CONSTRAINT fk_pagamento_compra
        FOREIGN KEY (idCompra) REFERENCES Compra(idCompra),
    CONSTRAINT chk_pagamento_valor CHECK (valorPago >= 0)
);

-- =========================================================================
-- TRIGGERS PARA DERIVAR AUTOMATICAMENTE valorTotal (Compra) E valorPago (Pagamento)
-- =========================================================================
-- Delimiter = altera temporariamente o símbolo usado para marcar o fim de uma instrução SQL.
DELIMITER //

-- TRIGGER é um gatilho automático no banco de dados que roda sozinho quando acontece
-- um evento (INSERT, UPDATE ou DELETE) em uma tabela
CREATE TRIGGER trg_itemcompra_after_insert
AFTER INSERT ON ItemCompra
-- dispara o gatilho logo depois de inserir uma linha na tabela ItemCompra.
FOR EACH ROW
-- executa o gatilho uma vez para cada linha afetada individualmente.
BEGIN -- abre o bloco de comandos SQL que serão executados automaticamente (fechado por END)
    DECLARE v_total DECIMAL(10, 2);

    SELECT COALESCE(SUM(subtotal), 0.00)
      INTO v_total
      FROM ItemCompra
     WHERE idCompra = NEW.idCompra;

    UPDATE Compra
       SET valorTotal = v_total
     WHERE idCompra = NEW.idCompra;

    UPDATE Pagamento
       SET valorPago = v_total
     WHERE idCompra = NEW.idCompra;
END//

CREATE TRIGGER trg_itemcompra_after_update
AFTER UPDATE ON ItemCompra
FOR EACH ROW
BEGIN
    DECLARE v_total DECIMAL(10, 2);

    SELECT COALESCE(SUM(subtotal), 0.00)
      INTO v_total
      FROM ItemCompra
     WHERE idCompra = NEW.idCompra;

    UPDATE Compra
       SET valorTotal = v_total
     WHERE idCompra = NEW.idCompra;

    UPDATE Pagamento
       SET valorPago = v_total
     WHERE idCompra = NEW.idCompra;
END//

CREATE TRIGGER trg_itemcompra_after_delete
AFTER DELETE ON ItemCompra
FOR EACH ROW
BEGIN
    DECLARE v_total DECIMAL(10, 2);

    SELECT COALESCE(SUM(subtotal), 0.00)
      INTO v_total
      FROM ItemCompra
     WHERE idCompra = OLD.idCompra;

    UPDATE Compra
       SET valorTotal = v_total
     WHERE idCompra = OLD.idCompra;

    UPDATE Pagamento
       SET valorPago = v_total
     WHERE idCompra = OLD.idCompra;
END//

DROP TRIGGER IF EXISTS trg_pagamento_after_insert;

DELIMITER //
CREATE TRIGGER trg_pagamento_after_insert
BEFORE INSERT ON Pagamento
FOR EACH ROW
BEGIN
    SET NEW.valorPago = COALESCE((
        SELECT valorTotal
          FROM Compra
         WHERE idCompra = NEW.idCompra
    ), 0.00);
END//
DELIMITER ;

-- =========================================================================
-- ETAPA 1: MANUTENÇÃO EVOLUTIVA DA ESTRUTURA
-- =========================================================================

-- Regra de negócio: permitir promoções de 0% a 80% no varejo e comportar
-- nomes de produtos mais detalhados (marca, apresentação e embalagem).
ALTER TABLE Produto
    ADD COLUMN descontoPercentual DECIMAL(5, 2) NOT NULL DEFAULT 0.00,
    MODIFY COLUMN nomeProduto VARCHAR(150) NOT NULL,
    ADD CONSTRAINT chk_produto_desconto CHECK (descontoPercentual >= 0.00 AND descontoPercentual <= 80.00);

-- Regra de negócio: viabilizar envio de promoções e recibos por e-mail e
-- permitir desativação lógica de clientes sem apagar histórico de compras.
ALTER TABLE Cliente
    ADD COLUMN email VARCHAR(120) NULL,
    ADD COLUMN ativo BOOLEAN NOT NULL DEFAULT TRUE,
    ADD CONSTRAINT uq_cliente_email UNIQUE (email);
