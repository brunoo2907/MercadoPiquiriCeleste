-- =========================================================================
-- ARQUIVO: MercadoPCDB-dql.sql
-- PROJETO: Mercadinho de Vendas no Varejo - Piquiri Celeste
-- DESCRIÇÃO: Consultas de Investigação (DQL) e Relatórios Gerenciais
-- =========================================================================

USE MercadoPC;

-- =========================================================================
-- INVESTIGAÇÃO PARA OS AJUSTES (UPDATES)
-- =========================================================================

-- Consulta 1 (Produto 4): localiza torta de limão para ajuste de nome e desconto
SELECT idProduto, nomeProduto, precoUnitario, estoqueAtual, descontoPercentual
  FROM Produto
 WHERE idProduto = 4;
-- Resultado encontrado: Torta de Limão Artesanal da Casa (Fatia 140g); 9.00; 25; 10.00

-- Consulta 2 (Produto 1): localiza suco de caju para ajuste de descrição e desconto
SELECT idProduto, nomeProduto, precoUnitario, estoqueAtual, descontoPercentual
  FROM Produto
 WHERE idProduto = 1;
-- Resultado encontrado: Suco de Caju Integral Potiguar Garrafa 1L; 8.50; 45; 5.00

-- Consulta 3 (Produto 3): localiza coxinha para ajuste de descrição e estoque
SELECT idProduto, nomeProduto, precoUnitario, estoqueAtual, descontoPercentual
  FROM Produto
 WHERE idProduto = 3;
-- Resultado encontrado: Coxinha de Frango com Catupiry Assada (Unidade); 5.50; 42; 0.00

-- Consulta 4 (Cliente '11109876543'): localiza José Gabriel para atualizar contato e e-mail
SELECT CPF, nome, telefone, email, pontosFidelidade, ativo
  FROM Cliente
 WHERE CPF = '11109876543';
-- Resultado encontrado: 11109876543; José Gabriel Furtado; 84988019900; jose.gabriel@exemplo.com; 65; 1

-- Consulta 5 (Cliente '12345678910'): localiza Hugo Oliver para atualizar e-mail e pontos
SELECT CPF, nome, telefone, email, pontosFidelidade, ativo
  FROM Cliente
 WHERE CPF = '12345678910';
-- Resultado encontrado: 12345678910; Hugo Oliver Oliveira; 84988022233; hugo.oliver@exemplo.com; 40; 1

-- Consulta 6 (Cliente '45678912300'): localiza Fernanda Lima para atualizar telefone e e-mail
SELECT CPF, nome, telefone, email, pontosFidelidade, ativo
  FROM Cliente
 WHERE CPF = '45678912300';
-- Resultado encontrado: 45678912300; Fernanda Lima Bezerra; 84988047788; fernanda.lima@exemplo.com; 35; 1

-- Consulta 7 (Compra 103): localiza compra de Hugo Oliver para conferir/ajustar horário
SELECT idCompra, dataCompra, horaCompra, valorTotal, statusCompra, CPF, idFuncionario
  FROM Compra
 WHERE idCompra = 103;
-- Resultado encontrado: 103; 2026-03-05; 16:30:00; 19.50; Finalizada; 12345678910; 3

-- Consulta 8 (Compra 105): localiza compra de Antônio Carlos para conferir status e horário
SELECT idCompra, dataCompra, horaCompra, valorTotal, statusCompra, CPF, idFuncionario
  FROM Compra
 WHERE idCompra = 105;
-- Resultado encontrado: (0 linhas retornadas após a exclusão da Compra 105 no Cenário 6; antes da exclusão: 105; 2026-03-08; 19:42:00;
-- 47.20; Finalizada; 98765432199; 5)

-- =========================================================================
-- INVESTIGAÇÃO PARA EXCLUSÃO (DELETES)
-- =========================================================================

-- Alvo 1 de exclusão: Compra 102 e suas dependências em ItemCompra e Pagamento
-- Ordem de exclusão: 1º ItemCompra, 2º Pagamento, 3º Compra.
SELECT idCompra, dataCompra, valorTotal, CPF FROM Compra WHERE idCompra = 102;
SELECT idItemCompra, idCompra, idProduto, quantidade, subtotal FROM ItemCompra WHERE idCompra = 102;
SELECT idPagamento, idCompra, formaPagamento, valorPago FROM Pagamento WHERE idCompra = 102;
-- Resultado encontrado: (0 linhas retornadas após o DELETE da Compra 102 no Cenário 6; antes da exclusão: Compra 102 em 2026-03-02, 
-- valorTotal 26.50, CPF 11109876543; itens de Produto 4 e Produto 1; Pagamento Cartão de Débito valorPago 26.50)

-- Alvo 2 de exclusão: Produto 6 e verificação de dependência em ItemCompra
-- Ordem de exclusão: se não houver linhas em ItemCompra, pode excluir direto em Produto.
SELECT idProduto, nomeProduto, precoUnitario FROM Produto WHERE idProduto = 6;
SELECT idItemCompra, idCompra, idProduto, quantidade FROM ItemCompra WHERE idProduto = 6;
-- Resultado encontrado: (0 linhas retornadas no Produto 6 após o DELETE do Cenário 6; antes da exclusão: 6; Café Torrado e Moído 250g; 
-- 11.40; com vínculo em ItemCompra nas compras 101 e 104)

-- Alvo 3 de exclusão: Cliente '98765432199' e verificação de compras/itens/pagamentos
-- Ordem de exclusão: 1º ItemCompra da compra do cliente, 2º Pagamento da compra, 3º Compra, 4º Cliente.
SELECT CPF, nome FROM Cliente WHERE CPF = '98765432199';
SELECT idCompra, dataCompra, valorTotal FROM Compra WHERE CPF = '98765432199';
SELECT ic.idItemCompra, ic.idCompra, ic.idProduto, ic.quantidade
  FROM ItemCompra ic
  JOIN Compra c ON c.idCompra = ic.idCompra
 WHERE c.CPF = '98765432199';
SELECT p.idPagamento, p.idCompra, p.valorPago
  FROM Pagamento p
  JOIN Compra c ON c.idCompra = p.idCompra
 WHERE c.CPF = '98765432199';
-- Resultado encontrado: (0 linhas retornadas após o DELETE do Cliente '98765432199' e da Compra 105 no Cenário 6; 
-- antes da exclusão: 98765432199; Antônio Carlos Medeiros; Compra 105 de 47.20 com itens e pagamento)

-- =========================================================================
-- ETAPA 3: RELATÓRIOS GERENCIAIS E ANÁLISES CRUZADAS (DQL)
-- =========================================================================

-- 3.1. Relatório de Cruzamento Completo (INNER JOIN + ORDER BY)
-- Pergunta de negócio: Quais vendas foram realizadas, por qual cliente, quais
-- produtos compuseram cada venda e qual o subtotal de cada item, ordenando
-- pelas compras mais recentes e pelos maiores subtotais?
SELECT
    c.dataCompra,
    c.idCompra,
    cl.nome AS nomeCliente,
    p.nomeProduto,
    ic.quantidade,
    ic.precoAplicado,
    ic.subtotal
FROM Compra c
INNER JOIN Cliente cl     ON cl.CPF = c.CPF
INNER JOIN ItemCompra ic  ON ic.idCompra = c.idCompra
INNER JOIN Produto p      ON p.idProduto = ic.idProduto
ORDER BY c.dataCompra DESC, ic.subtotal DESC;
-- Resultado encontrado: (após o Cenário 6, restam as compras 101 e 104, ordenadas por dataCompra DESC e subtotal DESC)
-- 2026-03-07; 104; Fernanda Lima Bezerra; Torta de Limão Artesanal da Casa (Fatia 140g); 2; 9.00; 18.00
-- 2026-03-07; 104; Fernanda Lima Bezerra; Café Torrado e Moído 250g; 1; 11.40; 11.40
-- 2026-03-07; 104; Fernanda Lima Bezerra; Detergente Líquido Neutro 500ml; 2; 3.00; 6.00
-- 2026-03-01; 101; José Gabriel Furtado; Arroz Parboilizado Tipo 1 1kg; 2; 6.20; 12.40
-- 2026-03-01; 101; José Gabriel Furtado; Café Torrado e Moído 250g; 1; 11.40; 11.40
-- 2026-03-01; 101; José Gabriel Furtado; Detergente Líquido Neutro 500ml; 1; 2.80; 2.80

-- 3.2. Relatório de Ociosidade ou Pendências (LEFT JOIN + WHERE ... IS NULL)
-- Pergunta de negócio: Quais clientes cadastrados ainda não possuem nenhuma
-- compra registrada no sistema (considerando vínculos com Compra e ItemCompra),
-- ordenados em ordem alfabética pelo nome?
SELECT
    cl.CPF,
    cl.nome,
    cl.dataCadastro,
    cl.pontosFidelidade
FROM Cliente cl
LEFT JOIN Compra c      ON c.CPF = cl.CPF
LEFT JOIN ItemCompra ic ON ic.idCompra = c.idCompra
WHERE c.idCompra IS NULL
  AND ic.idItemCompra IS NULL
ORDER BY cl.nome ASC;
-- Resultado encontrado: 01987654321; Bruno Luiz Silva; 2026-03-02 10:00:00; 0

-- 3.3. Relatório de Indicadores e Agrupamento (INNER JOIN + GROUP BY + Agregações)
-- Pergunta de negócio: Qual o faturamento total (SUM), a quantidade de itens
-- vendidos (COUNT) e o ticket médio por item (AVG) agrupados por categoria de
-- produto, do maior faturamento para o menor?
SELECT
    cat.nomeCategoria,
    COUNT(ic.idItemCompra) AS totalItensVendidos,
    SUM(ic.subtotal) AS faturamentoTotal,
    ROUND(AVG(ic.subtotal), 2) AS mediaPorItem
FROM Categoria cat
INNER JOIN Produto p    ON p.idCategoria = cat.idCategoria
INNER JOIN ItemCompra ic ON ic.idProduto = p.idProduto
GROUP BY cat.idCategoria, cat.nomeCategoria
ORDER BY faturamentoTotal DESC;
-- Resultado encontrado: (após remover as compras 102 e 105, consideram-se apenas os itens das compras 101 e 104)
-- Doces e Sobremesas; 1; 18.00; 18.00
-- Mercearia; 2; 23.80; 11.90
-- Higiene e Limpeza; 2; 8.80; 4.40