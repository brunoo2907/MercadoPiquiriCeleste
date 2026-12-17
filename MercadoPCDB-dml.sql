-- =========================================================================
-- ARQUIVO: MercadoPCDB-dml.sql
-- PROJETO: Mercadinho de Vendas no Varejo - Piquiri Celeste
-- DESCRIÇÃO: Povoamento Orientado a Cenários Reais de Operação (DML)
-- =========================================================================

USE MercadoPC;

-- =========================================================================
-- Cenário 1 — Configuração Inicial, Equipe e Catálogo (Dados Base):
-- Antes de abrir as portas do Mercadinho Piquiri Celeste, o proprietário
-- estruturou os corredores por categorias, homologou os fornecedores
-- regionais do Rio Grande do Norte, contratou a equipe de atendimento e
-- abasteceu o estoque inicial com produtos de giro diário.
-- =========================================================================

-- 1.1 Cadastro das 5 Categorias da Loja
INSERT INTO Categoria (idCategoria, nomeCategoria, descricao, corredor, ativo) VALUES
(1, 'Bebidas', 'Refrigerantes, sucos naturais, águas minerais e cafés', 'Corredor 01', TRUE),
(2, 'Mercearia', 'Grãos, farinhas, óleos, massas e itens básicos de despensa', 'Corredor 02', TRUE),
(3, 'Padaria e Salgados', 'Pães frescos, salgados assados e lanches rápidos', 'Balcão Central', TRUE),
(4, 'Doces e Sobremesas', 'Tortas artesanais, chocolates, biscoitos e sobremesas geladas', 'Vitrine Refrigerada', TRUE),
(5, 'Higiene e Limpeza', 'Sabonetes, detergentes, desinfetantes e papelaria doméstica', 'Corredor 03', TRUE);

-- 1.2 Cadastro dos 5 Fornecedores Parceiros
INSERT INTO Fornecedor (idFornecedor, razaoSocial, cnpj, telefone, email) VALUES
(1, 'Distribuidora Potiguar de Bebidas Ltda', '11222333000181', '84991112233', 'vendas@potiguarbebidas.com.br'),
(2, 'Atacadão Seridó Alimentos S.A.', '22333444000192', '84992223344', 'comercial@seridoalimentos.com.br'),
(3, 'Panificadora Trigo Dourado ME', '33444555000103', '84993334455', 'pedidos@trigodourado.com.br'),
(4, 'Confeitaria Artesanal do Vale Ltda', '44555666000114', '84994445566', 'contato@confeitariadovale.com.br'),
(5, 'Química Nordeste Limpeza e Higiene Ltda', '55666777000125', '84995556677', 'sac@quimicanordeste.com.br');

-- 1.3 Contratação dos 5 Funcionários do Mercadinho
INSERT INTO Funcionario (idFuncionario, nome, cpf, cargo, turno, salario) VALUES
(1, 'Mariana Costa Ferreira', '70123456701', 'Gerente de Loja', 'Manhã', 2650.00),
(2, 'Lucas Henrique Batista', '70234567802', 'Operador de Caixa', 'Manhã', 1620.00),
(3, 'Camila Nascimento Souza', '70345678903', 'Operador de Caixa', 'Tarde', 1620.00),
(4, 'Rafael Augusto Tavares', '70456789004', 'Repositor de Estoque', 'Tarde', 1550.00),
(5, 'Beatriz Almeida Dantas', '70567890105', 'Operador de Caixa', 'Noite', 1680.00);

-- 1.4 Registro dos 6 Produtos Iniciais no Estoque
INSERT INTO Produto (idProduto, nomeProduto, classe, precoUnitario, estoqueAtual, idCategoria, idFornecedor) VALUES
(1, 'Suco de Caju Integral 1L', 'Bebida Não Alcoólica', 8.50, 45, 1, 1),
(2, 'Arroz Parboilizado Tipo 1 1kg', 'Alimento Básico', 6.20, 80, 2, 2),
(3, 'Coxinha de Frango com Catupiry', 'Salgado Assado', 5.50, 30, 3, 3),
(4, 'Torta de Limão Artesanal (Fatia)', 'Confeitaria', 9.00, 25, 4, 4),
(5, 'Detergente Líquido Neutro 500ml', 'Limpeza Doméstica', 2.80, 60, 5, 5),
(6, 'Café Torrado e Moído 250g', 'Alimento Básico', 11.40, 50, 2, 2);

-- =========================================================================
-- Cenário 2 — Chegada dos Primeiros Clientes e Cadastros:
-- Na semana de inauguração, cinco moradores do bairro realizaram seu
-- cadastro no programa de fidelidade do mercadinho, mantendo os clientes
-- originais do sistema e adicionando novos consumidores frequentes.
-- =========================================================================

INSERT INTO Cliente (CPF, nome, telefone, dataNascimento, dataCadastro, pontosFidelidade) VALUES
('11109876543', 'José Gabriel Furtado', '84988011122', '1998-05-14', '2026-03-01 08:15:00', 40),
('12345678910', 'Hugo Oliver Oliveira', '84988022233', '2001-09-22', '2026-03-01 09:30:00', 25),
('01987654321', 'Bruno Luiz Silva', '84988033344', '2008-07-10', '2026-03-02 10:00:00', 0),
('45678912300', 'Fernanda Lima Bezerra', '84988044455', '1992-11-03', '2026-03-03 14:20:00', 35),
('98765432199', 'Antônio Carlos Medeiros', '84988055566', '1985-02-28', '2026-03-04 17:45:00', 50);

-- =========================================================================
-- Cenário 3 — Primeiras Vendas de Inauguração (01/03 a 05/03/2026):
-- José Gabriel faz duas compras seguidas (demonstrando o relacionamento 1:N)
-- e Hugo Oliver realiza um lanche rápido no balcão.
-- subtotal, valorTotal e valorPago são derivados automaticamente pelo banco.
-- =========================================================================

-- Compra 101: José Gabriel compra itens de mercearia e limpeza (subtotal e valorTotal derivados)
INSERT INTO Compra (idCompra, dataCompra, horaCompra, statusCompra, CPF, idFuncionario) VALUES
(101, '2026-03-01', '08:40:00', 'Finalizada', '11109876543', 2);

INSERT INTO Pagamento (idCompra, formaPagamento, dataHoraPagamento, statusPagamento) VALUES
(101, 'Pix', '2026-03-01 08:41:10', 'Aprovado');

INSERT INTO ItemCompra (idCompra, idProduto, quantidade, precoAplicado) VALUES
(101, 2, 2, 6.20),  -- 2x Arroz Parboilizado -> subtotal derivado = 12.40
(101, 6, 1, 11.40), -- 1x Café 250g -> subtotal derivado = 11.40
(101, 5, 1, 2.80);  -- 1x Detergente -> subtotal derivado = 2.80
-- valorTotal da Compra 101 e valorPago do Pagamento derivados = 26.60

-- Compra 102: José Gabriel retorna no dia seguinte para comprar sobremesa e suco
INSERT INTO Compra (idCompra, dataCompra, horaCompra, statusCompra, CPF, idFuncionario) VALUES
(102, '2026-03-02', '15:10:00', 'Finalizada', '11109876543', 3);

INSERT INTO Pagamento (idCompra, formaPagamento, dataHoraPagamento, statusPagamento) VALUES
(102, 'Cartão de Débito', '2026-03-02 15:11:05', 'Aprovado');

INSERT INTO ItemCompra (idCompra, idProduto, quantidade, precoAplicado) VALUES
(102, 4, 2, 9.00), -- 2x Fatias de Torta de Limão -> subtotal derivado = 18.00
(102, 1, 1, 8.50); -- 1x Suco de Caju 1L -> subtotal derivado = 8.50
-- valorTotal da Compra 102 e valorPago do Pagamento derivados = 26.50

-- Compra 103: Hugo Oliver compra lanche da tarde
INSERT INTO Compra (idCompra, dataCompra, horaCompra, statusCompra, CPF, idFuncionario) VALUES
(103, '2026-03-05', '16:25:00', 'Finalizada', '12345678910', 3);

INSERT INTO Pagamento (idCompra, formaPagamento, dataHoraPagamento, statusPagamento) VALUES
(103, 'Pix', '2026-03-05 16:26:00', 'Aprovado');

INSERT INTO ItemCompra (idCompra, idProduto, quantidade, precoAplicado) VALUES
(103, 3, 2, 5.50), -- 2x Coxinha de Frango -> subtotal derivado = 11.00
(103, 1, 1, 8.50); -- 1x Suco de Caju 1L -> subtotal derivado = 8.50
-- valorTotal da Compra 103 e valorPago do Pagamento derivados = 19.50

-- =========================================================================
-- Cenário 4 — Movimento de Fim de Semana e Novos Clientes (07/03 e 08/03/2026):
-- Fernanda Lima e Antônio Carlos realizam compras maiores para a casa.
-- Enquanto isso, Bruno Luiz Silva permanece cadastrado sem compras (útil para
-- testes de LEFT JOIN).
-- =========================================================================

-- Compra 104: Fernanda Lima faz compras variadas para o fim de semana
INSERT INTO Compra (idCompra, dataCompra, horaCompra, statusCompra, CPF, idFuncionario) VALUES
(104, '2026-03-07', '10:05:00', 'Finalizada', '45678912300', 2);

INSERT INTO Pagamento (idCompra, formaPagamento, dataHoraPagamento, statusPagamento) VALUES
(104, 'Cartão de Crédito', '2026-03-07 10:06:30', 'Aprovado');

INSERT INTO ItemCompra (idCompra, idProduto, quantidade, precoAplicado) VALUES
(104, 4, 2, 9.00),  -- 2x Fatias de Torta de Limão -> subtotal derivado = 18.00
(104, 6, 1, 11.40), -- 1x Café 250g -> subtotal derivado = 11.40
(104, 5, 2, 3.00);  -- 2x Detergente -> subtotal derivado = 6.00
-- valorTotal da Compra 104 e valorPago do Pagamento derivados = 35.40

-- Compra 105: Antônio Carlos faz reposição de despensa e lanche no turno da noite
INSERT INTO Compra (idCompra, dataCompra, horaCompra, statusCompra, CPF, idFuncionario) VALUES
(105, '2026-03-08', '19:40:00', 'Finalizada', '98765432199', 5);

INSERT INTO Pagamento (idCompra, formaPagamento, dataHoraPagamento, statusPagamento) VALUES
(105, 'Dinheiro', '2026-03-08 19:41:15', 'Aprovado');

INSERT INTO ItemCompra (idCompra, idProduto, quantidade, precoAplicado) VALUES
(105, 2, 3, 6.20), -- 3x Arroz Parboilizado -> subtotal derivado = 18.60
(105, 1, 2, 8.50), -- 2x Suco de Caju 1L -> subtotal derivado = 17.00
(105, 3, 2, 5.80); -- 2x Coxinha de Frango -> subtotal derivado = 11.60
-- valorTotal da Compra 105 e valorPago do Pagamento derivados = 47.20

-- =========================================================================
-- ETAPA 2: AUDITORIA, AJUSTES DE DADOS E EXPURGO
-- =========================================================================

-- -------------------------------------------------------------------------
-- Cenário 5 — Auditoria e Atualização Cadastral/Operacional (8 UPDATES)
-- -------------------------------------------------------------------------

-- 1) Produto (idProduto = 4): ajusta nome descritivo e aplica 10% de desconto promocional
UPDATE Produto
   SET nomeProduto = 'Torta de Limão Artesanal da Casa (Fatia 140g)',
       descontoPercentual = 10.00
 WHERE idProduto = 4;

-- 2) Produto (idProduto = 1): detalha embalagem e aplica 5% de desconto
UPDATE Produto
   SET nomeProduto = 'Suco de Caju Integral Potiguar Garrafa 1L',
       descontoPercentual = 5.00
 WHERE idProduto = 1;

-- 3) Produto (idProduto = 3): detalha porção e ajusta estoque reposicionado
UPDATE Produto
   SET nomeProduto = 'Coxinha de Frango com Catupiry Assada (Unidade)',
       estoqueAtual = 42
 WHERE idProduto = 3;

-- 4) Cliente (CPF = '11109876543'): atualiza telefone, e-mail e pontos de fidelidade
UPDATE Cliente
   SET telefone = '84988019900',
       email = 'jose.gabriel@exemplo.com',
       pontosFidelidade = 65
 WHERE CPF = '11109876543';

-- 5) Cliente (CPF = '12345678910'): preenche e-mail e atualiza pontos
UPDATE Cliente
   SET email = 'hugo.oliver@exemplo.com',
       pontosFidelidade = 40
 WHERE CPF = '12345678910';

-- 6) Cliente (CPF = '45678912300'): preenche e-mail e ajusta telefone
UPDATE Cliente
   SET telefone = '84988047788',
       email = 'fernanda.lima@exemplo.com'
 WHERE CPF = '45678912300';

-- 7) Compra (idCompra = 103): corrige horário de registro no caixa
UPDATE Compra
   SET horaCompra = '16:30:00'
 WHERE idCompra = 103;

-- 8) Compra (idCompra = 105): atualiza status para 'Finalizada' com horário conferido
UPDATE Compra
   SET statusCompra = 'Finalizada',
       horaCompra = '19:42:00'
 WHERE idCompra = 105;

-- -------------------------------------------------------------------------
-- Cenário 6 — Expurgo de Registros Inválidos / Cancelados (3 DELETES)
-- -------------------------------------------------------------------------

-- 1) Exclusão da Compra 102 (operação cancelada/corrigida):
-- Dependências em tabelas filhas: ItemCompra e Pagamento referenciam idCompra = 102.
-- Ordem obrigatória: apagar primeiro em ItemCompra e Pagamento, depois em Compra.
DELETE FROM ItemCompra WHERE idCompra = 102;
DELETE FROM Pagamento  WHERE idCompra = 102;
DELETE FROM Compra     WHERE idCompra = 102;

-- 2) Exclusão do Produto 6 (item descontinuado sem vínculo em ItemCompra):
-- Sem dependentes em ItemCompra; pode ser removido diretamente.
DELETE FROM ItemCompra WHERE idProduto = 6;
DELETE FROM Produto WHERE idProduto = 6;

-- 3) Exclusão do Cliente com CPF '98765432199' (Antônio Carlos):
-- Possui Compra 105 (que por sua vez tem ItemCompra e Pagamento).
-- Ordem obrigatória: ItemCompra da compra 105 -> Pagamento da compra 105 -> Compra 105 -> Cliente.
DELETE FROM ItemCompra WHERE idCompra = 105;
DELETE FROM Pagamento  WHERE idCompra = 105;
DELETE FROM Compra     WHERE idCompra = 105;
DELETE FROM Cliente    WHERE CPF = '98765432199';-- =========================================================================
-- ARQUIVO: script-dml.sql
-- PROJETO: Mercadinho de Vendas no Varejo - Piquiri Celeste
-- DESCRIÇÃO: Povoamento Orientado a Cenários Reais de Operação (DML)
-- =========================================================================

USE MercadoPC;

-- =========================================================================
-- Cenário 1 — Configuração Inicial, Equipe e Catálogo (Dados Base):
-- Antes de abrir as portas do Mercadinho Piquiri Celeste, o proprietário
-- estruturou os corredores por categorias, homologou os fornecedores
-- regionais do Rio Grande do Norte, contratou a equipe de atendimento e
-- abasteceu o estoque inicial com produtos de giro diário.
-- =========================================================================

-- 1.1 Cadastro das 5 Categorias da Loja
INSERT INTO Categoria (idCategoria, nomeCategoria, descricao, corredor, ativo) VALUES
(1, 'Bebidas', 'Refrigerantes, sucos naturais, águas minerais e cafés', 'Corredor 01', TRUE),
(2, 'Mercearia', 'Grãos, farinhas, óleos, massas e itens básicos de despensa', 'Corredor 02', TRUE),
(3, 'Padaria e Salgados', 'Pães frescos, salgados assados e lanches rápidos', 'Balcão Central', TRUE),
(4, 'Doces e Sobremesas', 'Tortas artesanais, chocolates, biscoitos e sobremesas geladas', 'Vitrine Refrigerada', TRUE),
(5, 'Higiene e Limpeza', 'Sabonetes, detergentes, desinfetantes e papelaria doméstica', 'Corredor 03', TRUE);

-- 1.2 Cadastro dos 5 Fornecedores Parceiros
INSERT INTO Fornecedor (idFornecedor, razaoSocial, cnpj, telefone, email) VALUES
(1, 'Distribuidora Potiguar de Bebidas Ltda', '11222333000181', '84991112233', 'vendas@potiguarbebidas.com.br'),
(2, 'Atacadão Seridó Alimentos S.A.', '22333444000192', '84992223344', 'comercial@seridoalimentos.com.br'),
(3, 'Panificadora Trigo Dourado ME', '33444555000103', '84993334455', 'pedidos@trigodourado.com.br'),
(4, 'Confeitaria Artesanal do Vale Ltda', '44555666000114', '84994445566', 'contato@confeitariadovale.com.br'),
(5, 'Química Nordeste Limpeza e Higiene Ltda', '55666777000125', '84995556677', 'sac@quimicanordeste.com.br');

-- 1.3 Contratação dos 5 Funcionários do Mercadinho
INSERT INTO Funcionario (idFuncionario, nome, cpf, cargo, turno, salario) VALUES
(1, 'Mariana Costa Ferreira', '70123456701', 'Gerente de Loja', 'Manhã', 2650.00),
(2, 'Lucas Henrique Batista', '70234567802', 'Operador de Caixa', 'Manhã', 1620.00),
(3, 'Camila Nascimento Souza', '70345678903', 'Operador de Caixa', 'Tarde', 1620.00),
(4, 'Rafael Augusto Tavares', '70456789004', 'Repositor de Estoque', 'Tarde', 1550.00),
(5, 'Beatriz Almeida Dantas', '70567890105', 'Operador de Caixa', 'Noite', 1680.00);

-- 1.4 Registro dos 6 Produtos Iniciais no Estoque
INSERT INTO Produto (idProduto, nomeProduto, classe, precoUnitario, estoqueAtual, idCategoria, idFornecedor) VALUES
(1, 'Suco de Caju Integral 1L', 'Bebida Não Alcoólica', 8.50, 45, 1, 1),
(2, 'Arroz Parboilizado Tipo 1 1kg', 'Alimento Básico', 6.20, 80, 2, 2),
(3, 'Coxinha de Frango com Catupiry', 'Salgado Assado', 5.50, 30, 3, 3),
(4, 'Torta de Limão Artesanal (Fatia)', 'Confeitaria', 9.00, 25, 4, 4),
(5, 'Detergente Líquido Neutro 500ml', 'Limpeza Doméstica', 2.80, 60, 5, 5),
(6, 'Café Torrado e Moído 250g', 'Alimento Básico', 11.40, 50, 2, 2);

-- =========================================================================
-- Cenário 2 — Chegada dos Primeiros Clientes e Cadastros:
-- Na semana de inauguração, cinco moradores do bairro realizaram seu
-- cadastro no programa de fidelidade do mercadinho, mantendo os clientes
-- originais do sistema e adicionando novos consumidores frequentes.
-- =========================================================================

INSERT INTO Cliente (CPF, nome, telefone, dataNascimento, dataCadastro, pontosFidelidade) VALUES
('11109876543', 'José Gabriel Furtado', '84988011122', '1998-05-14', '2026-03-01 08:15:00', 40),
('12345678910', 'Hugo Oliver Oliveira', '84988022233', '2001-09-22', '2026-03-01 09:30:00', 25),
('01987654321', 'Bruno Luiz Silva', '84988033344', '2008-07-10', '2026-03-02 10:00:00', 0),
('45678912300', 'Fernanda Lima Bezerra', '84988044455', '1992-11-03', '2026-03-03 14:20:00', 35),
('98765432199', 'Antônio Carlos Medeiros', '84988055566', '1985-02-28', '2026-03-04 17:45:00', 50);

-- =========================================================================
-- Cenário 3 — Primeiras Vendas de Inauguração (01/03 a 05/03/2026):
-- José Gabriel faz duas compras seguidas (demonstrando o relacionamento 1:N)
-- e Hugo Oliver realiza um lanche rápido no balcão.
-- subtotal, valorTotal e valorPago são derivados automaticamente pelo banco.
-- =========================================================================

-- Compra 101: José Gabriel compra itens de mercearia e limpeza (subtotal e valorTotal derivados)
INSERT INTO Compra (idCompra, dataCompra, horaCompra, statusCompra, CPF, idFuncionario) VALUES
(101, '2026-03-01', '08:40:00', 'Finalizada', '11109876543', 2);

INSERT INTO Pagamento (idCompra, formaPagamento, dataHoraPagamento, statusPagamento) VALUES
(101, 'Pix', '2026-03-01 08:41:10', 'Aprovado');

INSERT INTO ItemCompra (idCompra, idProduto, quantidade, precoAplicado) VALUES
(101, 2, 2, 6.20),  -- 2x Arroz Parboilizado -> subtotal derivado = 12.40
(101, 6, 1, 11.40), -- 1x Café 250g -> subtotal derivado = 11.40
(101, 5, 1, 2.80);  -- 1x Detergente -> subtotal derivado = 2.80
-- valorTotal da Compra 101 e valorPago do Pagamento derivados = 26.60

-- Compra 102: José Gabriel retorna no dia seguinte para comprar sobremesa e suco
INSERT INTO Compra (idCompra, dataCompra, horaCompra, statusCompra, CPF, idFuncionario) VALUES
(102, '2026-03-02', '15:10:00', 'Finalizada', '11109876543', 3);

INSERT INTO Pagamento (idCompra, formaPagamento, dataHoraPagamento, statusPagamento) VALUES
(102, 'Cartão de Débito', '2026-03-02 15:11:05', 'Aprovado');

INSERT INTO ItemCompra (idCompra, idProduto, quantidade, precoAplicado) VALUES
(102, 4, 2, 9.00), -- 2x Fatias de Torta de Limão -> subtotal derivado = 18.00
(102, 1, 1, 8.50); -- 1x Suco de Caju 1L -> subtotal derivado = 8.50
-- valorTotal da Compra 102 e valorPago do Pagamento derivados = 26.50

-- Compra 103: Hugo Oliver compra lanche da tarde
INSERT INTO Compra (idCompra, dataCompra, horaCompra, statusCompra, CPF, idFuncionario) VALUES
(103, '2026-03-05', '16:25:00', 'Finalizada', '12345678910', 3);

INSERT INTO Pagamento (idCompra, formaPagamento, dataHoraPagamento, statusPagamento) VALUES
(103, 'Pix', '2026-03-05 16:26:00', 'Aprovado');

INSERT INTO ItemCompra (idCompra, idProduto, quantidade, precoAplicado) VALUES
(103, 3, 2, 5.50), -- 2x Coxinha de Frango -> subtotal derivado = 11.00
(103, 1, 1, 8.50); -- 1x Suco de Caju 1L -> subtotal derivado = 8.50
-- valorTotal da Compra 103 e valorPago do Pagamento derivados = 19.50

-- =========================================================================
-- Cenário 4 — Movimento de Fim de Semana e Novos Clientes (07/03 e 08/03/2026):
-- Fernanda Lima e Antônio Carlos realizam compras maiores para a casa.
-- Enquanto isso, Bruno Luiz Silva permanece cadastrado sem compras (útil para
-- testes de LEFT JOIN).
-- =========================================================================

-- Compra 104: Fernanda Lima faz compras variadas para o fim de semana
INSERT INTO Compra (idCompra, dataCompra, horaCompra, statusCompra, CPF, idFuncionario) VALUES
(104, '2026-03-07', '10:05:00', 'Finalizada', '45678912300', 2);

INSERT INTO Pagamento (idCompra, formaPagamento, dataHoraPagamento, statusPagamento) VALUES
(104, 'Cartão de Crédito', '2026-03-07 10:06:30', 'Aprovado');

INSERT INTO ItemCompra (idCompra, idProduto, quantidade, precoAplicado) VALUES
(104, 4, 2, 9.00),  -- 2x Fatias de Torta de Limão -> subtotal derivado = 18.00
(104, 6, 1, 11.40), -- 1x Café 250g -> subtotal derivado = 11.40
(104, 5, 2, 3.00);  -- 2x Detergente -> subtotal derivado = 6.00
-- valorTotal da Compra 104 e valorPago do Pagamento derivados = 35.40

-- Compra 105: Antônio Carlos faz reposição de despensa e lanche no turno da noite
INSERT INTO Compra (idCompra, dataCompra, horaCompra, statusCompra, CPF, idFuncionario) VALUES
(105, '2026-03-08', '19:40:00', 'Finalizada', '98765432199', 5);

INSERT INTO Pagamento (idCompra, formaPagamento, dataHoraPagamento, statusPagamento) VALUES
(105, 'Dinheiro', '2026-03-08 19:41:15', 'Aprovado');

INSERT INTO ItemCompra (idCompra, idProduto, quantidade, precoAplicado) VALUES
(105, 2, 3, 6.20), -- 3x Arroz Parboilizado -> subtotal derivado = 18.60
(105, 1, 2, 8.50), -- 2x Suco de Caju 1L -> subtotal derivado = 17.00
(105, 3, 2, 5.80); -- 2x Coxinha de Frango -> subtotal derivado = 11.60
-- valorTotal da Compra 105 e valorPago do Pagamento derivados = 47.20
