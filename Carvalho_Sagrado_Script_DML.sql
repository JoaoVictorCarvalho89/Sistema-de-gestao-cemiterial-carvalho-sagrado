-- =========================================================================
-- SCRIPT SQL DML: MODELO FÍSICO - CEMITÉRIO CARVALHO SAGRADO
-- =========================================================================

/* =========================================================================
    INSERTS: INSERINDO DADOS NAS TABELAS
    Inserções de dados fictícios para manipulação 
========================================================================= */

USE CemiterioCarvalhoSagradoDB; -- Seleciona o banco de dados CemiterioCarvalhoSagradoDB para inserção de dados

/* =========================================================================
    Cenário 1 — Expansão da marca com novas Unidades Regionais e Infraestrutura de Jazigos: 
    Carvalho Sagrado cadastrou suas 5 unidades regionais e mapeou os jazigos 
    iniciais disponíveis em cada unidade antes de qualquer sepultamento.
========================================================================= */

INSERT INTO UnidadeRegional (idUnidadeRegional, nome, endereco, telefone) 
VALUES 
    (1, 'Unidade Central - São Paulo', 'Av. das Orquídeas, 500 - São Paulo/SP', '1133334444'),
    (2, 'Unidade Fluminense - Rio de Janeiro', 'Rua dos Ciprestes, 120 - Rio de Janeiro/RJ', '2133335555'),
    (3, 'Unidade Mineira - Belo Horizonte', 'Alameda dos Ipês, 80 - Belo Horizonte/MG', '3133336666'),
    (4, 'Unidade Paulista Interior - Campinas', 'Rodovia das Acácias, Km 12 - Campinas/SP', '1933337777'),
    (5, 'Unidade Sulista - Curitiba', 'Rua das Araucárias, 410 - Curitiba/PR', '4133338888');

/* =========================================================================
    NOTA DE MANUTENÇÃO EVOLUTIVA (NORMALIZAÇÃO DE STATUS):
    Os comandos INSERT originais de Jazigo e Funcionario abaixo foram comentados 
    porque utilizavam colunas de texto estático ('status_jazigo' e 'status_funcionario'), 
    que foram substituídas pela chave estrangeira 'idStatus'.
========================================================================= */

-- -------------------------------------------------------------------------
-- 1. Tabela Jazigo (Cenário 1)
-- -------------------------------------------------------------------------

/* INSERT ULTRAPASSADO (Substituído pela versão normalizada abaixo):
INSERT INTO Jazigo (idJazigo, numero, tipo, status_jazigo, vagas, idUnidadeRegional)
VALUES
    (1, 101, 'Perpétuo Familiar', 'Disponível', 4, 1),
    (2, 102, 'Individual', 'Ocupado', 1, 1),
    (3, 201, 'Perpétuo Familiar', 'Disponível', 3, 2),
    (4, 202, 'Gaveta Individual', 'Ocupado', 1, 2),
    (5, 301, 'Jardim Familiar', 'Disponível', 6, 3);
*/

/* =========================================================================
    Cenário 2 — Contratação de Equipe e Catálogo de Produtos e Serviços:
    Com as unidades estruturadas, a diretoria contratou a equipe operacional 
    (sepultadores, tanatopractores, gerentes e jardineiros) e definiu a tabela 
    oficial de serviços funerários e produtos memoriais.
========================================================================= */

/* INSERT ULTRAPASSADO
INSERT INTO Funcionario (idFuncionario, cpfFuncionario, nome, telefone, ocupacao, status_funcionario, idUnidadeRegional)
VALUES
    (1, '11122233344', 'Carlos Alberto Ramos', '11911112222', 'Sepultador', 'Ativo', 1),
    (2, '22233344455', 'Beatriz Souza Cruz', '11922223333', 'Atendente Comercial', 'Ativo', 1),
    (3, '33344455566', 'João Paulo Ferreira', '21933334444', 'Tanatopractor', 'Ativo', 2),
    (4, '44455566677', 'Luciana Maria Mendonça', '21944445555', 'Gerente Operacional', 'Ativo', 2),
    (5, '55566677788', 'Ricardo Augusto Lima', '31955556666', 'Jardineiro', 'Ativo', 3);
*/

INSERT INTO Servico (idServico, nome, descricao, preco)
VALUES
    (1, 'Tanatopraxia e Preparação de Corpo', 'Higienização, conservação e restauração estética para velório.', 1200.00),
    (2, 'Organização de Cerimônia de Velório', 'Locação de salão nobre por 24h com suporte de cerimonial.', 1500.00),
    (3, 'Serviço de Sepultamento Standard', 'Abertura, fechamento e lacração técnica do jazigo.', 850.00),
    (4, 'Exumação e Manutenção de Ossuário', 'Procedimento legal de exumação e transferência para ossuário.', 950.00),
    (5, 'Manutenção e Jardinagem Anual de Jazigo', 'Limpeza mensal, poda de grama e conservação de lápide por 12 meses.', 450.00);

/* =========================================================================
    Tabela Produto (Cenário 2) NOTA (Categoria)
    Depois de criar a entidade Categoria, este insert ficou obsolteto, pois usa 
    valores estáticos
========================================================================= */

/* INSERT INTO Produto (idProduto, nome, preco, idCategoria)
VALUES
    (1, 'Urna Funerária de Madeira Nobre (Carvalho)', 3500.00, 1), -- Categoria: Urnas
    (2, 'Urna Funerária Ecológica Biodegradável', 2200.00, 1),    -- Categoria: Urnas
    (3, 'Coroa de Flores Naturais Premium', 450.00, 2),            -- Categoria: Ornamentação
    (4, 'Placa Memorial em Bronze Personalizada', 850.00, 3),     -- Categoria: Memoriais
    (5, 'Lápide em Mármore Polido', 1800.00, 3);                  -- Categoria: Memoriais
 */

/* =========================================================================
    Cenário 3 — Cadastro de Clientes Titulares e Registro de Óbitos:
    Durante os primeiros meses de operação, cinco famílias procuraram as 
    unidades para realizar o cadastro dos titulares responsáveis e registrar 
    o sepultamento de seus entes queridos nos respectivos jazigos.
========================================================================= */

INSERT INTO Cliente (idCliente, cpfCliente, nome, dataNascimento, dataInscricao, email, endereco, senha, telefone) 
VALUES 
    (1, '12345678901', 'Ana Silva', '1985-04-12', '2026-03-08', 'ana.silva@email.com', 'Rua das Flores, 123 - São Paulo/SP', 'hash_senha_123', '11987654321'), -- Em 08/03/2026, Ana Silva se inscreveu.
    (2, '23456789012', 'Carlos Eduardo Santos', '1990-08-25', '2026-04-01', 'carlos.santos@email.com', 'Av. Paulista, 1000 - São Paulo/SP', 'hash_senha_456', '11976543210'), -- Em 01/04/2026, Carlos Eduardo Santos se inscreveu.
    (3, '34567890123', 'Mariana Oliveira', '1995-11-03', '2026-05-12', 'mariana.oliveira@email.com', 'Rua dos Pinheiros, 45 - Rio de Janeiro/RJ', 'hash_senha_789', '21988887777'), -- Em 12/05/2026, Mariana Oliveira se inscreveu.
    (4, '45678901234', 'Roberto Souza', '1978-01-30', '2026-06-18', 'roberto.souza@email.com', 'Rua Bahia, 500 - Belo Horizonte/MG', 'hash_senha_abc', '31999998888'), -- Em 18/06/2026, Roberto Souza se inscreveu.
    (5, '56789012345', 'Fernanda Lima', '2001-06-18', '2026-07-05', 'fernanda.lima@email.com', 'Av. das Américas, 250 - Rio de Janeiro/RJ', 'hash_senha_def', '21977776666'); -- Em 05/07/2026, Fernanda Lima se inscreveu.

/* O Insert abaixo está comentado, não obsolecência, mas porque devido às modificações 
na tabela Jazigo, ao rodar este insert, ele retornará um erro, e eu pretendo deixar este
insert para obedecer à ordem dos cenários. Vou colocá-lo entre os últimos inserts. */

/* INSERT INTO Falecido (idFalecido, certObito, nome, dataNascimento, cpf, idCliente, idJazigo)
VALUES
    (1, 'OB123456789-01', 'António da Silva', '1942-03-15', '11100099988', 1, 2),       -- Ocupou o jazigo individual 2
    (2, 'OB987654321-02', 'Maria Francisca Santos', '1938-11-20', '22200099977', 2, 1), -- Ocupou 1 das 4 vagas do jazigo familiar 1
    (3, 'OB456789123-03', 'José Manuel Oliveira', '1950-07-10', '33300099966', 3, 3),   -- Ocupou 1 das 3 vagas do jazigo familiar 3
    (4, 'OB789123456-04', 'Helena Maria Souza', '1965-01-25', '44400099955', 4, 4),     -- Ocupou o jazigo individual 4
    (5, 'OB321654987-05', 'Gabriel Ferreira Lima', '1998-09-05', '55500099944', 5, 5);  -- Ocupou 1 das 6 vagas do jazigo familiar 5
 */

/* =========================================================================
    Cenário 4 — Contratação de Serviços e Aquisição de Produtos Funerários:
    Para a realização das cerimônias, homenagens e manutenção dos jazigos, 
    os clientes contrataram serviços específicos (alguns com desconto comercial) 
    e adquiriram urnas, coroas de flores e memoriais.
========================================================================= */

/* INSERT ULTRAPASSADO
INSERT INTO Contrata (idCliente, idServico, data_contratacao, desconto)
VALUES 
    (1, 1, '2026-03-10', 100.00), -- Ana contratou Tanatopraxia com R$ 100 de desconto
    (1, 2, '2026-03-10', 0.00),   -- Ana contratou Cerimônia de Velório pelo valor integral
    (2, 3, '2026-04-02', 50.00),  -- Carlos Eduardo contratou Sepultamento Standard com desconto
    (3, 5, '2026-05-15', 0.00),   -- Mariana contratou Jardinagem Anual
    (4, 3, '2026-06-20', 0.00);   -- Roberto contratou Sepultamento Standard */

/* O Insert abaixo está comentado, não obsolecência, mas porque devido às modificações 
na tabela Produto, ao rodar este insert, ele retornará um erro, e eu pretendo deixar este
insert para obedecer à ordem dos cenários. Vou colocá-lo entre os últimos inserts. */
/* INSERT INTO Compra (idCliente, idProduto, data_compra, quantidade)
VALUES
    (1, 1, '2026-03-10', 1), -- Ana comprou 1 Urna de Carvalho
    (1, 3, '2026-03-10', 2), -- Ana comprou 2 Coroas de Flores
    (2, 2, '2026-04-02', 1), -- Carlos Eduardo comprou 1 Urna Ecológica
    (3, 4, '2026-05-20', 1), -- Mariana comprou 1 Placa Memorial em Bronze
    (4, 5, '2026-06-25', 1); -- Roberto comprou 1 Lápide em Mármore */

/* =========================================================================
    Cenário 5 — Execução Operacional dos Serviços Contratados:
    Por fim, os funcionários designados em cada unidade regional executaram 
    os serviços contratados pelos clientes, registrando a data e a duração 
    de cada atendimento operacional.
========================================================================= */

/* O Insert abaixo está comentado, não obsolecência, mas porque devido às modificações 
na tabela Produto, ao rodar este insert, ele retornará um erro, e eu pretendo deixar este
insert para obedecer à ordem dos cenários. Vou colocá-lo entre os últimos inserts. */
/* INSERT INTO Execucao (idFuncionario, idServico, data_execucao, duracao)
VALUES
    (3, 1, '2026-03-10', '02:00:00'), -- João Paulo (Tanatopractor) realizou Tanatopraxia
    (4, 2, '2026-03-11', '04:00:00'), -- Luciana (Gerente) coordenou Cerimônia de Velório
    (1, 3, '2026-04-03', '01:30:00'), -- Carlos (Sepultador) realizou Sepultamento Standard
    (5, 5, '2026-05-16', '03:00:00'), -- Ricardo (Jardineiro) realizou Jardinagem Anual
    (1, 3, '2026-06-21', '01:45:00'); -- Carlos (Sepultador) realizou segundo Sepultamento Standard */

/* =========================================================================
    Cenário 6 — Inovação Digital e Memorial Interativo com Inteligência Artificial:
    Buscando diferenciar-se da concorrência, a equipe de marketing do Cemitério 
    Carvalho Sagrado lançou um serviço web exclusivo de duração contínua em 
    parceria com a Big Tech fictícia "EternumAI". O serviço, disponível no plano 
    funerário mais completo por R$ 100,00 mensais, eterniza a personalidade do 
    ente querido em um chatbot de IA para que a família possa "revisitá-lo".
========================================================================= */

INSERT INTO Servico (idServico, nome, descricao, preco)
VALUES
    (6, 'Memorial Interativo EternumAI (Assinatura Mensal)', 'Serviço web exclusivo em parceria com a Big Tech EternumAI: recriação conversacional do ente querido via chatbot de IA (plano contínuo).', 100.00);

/* INSERT ULTRAPASSADO 
INSERT INTO Contrata (idCliente, idServico, data_contratacao, desconto)
VALUES
    (1, 6, '2026-07-15', 0.00); -- Ana Silva (cliente do plano premium) contratou o chatbot memorial por R$ 100,00/mês
 */

-- Insert indexado em baixo
/* INSERT INTO Execucao (idFuncionario, idServico, data_execucao, duracao)
VALUES
    (2, 6, '2026-07-16', '01:00:00'); -- Beatriz (Atendente Comercial) realizou a ativação e integração web do perfil na plataforma EternumAI */

/* =========================================================================
    Cenário 7 — Para gerenciar melhor as categorias de produtos visando possíveis
    alterações e adições de novas categorias para produtos, inserimos novas linhas 
    referentes às categorias já existentes na nova tabela
========================================================================= */

INSERT INTO Categoria (idCategoria, nome, descricao, data_criacao)
VALUES
    (1, 'Urnas', 'Urnas funerárias em madeiras nobres, ecológicas e modelos especiais.', '2026-02-01'),
    (2, 'Ornamentação', 'Coroas de flores naturais, arranjos florais e itens de decoração para velório.', '2026-02-01'),
    (3, 'Memoriais', 'Placas comemorativas em bronze, lápides em mármore e itens de identificação permanente.', '2026-02-01'),
    (4, 'Velas e Paramentos', 'Velas votivas, castiçais e artigos religiosos para cerimônias e homenagens.', '2026-02-05'),
    (5, 'Jardinagem e Conservação', 'Vasos, insumos e itens de manutenção estética para jazigos e túmulos.', '2026-02-05'),
    (99, 'Teste', 'Categoria de testes', '2026-12-08'); -- Categoria de teste para validação de inserção

/* =========================================================================
    Cenário 8 — Entidades como Funcionário, Jazigo e Contrato tinha colunas com valores
    estáticos "ativo", "Inativo", etc. Assim como Categoria, a entidade Status foi criada
    para facilitar a edição destes valores.
========================================================================= */

INSERT INTO StatusOperacional (idStatus, nome, descricao, data_criacao)
VALUES
    (1, 'Ativo', 'Funcionário em atividade operacional regular na unidade.', '2026-02-01'),
    (2, 'Inativo', 'Funcionário afastado, desligado ou aguardando ativação.', '2026-02-01'),
    (3, 'Disponível', 'Jazigo com vagas livres disponível para sepultamento.', '2026-02-01'),
    (4, 'Ocupado', 'Jazigo com capacidade máxima atingida.', '2026-02-01'),
    (5, 'Indisponível', 'Jazigo bloqueado, reservado ou em manutenção estrutural.', '2026-02-01'),
    (6, 'Vigente', 'Contrato de serviço em andamento ou ativo.', '2026-02-01'),
    (7, 'Concluído', 'Serviço contratado já executado e encerrado.', '2026-02-01'),
    (8, 'Cancelado', 'Contrato cancelado antes da execução.', '2026-02-01');

-- Versão atualizada dos insert obsoletos para manipulação e testes.
INSERT INTO Jazigo (idJazigo, numero, tipo, idStatus, vagas, idUnidadeRegional)
VALUES
    (1, 101, 'Perpétuo Familiar', 3, 4, 1), -- Ainda possui 3 vagas livres após 1 sepultamento
    (2, 102, 'Individual', 4, 1, 1),        -- Totalmente ocupado (1 vaga = 1 falecido)
    (3, 201, 'Perpétuo Familiar', 3, 3, 2), -- Ainda possui 2 vagas livres após 1 sepultamento
    (4, 202, 'Gaveta Individual', 4, 1, 2), -- Totalmente ocupado (1 vaga = 1 falecido)
    (5, 301, 'Jardim Familiar', 3, 6, 3);   -- Ainda possui 5 vagas livres após 1 sepultamento

    -- Versão atualizada utilizando idStatus (1 = Ativo):
INSERT INTO Funcionario (idFuncionario, cpfFuncionario, nome, telefone, ocupacao, idStatus, idUnidadeRegional)
VALUES
    (1, '11122233344', 'Carlos Alberto Ramos', '11911112222', 'Sepultador', 1, 1),
    (2, '22233344455', 'Beatriz Souza Cruz', '11922223333', 'Atendente Comercial', 1, 1),
    (3, '33344455566', 'João Paulo Ferreira', '21933334444', 'Tanatopractor', 1, 2),
    (4, '44455566677', 'Luciana Maria Mendonça', '21944445555', 'Gerente Operacional', 1, 2),
    (5, '55566677788', 'Ricardo Augusto Lima', '31955556666', 'Jardineiro', 1, 3);

INSERT INTO Execucao (idFuncionario, idServico, data_execucao, duracao)
VALUES
    (3, 1, '2026-03-10', '02:00:00'), -- João Paulo (Tanatopractor) realizou Tanatopraxia
    (4, 2, '2026-03-11', '04:00:00'), -- Luciana (Gerente) coordenou Cerimônia de Velório
    (1, 3, '2026-04-03', '01:30:00'), -- Carlos (Sepultador) realizou Sepultamento Standard
    (5, 5, '2026-05-16', '03:00:00'), -- Ricardo (Jardineiro) realizou Jardinagem Anual
    (1, 3, '2026-06-21', '01:45:00'); -- Carlos (Sepultador) realizou segundo Sepultamento Standard

INSERT INTO Execucao (idFuncionario, idServico, data_execucao, duracao)
VALUES
    (2, 6, '2026-07-16', '01:00:00'); -- Beatriz (Atendente Comercial) realizou a ativação e integração web do perfil na plataforma EternumAI

INSERT INTO Falecido (idFalecido, certObito, nome, dataNascimento, cpf, idCliente, idJazigo)
VALUES
    (1, 'OB123456789-01', 'António da Silva', '1942-03-15', '11100099988', 1, 2),       -- Ocupou o jazigo individual 2
    (2, 'OB987654321-02', 'Maria Francisca Santos', '1938-11-20', '22200099977', 2, 1), -- Ocupou 1 das 4 vagas do jazigo familiar 1
    (3, 'OB456789123-03', 'José Manuel Oliveira', '1950-07-10', '33300099966', 3, 3),   -- Ocupou 1 das 3 vagas do jazigo familiar 3
    (4, 'OB789123456-04', 'Helena Maria Souza', '1965-01-25', '44400099955', 4, 4),     -- Ocupou o jazigo individual 4
    (5, 'OB321654987-05', 'Gabriel Ferreira Lima', '1998-09-05', '55500099944', 5, 5);  -- Ocupou 1 das 6 vagas do jazigo familiar 5

INSERT INTO Produto (idProduto, nome, preco, idCategoria)
VALUES
    (1, 'Urna Funerária de Madeira Nobre (Carvalho)', 3500.00, 1), -- Categoria: Urnas
    (2, 'Urna Funerária Ecológica Biodegradável', 2200.00, 1),    -- Categoria: Urnas
    (3, 'Coroa de Flores Naturais Premium', 450.00, 2),            -- Categoria: Ornamentação
    (4, 'Placa Memorial em Bronze Personalizada', 850.00, 3),     -- Categoria: Memoriais
    (5, 'Lápide em Mármore Polido', 1800.00, 3);                  -- Categoria: Memoriais

INSERT INTO Compra (idCliente, idProduto, data_compra, quantidade)
VALUES
    (1, 1, '2026-03-10', 1), -- Ana comprou 1 Urna de Carvalho
    (1, 3, '2026-03-10', 2), -- Ana comprou 2 Coroas de Flores
    (2, 2, '2026-04-02', 1), -- Carlos Eduardo comprou 1 Urna Ecológica
    (3, 4, '2026-05-20', 1), -- Mariana comprou 1 Placa Memorial em Bronze
    (4, 5, '2026-06-25', 1); -- Roberto comprou 1 Lápide em Mármore

-- Cenário 4 (Contratos de serviços realizados)
INSERT INTO Contrata (idCliente, idServico, data_contratacao, desconto, idStatus)
VALUES 
    (1, 1, '2026-03-10', 100.00, 7), -- Concluído
    (1, 2, '2026-03-10', 0.00, 7),   -- Concluído
    (2, 3, '2026-04-02', 50.00, 7),  -- Concluído
    (3, 5, '2026-05-15', 0.00, 7),   -- Concluído
    (4, 3, '2026-06-20', 0.00, 7);   -- Concluído

-- Cenário 6 (Assinatura contínua EternumAI)
INSERT INTO Contrata (idCliente, idServico, data_contratacao, desconto, idStatus)
VALUES
    (1, 6, '2026-07-15', 0.00, 6);   -- Vigente (assinatura mensal ativa)

/* =========================================================================
    Cenário 9 — Movimentações Recentes (Dezembro de 2026):
    Registros de vendas de produtos e contratações de serviços realizados no 
    mês atual para alimentar os relatórios e consultas de monitoramento mensal.
========================================================================= */

-- 1. Novas compras de produtos em dezembro/2026
INSERT INTO Compra (idCliente, idProduto, data_compra, quantidade, desconto)
VALUES
    (2, 4, '2026-12-03', 1, 50.00),  -- Carlos Eduardo comprou 1 Placa Memorial em Bronze com R$ 50 de desconto
    (3, 3, '2026-12-05', 2, 0.00),   -- Mariana Oliveira comprou 2 Coroas de Flores Naturais Premium
    (4, 1, '2026-12-07', 1, 200.00); -- Roberto Souza comprou 1 Urna de Carvalho com R$ 200 de desconto

-- 2. Novas contratações de serviços em dezembro/2026 (idStatus: 6 = Vigente, 7 = Concluído)
INSERT INTO Contrata (idCliente, idServico, data_contratacao, desconto, idStatus)
VALUES
    (2, 5, '2026-12-02', 0.00, 6),   -- Carlos Eduardo contratou Manutenção e Jardinagem Anual (Vigente)
    (3, 6, '2026-12-04', 0.00, 6),   -- Mariana Oliveira assinou o Memorial Interativo EternumAI (Vigente)
    (4, 4, '2026-12-06', 100.00, 7); -- Roberto Souza contratou Exumação e Manutenção de Ossuário (Concluído)

-- 3. Novos jazigos cadastrados (idStatus: 3 = Disponível, 5 = Indisponível)
INSERT INTO Jazigo (idJazigo, numero, tipo, idStatus, vagas, idUnidadeRegional, data_ultima_manutencao)
VALUES
    (6, 401, 'Jazigo Perpétuo Familiar Luxo - Ala Sul', 3, 4, 4, '2026-03-15'), -- Campinas/SP (sem manutenção há > 180 dias)
    (7, 402, 'Gaveta Individual', 3, 1, 4, '2026-12-01'),                       -- Campinas/SP (manutenção recente)
    (8, 501, 'Jardim Familiar', 5, 6, 5, '2026-04-10');                         -- Curitiba/PR (Indisponível / em manutenção)

INSERT INTO Funcionario (idFuncionario, cpfFuncionario, nome, telefone, ocupacao, idStatus, idUnidadeRegional)
VALUES
    (6, '66677788899', 'Mariana Costa Nogueira', '19966667777', 'Atendente Comercial', 1, 4), -- Unidade Campinas/SP (Ativo)
    (7, '77788899900', 'Fernando Henrique Alves', '41977778888', 'Sepultador', 2, 5);         -- Unidade Curitiba/PR (Inativo)

INSERT INTO Funcionario (idFuncionario, cpfFuncionario, nome, telefone, ocupacao, idStatus, idUnidadeRegional)
VALUES
    (8, '88899900011', 'Didi Diana', '11988880000', 'Secretária', 1, 1),
    (9, '99900011122', 'Abraão Pereira', '21999991111', 'Coveiro', 1, 2);

/* =========================================================================
    Cenário 10 — Auditoria e Atualização Cadastral/Operacional
========================================================================= */

-- 1. Correção de telefones dos funcionários Didi Diana (ID 8) e Abraão Pereira (ID 9)
UPDATE Funcionario 
SET telefone = '+55(84)9420-6059' 
WHERE idFuncionario = 8;

UPDATE Funcionario 
SET telefone = '+55(84)9230-6018' 
WHERE idFuncionario = 9;

-- 2. Consertando cadastro de funcionário: Abraão Pereira definindo-o como "Sepultador"
UPDATE Funcionario 
SET ocupacao = 'Sepultador' 
WHERE idFuncionario = 9;

-- 3. Reajuste de preço da Urna Funerária de Madeira Nobre (PK: idProduto = 1)
UPDATE Produto 
SET preco = 3850.00 -- Valor ajustável conforme tabela vigente
WHERE idProduto = 1;

-- 4. Aplicação de desconto promocional na compra de 2 coroas de flores (PK Composta em Compra)
UPDATE Compra 
SET desconto = 80.00 -- Valor ajustável conforme campanha promocional
WHERE idCliente = 1 AND idProduto = 3 AND data_compra = '2026-03-10';

-- 5. Atualização da nomenclatura expandida do Jazigo 101 (PK: idJazigo = 1)
UPDATE Jazigo 
SET tipo = 'Jazigo Perpétuo Familiar Luxo - Ala Norte' 
WHERE idJazigo = 1;

-- 6. Registro da manutenção semestral realizada no Jazigo 401 (PK: idJazigo = 6)
UPDATE Jazigo 
SET data_ultima_manutencao = CURDATE() 
WHERE idJazigo = 6;

-- 7. Encerramento do contrato de jardinagem anual já executado (PK Composta em Contrata -> 7 = Concluído)
UPDATE Contrata 
SET idStatus = 7 
WHERE idCliente = 3 AND idServico = 5 AND data_contratacao = '2026-05-15';

-- 8. Desativação de funcionário por desligamento (PK: idFuncionario = 7 -> 2 = Inativo)
UPDATE Funcionario
SET idStatus = 2 
WHERE idFuncionario = 7;

/* =========================================================================
    Cenário 11 — Expurgo de Registros Inválidos.
========================================================================= */

-- 1. Remoção da categoria de teste sem produtos vinculados
DELETE FROM Categoria 
WHERE idCategoria = 99;

-- 2. Deletando funcionário demitido por justa causa 
DELETE FROM Execucao
WHERE idFuncionario = 6; -- Caso haja registros de execução vinculados ao funcionário, eles devem ser removidos antes de deletar o funcionário.
DELETE FROM Funcionario
WHERE idFuncionario = 6;

-- 3. Removendo produtos com categorias obsoletas (estáticas)
/* DELETE FROM Produto 
WHERE Categoria = 'Urnas' OR Categoria = 'Ornamentação' OR Categoria = 'Memoriais'; */

-- O bloco de código acima foi comentado, pois seu propósito já foi cumprido e não é mais necessário.

/* =========================================================================
    Cenário 12 — Normalização 3FN (Ocupação de Funcionários e Tipo de Jazigo)
========================================================================= */

-- 1. Inserção das Ocupações oficiais do cemitério
INSERT INTO Ocupacao (idOcupacao, nome, descricao, data_criacao)
VALUES
    (1, 'Sepultador', 'Responsável pela abertura, sepultamento, exumação e lacração técnica de jazigos.', '2026-02-01'),
    (2, 'Atendente Comercial', 'Atendimento às famílias, venda de planos, jazigos, urnas e suporte contratual.', '2026-02-01'),
    (3, 'Tanatopractor', 'Especialista em higienização, conservação e preparação estética para velório.', '2026-02-01'),
    (4, 'Gerente Operacional', 'Coordenação das equipes de campo, cerimoniais e gestão administrativa da unidade.', '2026-02-01'),
    (5, 'Jardineiro', 'Manutenção paisagística, poda e conservação estética das áreas verdes e túmulos.', '2026-02-01'),
    (6, 'Secretária', 'Apoio administrativo, controle documental, certidões de óbito e recepção.', '2026-02-01');

-- 2. Inserção dos Tipos de Jazigo oficiais
INSERT INTO TipoJazigo (idTipoJazigo, nome, descricao, data_criacao)
VALUES
    (1, 'Perpétuo Familiar', 'Jazigo subterrâneo perpétuo com múltiplas gavetas para membros da mesma família.', '2026-02-01'),
    (2, 'Individual', 'Sepultura unitária padrão destinada a um único sepultamento.', '2026-02-01'),
    (3, 'Gaveta Individual', 'Lóculo vertical unitário em galeria coberta com vedação hermética.', '2026-02-01'),
    (4, 'Jardim Familiar', 'Lote ajardinado a céu aberto com lápide horizontal e múltiplas vagas familiares.', '2026-02-01'),
    (5, 'Jazigo Perpétuo Familiar Luxo - Ala Norte', 'Mausoléu familiar revestido em granito nobre localizado na Ala Norte.', '2026-02-01'),
    (6, 'Jazigo Perpétuo Familiar Luxo - Ala Sul', 'Mausoléu familiar revestido em granito nobre localizado na Ala Sul.', '2026-02-01');

-- 9. Adequando tabelas à 1FN
-- Migrando os dados existentes da coluna endereço antiga para as novas colunas atômicas
UPDATE Cliente SET logradouro = 'Rua das Flores',   numero = '123',  bairro = 'Jardim Paulista', cidade = 'São Paulo',      uf = 'SP', cep = '01401000' WHERE idCliente = 1;
UPDATE Cliente SET logradouro = 'Av. Paulista',     numero = '1000', bairro = 'Bela Vista',      cidade = 'São Paulo',      uf = 'SP', cep = '01310100' WHERE idCliente = 2;
UPDATE Cliente SET logradouro = 'Rua dos Pinheiros',numero = '45',   bairro = 'Botafogo',        cidade = 'Rio de Janeiro', uf = 'RJ', cep = '22250040' WHERE idCliente = 3;
UPDATE Cliente SET logradouro = 'Rua Bahia',        numero = '500',  bairro = 'Centro',          cidade = 'Belo Horizonte', uf = 'MG', cep = '30160010' WHERE idCliente = 4;
UPDATE Cliente SET logradouro = 'Av. das Américas', numero = '250',  bairro = 'Barra da Tijuca', cidade = 'Rio de Janeiro', uf = 'RJ', cep = '22640100' WHERE idCliente = 5;

-- Unidade Regional
UPDATE UnidadeRegional SET logradouro = 'Estrada do Carvalho', numero = '1500', bairro = 'Bosque da Paz', cidade = 'São Paulo',      uf = 'SP', cep = '04500000' WHERE idUnidadeRegional = 1;
UPDATE UnidadeRegional SET logradouro = 'Av. das Palmeiras',   numero = '820',  bairro = 'Jardim Botânico', cidade = 'Rio de Janeiro', uf = 'RJ', cep = '22460000' WHERE idUnidadeRegional = 2;
UPDATE UnidadeRegional SET logradouro = 'Rodovia Serra Verde', numero = '310',  bairro = 'Pampulha',        cidade = 'Belo Horizonte', uf = 'MG', cep = '31270000' WHERE idUnidadeRegional = 3;
UPDATE UnidadeRegional SET logradouro = 'Rua das Acácias',     numero = '95',   bairro = 'Batel',           cidade = 'Curitiba',       uf = 'PR', cep = '80420000' WHERE idUnidadeRegional = 4;
UPDATE UnidadeRegional SET logradouro = 'Av. Beira Rio',       numero = '410',  bairro = 'Moinhos de Vento',cidade = 'Porto Alegre',   uf = 'RS', cep = '90570000' WHERE idUnidadeRegional = 5;

-- Migração das ocupações dos funcionários ativos (IDs 1 a 9, exceto 6 já excluído)
UPDATE Funcionario SET idOcupacao = 1 WHERE idFuncionario IN (1, 7, 9); -- Sepultador (Carlos, Fernando, Abraão)
UPDATE Funcionario SET idOcupacao = 2 WHERE idFuncionario = 2;           -- Atendente Comercial (Beatriz)
UPDATE Funcionario SET idOcupacao = 3 WHERE idFuncionario = 3;           -- Tanatopractor (João Paulo)
UPDATE Funcionario SET idOcupacao = 4 WHERE idFuncionario = 4;           -- Gerente Operacional (Luciana)
UPDATE Funcionario SET idOcupacao = 5 WHERE idFuncionario = 5;           -- Jardineiro (Ricardo)
UPDATE Funcionario SET idOcupacao = 6 WHERE idFuncionario = 8;           -- Secretária (Didi Diana)

-- 4. Migração dos tipos de jazigo existentes (IDs 1 a 8)
UPDATE Jazigo SET idTipoJazigo = 5 WHERE idJazigo = 1;           -- Jazigo Perpétuo Familiar Luxo - Ala Norte
UPDATE Jazigo SET idTipoJazigo = 2 WHERE idJazigo = 2;           -- Individual
UPDATE Jazigo SET idTipoJazigo = 1 WHERE idJazigo = 3;           -- Perpétuo Familiar
UPDATE Jazigo SET idTipoJazigo = 3 WHERE idJazigo IN (4, 7);     -- Gaveta Individual
UPDATE Jazigo SET idTipoJazigo = 4 WHERE idJazigo IN (5, 8);     -- Jardim Familiar
UPDATE Jazigo SET idTipoJazigo = 6 WHERE idJazigo = 6;           -- Jazigo Perpétuo Familiar Luxo - Ala Sul
