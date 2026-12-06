-- =========================================================================
-- SCRIPT SQL DQL: MODELO FÍSICO - CEMITÉRIO CARVALHO SAGRADO
-- =========================================================================

USE CemiterioCarvalhoSagradoDB; -- Seleciona o banco de dados CemiterioCarvalhoSagradoDB para consulta de dados

-- Consultando todas as tabelas
SHOW TABLES;

-- =========================================================================
-- SELECT: SELECIONANDO DADOS PARA CONSULTA
-- =========================================================================

-- CONSULTA 1: Listar todos os clientes cadastrados
SELECT * FROM Cliente;
SELECT nome FROM Cliente; 
SELECT IdCliente AS 'Código do Cliente', nome AS 'Nome' FROM Cliente;

-- CONSULTA 2: Listar todos os serviços cadastrados
SELECT * FROM Servico;
SELECT nome FROM Servico; 
SELECT IdServico AS 'Código do Servico', nome AS 'Servico' FROM Servico;

-- CONSULTA 3: Listar todos os funcionários cadastrados
SELECT * FROM Funcionario;
SELECT nome FROM Funcionario; 
SELECT IdFuncionario AS 'Código do Funcionario', nome AS 'Funcionario' FROM Funcionario;

-- CONSULTA 4: Listar todos os Unidades Regionais cadastrados
SELECT * FROM UnidadeRegional;
SELECT nome FROM UnidadeRegional; 
SELECT IdUnidadeRegional AS 'Código da Unidade', nome AS 'Nome da Unidade' FROM UnidadeRegional;

-- -------------------------------------------------------------------------
-- CONSULTA 3: Cruzamento de Dados (INNER JOIN e LEFT JOIN)
-- -------------------------------------------------------------------------

-- Cliente e Serviço
SELECT 
    c.idCliente AS 'Código do Cliente',
    c.nome AS 'Nome do Cliente',
    s.idServico AS 'Código do Serviço',
    s.nome AS 'Serviço Contratado',
    s.preco AS 'Valor (R$)'
FROM Cliente c INNER JOIN Contrata co ON c.idCliente = co.idCliente INNER JOIN Servico s   ON co.idServico = s.idServico;
-- Left Join
SELECT 
    c.idCliente AS 'Código do Cliente',
    c.nome AS 'Nome do Cliente',
    s.idServico AS 'Código do Serviço',
    s.nome AS 'Serviço Contratado',
    s.preco AS 'Valor (R$)'
FROM Cliente c LEFT JOIN Contrata co ON c.idCliente = co.idCliente INNER JOIN Servico s   ON co.idServico = s.idServico;
ORDER BY co.data_contratacao DESC, (s.preco - co.desconto) DESC; -- Ordem decrescente
ORDER BY co.data_contratacao ASC, (s.preco - co.desconto) ASC; -- Ordem crescente

-- Cliente e Produto
SELECT 
    c.idCliente AS 'Código do Cliente',
    c.nome AS 'Nome do Cliente',
    p.idProduto AS 'Código do Produto',
    p.nome AS 'Produto Comprado',
    p.preco AS 'Valor (R$)'
FROM Cliente c INNER JOIN Compra co ON c.idCliente = co.idCliente INNER JOIN Produto p ON co.idProduto = p.idProduto;
-- Left Join
SELECT 
    c.idCliente AS 'Código do Cliente',
    c.nome AS 'Nome do Cliente',
    p.idProduto AS 'Código do Produto',
    p.nome AS 'Produto Contratado',
    p.preco AS 'Valor (R$)'
    co.quantidade AS 'Quantidade Comprada',
    (p.preco * co.quantidade) AS 'Valor Total (R$)'
FROM Cliente c INNER JOIN Compra co ON c.idCliente = co.idCliente INNER JOIN Produto p ON co.idProduto = p.idProduto;
ORDER BY co.data_compra DESC, (p.preco - co.desconto) DESC; -- Ordem decrescente
ORDER BY co.data_compra ASC, (p.preco - co.desconto) ASC; -- Ordem crescente

-- Funcionário e Serviço
SELECT 
	f.idFuncionario AS 'Código do Funcionario',
    f.nome AS 'Nome Funcionario',
    s.idServico AS 'Código do Serviço',
    s.nome AS 'Nome do Serviço'
FROM Funcionario f INNER JOIN Execucao ex ON f.idFuncionario = ex.idFuncionario INNER JOIN Servico s ON ex.idServico = s.idServico;
-- Left Join
SELECT 
	f.idFuncionario AS 'Código do Funcionario',
    f.nome AS 'Nome Funcionario',
    s.idServico AS 'Código do Serviço',
    s.nome AS 'Nome do Serviço'
FROM Funcionario f LEFT JOIN Execucao ex ON f.idFuncionario = ex.idFuncionario INNER JOIN Servico s ON ex.idServico = s.idServico;

-- Falecido e Jazigo
SELECT 
    f.idFalecido AS 'Código do Falecido',
    f.nome AS 'Nome do Falecido',
    j.idJazigo AS 'Código do Jazigo',
    j.numero AS 'Número do Jazigo',
    j.tipo AS 'Tipo de Jazigo'
FROM Falecido f INNER JOIN Jazigo j ON f.idJazigo = j.idJazigo;
-- Left Join
SELECT 
    f.idFalecido AS 'Código do Falecido',
    f.nome AS 'Nome do Falecido',
    j.idJazigo AS 'Código do Jazigo',
    j.numero AS 'Número do Jazigo',
    j.tipo AS 'Tipo de Jazigo'
FROM Falecido f LEFT JOIN Jazigo j ON f.idJazigo = j.idJazigo;

-- Unidade Regional e Funcionário
SELECT 
    u.idUnidadeRegional AS 'ID da Unidade',
    u.nome AS 'Nome da Unidade',
    f.idfuncionario AS 'Código do Funcionario',
    f.nome AS 'Número do Funcionario',
    f.cpfFuncionario AS 'Tipo do Funcionario'
FROM Funcionario f INNER JOIN UnidadeRegional u ON f.idFuncionario = u.idUnidadeRegional;
-- Left Join
SELECT 
    u.idUnidadeRegional AS 'ID da Unidade',
    u.nome AS 'Nome da Unidade',
    f.idfuncionario AS 'Código do Funcionario',
    f.nome AS 'Número do Funcionario',
    f.cpfFuncionario AS 'Tipo do Funcionario'
FROM Funcionario f LEFT JOIN UnidadeRegional u ON f.idFuncionario = u.idUnidadeRegional;

-- =========================================================================
-- SANEAMENTO (UPDATES)
-- =========================================================================

-- 1. Monitorar preços dos Produtos para revisão
SELECT idProduto, nome, preco 
FROM Produto 
WHERE idProduto IN (1, 3);

-- 2. Monitorar preços dos Serviços para revisão
SELECT idServico, nome, preco 
FROM Servico 
WHERE idServico IN (2, 4);

-- 2. Rotina de vistoria e manutenção de Jazigos
SELECT 
    idJazigo, 
    numero, 
    tipo, 
    status_jazigo, 
    data_ultima_manutencao,
    DATEDIFF(CURDATE(), data_ultima_manutencao) AS dias_sem_manutencao
FROM Jazigo
WHERE data_ultima_manutencao <= DATE_SUB(CURDATE(), INTERVAL 180 DAY);

-- 3. Monitorar vendas e contratações no mês atual
SELECT
    idCliente,
    idProduto,
    data_compra,
    quantidade
FROM Compra
WHERE data_compra >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);

SELECT
    idCliente,
    idServico,
    data_contratacao,
    desconto,
    status_contrato
FROM Contrata
WHERE data_contratacao >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);