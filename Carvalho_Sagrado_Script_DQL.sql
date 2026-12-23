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
SELECT IdServico AS 'Código do Servico', nome AS 'Servico', preco AS 'Valor (R$)' FROM Servico;

-- CONSULTA 3: Listar todos os funcionários cadastrados
SELECT * FROM Funcionario;
SELECT nome FROM Funcionario; 
SELECT idFuncionario AS 'Código do Funcionario', cpfFuncionario AS 'CPF', nome AS 'Funcionario', idOcupacao AS 'Código da Ocupação', idStatus AS 'Status' FROM Funcionario;

-- CONSULTA 4: Listar todos os Unidades Regionais cadastrados
SELECT * FROM UnidadeRegional;
SELECT nome FROM UnidadeRegional; 
SELECT IdUnidadeRegional AS 'Código da Unidade', nome AS 'Nome da Unidade' FROM UnidadeRegional;

-- CONSULTA 5: Listar todas as categorias cadastradas
SELECT * FROM Categoria;
SELECT nome FROM Categoria; 
SELECT idCategoria AS 'Código da Categoria', nome AS 'Categoria' FROM Categoria;

-- CONSULTA 6: Listar todos os produtos cadastrados
SELECT * FROM Produto;
SELECT nome FROM Produto; 
SELECT idProduto AS 'Código do Produto', nome AS 'Produto', preco AS 'Valor (R$)' FROM Produto;

-- CONSULTA 7: Listar todos os jazigos cadastrados
SELECT * FROM Jazigo;
SELECT numero FROM Jazigo; 
SELECT idJazigo AS 'Código do Jazigo', idUnidadeRegional AS 'Código da Unidade', numero AS 'Número do Jazigo', idTipoJazigo AS 'Código do Tipo', idStatus AS 'Status do Jazigo' FROM Jazigo;

-- CONSULTA 8: Listar todos os falecidos cadastrados
SELECT * FROM Falecido;
SELECT nome FROM Falecido; 
SELECT idFalecido AS 'Código do Falecido', nome AS 'Nome do Falecido', cpf AS 'CPF' FROM Falecido;

-- CONSULTA 9: Listar todas as execuções de serviços registradas
SELECT * FROM Execucao;
SELECT data_execucao FROM Execucao; 
SELECT idFuncionario AS 'Código do Funcionário', idServico AS 'Código do Serviço', data_execucao AS 'Data da Execução' FROM Execucao;

-- CONSULTA 10: Listar todas as contratações de serviços registradas
SELECT * FROM Contrata;
SELECT data_contratacao FROM Contrata; 
SELECT idCliente AS 'Código do Cliente', idServico AS 'Código do Serviço', data_contratacao AS 'Data da Contratação' FROM Contrata;

-- CONSULTA 11: Listar todas as compras de produtos registradas
SELECT * FROM Compra;
SELECT data_compra FROM Compra; 
SELECT idCliente AS 'Código do Cliente', idProduto AS 'Código do Produto', data_compra AS 'Data da Compra' FROM Compra;

-- CONSULTA 12: listar todos os status operacionais cadastrados
SELECT * FROM StatusOperacional;
SELECT nome FROM StatusOperacional;
SELECT idStatus AS 'Código do Status', nome AS 'Nome do Status' FROM StatusOperacional;

-- CONSULTA 13: Listar todas as ocupações cadastradas
SELECT * FROM Ocupacao;
SELECT nome FROM Ocupacao;
SELECT idOcupacao AS 'Código da Ocupação', nome AS 'Nome da Ocupação' FROM Ocupacao;

-- CONSULTA 14: Listar todos os tipos de jazigo cadastrados
SELECT * FROM TipoJazigo;
SELECT nome FROM TipoJazigo;
SELECT idTipoJazigo AS 'Código do Tipo de Jazigo', nome AS 'Tipo de Jazigo' FROM TipoJazigo;

-- -------------------------------------------------------------------------
-- Cruzamento de Dados (INNER JOIN e LEFT JOIN)
-- -------------------------------------------------------------------------

-- Cliente e Serviço
SELECT 
    c.idCliente AS 'Código do Cliente',
    c.nome AS 'Nome do Cliente',
    s.idServico AS 'Código do Serviço',
    s.nome AS 'Serviço Contratado',
    s.preco AS 'Valor (R$)',
    co.data_contratacao AS 'Data da Contratação',
    co.desconto AS 'Desconto (R$)'
FROM Cliente c INNER JOIN Contrata co ON c.idCliente = co.idCliente INNER JOIN Servico s   ON co.idServico = s.idServico
-- FROM Cliente c LEFT JOIN Contrata co ON c.idCliente = co.idCliente LEFT JOIN Servico s   ON co.idServico = s.idServico

-- ORDER BY co.data_contratacao DESC, (s.preco - co.desconto) DESC -- Ordem decrescente
-- ORDER BY co.data_contratacao ASC, (s.preco - co.desconto) ASC -- Ordem crescente
; -- fim da instrução

SELECT 
    c.idCliente AS 'Código do Cliente',
    c.nome AS 'Nome do Cliente',
    p.idProduto AS 'Código do Produto',
    p.nome AS 'Produto Comprado',
    p.preco AS 'Valor Unitário (R$)',
    co.quantidade AS 'Qtd.',
    co.desconto AS 'Desconto (R$)',
    ((p.preco * co.quantidade) - co.desconto) AS 'Valor Líquido (R$)',
    co.data_compra AS 'Data da Compra'
FROM Cliente c INNER JOIN Compra co ON c.idCliente = co.idCliente INNER JOIN Produto p ON co.idProduto = p.idProduto
-- FROM Cliente c LEFT JOIN Compra co ON c.idCliente = co.idCliente LEFT JOIN Produto p ON co.idProduto = p.idProduto

-- ORDER BY co.data_compra DESC, ((p.preco * co.quantidade) - co.desconto) DESC -- Ordem decrescente
-- ORDER BY co.data_compra ASC, ((p.preco * co.quantidade) - co.desconto) ASC -- Ordem crescente
; -- fim da instrução

-- Funcionário e Serviço
SELECT
	f.idFuncionario AS 'Código do Funcionario',
    f.nome AS 'Nome Funcionario',
    s.idServico AS 'Código do Serviço',
    s.nome AS 'Nome do Serviço'
FROM Funcionario f INNER JOIN Execucao ex ON f.idFuncionario = ex.idFuncionario INNER JOIN Servico s ON ex.idServico = s.idServico
-- FROM Funcionario f LEFT JOIN Execucao ex ON f.idFuncionario = ex.idFuncionario LEFT JOIN Servico s ON ex.idServico = s.idServico
; -- fim da instrução

-- Falecido e Jazigo
SELECT 
    f.idFalecido AS 'Código do Falecido',
    f.nome AS 'Nome do Falecido',
    j.idJazigo AS 'Código do Jazigo',
    j.numero AS 'Número do Jazigo',
    tj.nome AS 'Tipo de Jazigo'
FROM Falecido f 
INNER JOIN Jazigo j ON f.idJazigo = j.idJazigo
INNER JOIN TipoJazigo tj ON j.idTipoJazigo = tj.idTipoJazigo
-- FROM Falecido f LEFT JOIN Jazigo j ON f.idJazigo = j.idJazigo LEFT JOIN TipoJazigo tj ON j.idTipoJazigo = tj.idTipoJazigo
; -- fim da instrução

-- Unidade Regional e Funcionário
SELECT 
    u.idUnidadeRegional AS 'ID da Unidade',
    u.nome AS 'Nome da Unidade',
    f.idfuncionario AS 'Código do Funcionario',
    f.nome AS 'Número do Funcionario',
    f.cpfFuncionario AS 'Tipo do Funcionario'
FROM Funcionario f INNER JOIN UnidadeRegional u ON f.idUnidadeRegional = u.idUnidadeRegional
-- FROM Funcionario f LEFT JOIN UnidadeRegional u ON f.idUnidadeRegional = u.idUnidadeRegional
; -- fim da instrução

-- =========================================================================
--  INVESTIGAÇÃO PARA SANEAMENTO (UPDATES)
-- =========================================================================

-- 1. Monitorar preços dos Produtos para revisão
SELECT idProduto, nome, preco FROM Produto 
WHERE idProduto IN (1, 4);
-- Resultado:
/*  1	Urna Funerária de Madeira Nobre (Carvalho)	3500.00
    4	Placa Memorial em Bronze Personalizada	850.00 */

-- 2. Rotina de vistoria e manutenção de Jazigos
SELECT 
    j.idJazigo, 
    j.numero, 
    tj.nome AS 'tipo de jazigo', 
    j.idStatus, 
    j.data_ultima_manutencao,
    DATEDIFF(CURDATE(), data_ultima_manutencao) AS dias_sem_manutencao
FROM Jazigo j
INNER JOIN TipoJazigo tj ON j.idTipoJazigo = tj.idTipoJazigo
WHERE data_ultima_manutencao <= DATE_SUB(CURDATE(), INTERVAL 180 DAY);
-- Resultado:
/*  6	401	Jazigo Perpétuo Familiar Luxo - Ala Sul	3	2026-03-15	268
    8	501	Jardim Familiar	5	2026-04-10	242 */

-- 3. Monitorar vendas e contratações no mês atual
SELECT
    idCliente,
    idProduto,
    data_compra,
    quantidade
FROM Compra
WHERE data_compra >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);
-- Resultado:
/*  2	4	2026-12-03	1
    3	3	2026-12-05	2
    4	1	2026-12-07	1*/

SELECT
    idCliente,
    idServico,
    data_contratacao,
    desconto,
    idStatus
FROM Contrata
WHERE data_contratacao >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);
-- Resultado:
/*  2	5	2026-12-02	0.00	6
    3	6	2026-12-04	0.00	6
    4	4	2026-12-06	100.00	7 */

/*  4. Jazigos individuais marcados como 'Disponível', mas que já possuem falecido sepultado (inconsistência)
 e vice-versa, Jazigos marcados como 'Ocupado' mas que não possuem falecido sepultado (inconsistência). */
SELECT 
    j.idJazigo, 
    j.numero, 
    tj.nome AS tipo_jazigo, 
    j.vagas, 
    j.idStatus AS 'Status do Jazigo',
    COUNT(f.idFalecido) AS total_sepultados
FROM Jazigo j
INNER JOIN TipoJazigo tj ON j.idTipoJazigo = tj.idTipoJazigo
INNER JOIN Falecido f ON j.idJazigo = f.idJazigo
-- LEFT JOIN Falecido f ON j.idJazigo = f.idJazigo
GROUP BY j.idJazigo, j.numero, tj.nome, j.vagas, j.idStatus
HAVING COUNT(f.idFalecido) >= j.vagas 
-- HAVING COUNT(f.idFalecido) < j.vagas -- vagas disponíveis
; -- Fim da instrução
-- Resultado:
/*  2	102	Individual	1	5	1
    4	202	Gaveta Individual	1	5	1 */

-- 5. Contratos antigos (anteriores a julho/2026) que ainda constam como 'Vigente' (ou status inicial) mas já foram executados
SELECT 
    co.idCliente, 
    co.idServico, 
    s.nome AS 'Serviço',
    co.data_contratacao, 
    ex.data_execucao
FROM Contrata co
INNER JOIN Servico s ON co.idServico = s.idServico
INNER JOIN Execucao ex ON co.idServico = ex.idServico
WHERE co.data_contratacao < '2026-07-01'; -- Data do último contrato registrado antes da entidade StatusOperacional ser criada.
-- Resultado:
/* 1	1	Tanatopraxia e Preparação de Corpo	2026-03-10	2026-03-10
1	2	Organização de Cerimônia de Velório	2026-03-10	2026-03-11
2	3	Serviço de Sepultamento Standard	2026-04-02	2026-04-03
4	3	Serviço de Sepultamento Standard	2026-06-20	2026-04-03
2	3	Serviço de Sepultamento Standard	2026-04-02	2026-06-21
4	3	Serviço de Sepultamento Standard	2026-06-20	2026-06-21
3	5	Manutenção e Jardinagem Anual de Jazigo	2026-05-15	2026-05-16 */

-- 6. Funcionários com status estático (Desatualizado), ativos e inativos.
SELECT 
    f.idFuncionario, 
    f.nome AS 'Nome do Funcionário', 
    o.nome AS ocupacao, 
    f.idStatus
FROM Funcionario f
INNER JOIN Ocupacao o ON f.idOcupacao = o.idOcupacao
WHERE idStatus IN (1, 2); -- Status 1 = Ativo, Status 2 = Inativo
-- WHERE idStatus = 'Ativo' OR idStatus = 'Inativo' -- Modelo antigo
; -- Fim da Instrução
-- Resultado:
/*  1	Carlos Alberto Ramos	Sepultador	1
    2	Beatriz Souza Cruz	Atendente Comercial	1
    3	João Paulo Ferreira	Tanatopractor	1
    4	Luciana Maria Mendonça	Gerente Operacional	1
    5	Ricardo Augusto Lima	Jardineiro	1
    6	Mariana Costa Nogueira	Atendente Comercial	1
    7	Fernando Henrique Alves	Sepultador	2
    8	Didi Diana	Secretária	1
    9	Abraão Pereira	Sepultador	1 */

SELECT
    idCategoria,
    nome AS 'Nome da Categoria',
    descricao AS 'Descrição da Categoria'
FROM Categoria
; -- Fim da instrução
-- Resultado:
/*  1	Urnas	Urnas funerárias em madeiras nobres, ecológicas e modelos especiais.
    2	Ornamentação	Coroas de flores naturais, arranjos florais e itens de decoração para velório.
    3	Memoriais	Placas comemorativas em bronze, lápides em mármore e itens de identificação permanente.
    4	Velas e Paramentos	Velas votivas, castiçais e artigos religiosos para cerimônias e homenagens.
    5	Jardinagem e Conservação	Vasos, insumos e itens de manutenção estética para jazigos e túmulos.
    99	Teste	Categoria de testes */

-- =========================================================================
--  INVESTIGAÇÃO PARA EXPURGO (DELETES)
-- =========================================================================

-- Verificando categoria Teste para exclusão
SELECT 
    idCategoria,
    nome AS 'Nome da Categoria'
FROM Categoria
WHERE idCategoria = 99; -- Categoria de teste
-- Resultado:
/*  99	Teste*/

SELECT 
    idFuncionario,
    nome AS 'Nome do Funcionário'
FROM Funcionario
WHERE idFuncionario > 0; -- Verificando todos os funcionários cadastrados 
-- Resultado:
/*  1	Carlos Alberto Ramos
    2	Beatriz Souza Cruz
    3	João Paulo Ferreira
    4	Luciana Maria Mendonça
    5	Ricardo Augusto Lima
    7	Fernando Henrique Alves
    8	Didi Diana
    9	Abraão Pereira */

-- Verificando funcionários com registros de execução de serviços pendentes de exclusão.
SELECT 
    f.idFuncionario AS 'Código do Funcionario',
    f.nome AS 'Nome do Funcionário',
    s.idServico AS 'Código do Serviço',
    s.nome AS 'Nome do Serviço'
FROM Funcionario f LEFT JOIN Execucao ex ON f.idFuncionario = ex.idFuncionario LEFT JOIN Servico s ON ex.idServico = s.idServico
-- WHERE idFuncionario > 0 AND idServico IS NUL -- Verificando todos os funcionários cadastrados sem registros de execução de serviços
; -- fim da instrução
-- Resultado:
/*  1	Carlos Alberto Ramos	3	Serviço de Sepultamento Standard
    1	Carlos Alberto Ramos	3	Serviço de Sepultamento Standard
    2	Beatriz Souza Cruz	    6	Memorial Interativo EternumAI (Assinatura Mensal)
    3	João Paulo Ferreira	    1	Tanatopraxia e Preparação de Corpo
    4	Luciana Maria Mendonça	2	Organização de Cerimônia de Velório
    5	Ricardo Augusto Lima	5	Manutenção e Jardinagem Anual de Jazigo
    6   Mariana Costa Nogueira (NULL) (NULL)
    7	Fernando Henrique Alves(NULL) (NULL)
    8	Didi Diana		       (NULL) (NULL)
    9	Abraão Pereira		   (NULL) (NULL)*/

-- =========================================================================
-- ETAPA 3: RELATÓRIOS GERENCIAIS E ANÁLISE CRUZADAS
-- =========================================================================

/* 3.1. Relatório de Cruzamento Completo (INNER JOIN + ORDER BY):
Pergunta de negócio: Quais produtos foram adquiridos pelos clientes, suas categorias,
quantidades, descontos aplicados e o valor 
líquido final, ordenados da compra mais recente para a mais antiga e do 
maior para o menor faturamento líquido? */
SELECT 
    c.idCliente AS 'Código do Cliente',
    c.nome AS 'Nome do Cliente',
    cat.nome AS 'Categoria do Produto',
    p.nome AS 'Produto Adquirido',
    co.quantidade AS 'Quantidade',
    p.preco AS 'Preço Unitário (R$)',
    co.desconto AS 'Desconto (R$)',
    ((p.preco * co.quantidade) - co.desconto) AS 'Valor Líquido (R$)',
    co.data_compra AS 'Data da Compra'
FROM Cliente c
INNER JOIN Compra co ON c.idCliente = co.idCliente
INNER JOIN Produto p ON co.idProduto = p.idProduto
INNER JOIN Categoria cat ON p.idCategoria = cat.idCategoria
ORDER BY co.data_compra DESC, ((p.preco * co.quantidade) - co.desconto) DESC;
-- Resultado:
/*  4	Roberto Souza	Urnas	Urna Funerária de Madeira Nobre (Carvalho)	1	3850.00	200.00	3650.00	2026-12-07
    3	Mariana Oliveira	Ornamentação	Coroa de Flores Naturais Premium	2	450.00	0.00	900.00	2026-12-05
    2	Carlos Eduardo Santos	Memoriais	Placa Memorial em Bronze Personalizada	1	850.00	50.00	800.00	2026-12-03
    4	Roberto Souza	Memoriais	Lápide em Mármore Polido	1	1800.00	0.00	1800.00	2026-06-25
    3	Mariana Oliveira	Memoriais	Placa Memorial em Bronze Personalizada	1	850.00	0.00	850.00	2026-05-20
    2	Carlos Eduardo Santos	Urnas	Urna Funerária Ecológica Biodegradável	1	2200.00	0.00	2200.00	2026-04-02
    1	Ana Silva	Urnas	Urna Funerária de Madeira Nobre (Carvalho)	1	3850.00	0.00	3850.00	2026-03-10
    1	Ana Silva	Ornamentação	Coroa de Flores Naturais Premium	2	450.00	80.00	820.00	2026-03-10*/

/* 3.2. Relatório de Ociosidade ou Pendências (LEFT JOIN + WHERE ... IS NULL):
Pergunta de negócio: Quais clientes cadastrados no sistema ainda não 
contrataram nenhum serviço cemiterial nem realizaram nenhuma compra na loja, 
ordenados por ordem alfabética? */
SELECT 
    c.idCliente AS 'Código do Cliente',
    c.nome AS 'Nome do Cliente',
    c.email AS 'E-mail de Contato',
    c.telefone AS 'Telefone',
    c.dataInscricao AS 'Data de Inscrição'
FROM Cliente c
LEFT JOIN Contrata co ON c.idCliente = co.idCliente
LEFT JOIN Compra cp ON c.idCliente = cp.idCliente
WHERE co.idCliente IS NULL AND cp.idCliente IS NULL
ORDER BY c.nome ASC;
-- Resultado:
/* 5	Fernanda Lima	fernanda.lima@email.com	21977776666	2026-07-05 */

/* 3.3. Relatório de Indicadores e Agrupamento (INNER JOIN + GROUP BY + Funções de Agregação):
Pergunta de negócio: Qual é o desempenho financeiro e o volume de vendas 
por categoria de produto, exibindo a quantidade de pedidos realizados, o 
total de itens vendidos, o ticket médio líquido e o faturamento total 
líquido, ordenados da categoria mais lucrativa para a menos lucrativa? */

SELECT 
    cat.idCategoria AS 'Código da Categoria',
    cat.nome AS 'Categoria',
    COUNT(co.idProduto) AS 'Total de Pedidos',
    SUM(co.quantidade) AS 'Unidades Vendidas',
    ROUND(AVG((p.preco * co.quantidade) - co.desconto), 2) AS 'Ticket Médio Líquido (R$)',
    SUM((p.preco * co.quantidade) - co.desconto) AS 'Faturamento Líquido Total (R$)'
FROM Categoria cat
INNER JOIN Produto p ON cat.idCategoria = p.idCategoria
INNER JOIN Compra co ON p.idProduto = co.idProduto
GROUP BY cat.idCategoria, cat.nome
ORDER BY SUM((p.preco * co.quantidade) - co.desconto) DESC;

-- Resultado:
/*  1	Urnas	3	3	3233.33	9700.00
    3	Memoriais	3	3	1150.00	3450.00
    2	Ornamentação	2	4	860.00	1720.00*/