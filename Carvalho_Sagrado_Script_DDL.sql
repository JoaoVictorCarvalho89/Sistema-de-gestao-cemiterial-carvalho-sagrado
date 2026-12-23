-- =========================================================================
-- SCRIPT SQL DDL: MODELO FÍSICO - CEMITÉRIO CARVALHO SAGRADO
-- =========================================================================

-- Destruição do banco de dados
DROP DATABASE IF EXISTS CemiterioCarvalhoSagradoDB;

-- Criação do banco de dados
CREATE DATABASE IF NOT EXISTS CemiterioCarvalhoSagradoDB;
USE CemiterioCarvalhoSagradoDB; -- Seleciona o banco de dados CemiterioCarvalhoSagradoDB para criar tabelas

-- =========================================================================
--  TABELA UNIDADE REGIONAL (Entidade Forte)
-- =========================================================================

CREATE TABLE IF NOT EXISTS UnidadeRegional (
    idUnidadeRegional INT UNSIGNED NOT NULL PRIMARY KEY,
    nome VARCHAR(125) NOT NULL,
    endereco VARCHAR(255) NOT NULL,
    telefone VARCHAR(20) NOT NULL
);

-- =========================================================================
--  TABELA CLIENTE (Entidade Forte - Identificada por ID)
-- =========================================================================

CREATE TABLE IF NOT EXISTS Cliente (
	idCliente INT UNSIGNED NOT NULL PRIMARY KEY,
    cpfCliente VARCHAR(11) NOT NULL UNIQUE,
    nome VARCHAR(125) NOT NULL,
    dataNascimento DATE NOT NULL,
    dataInscricao DATE NOT NULL DEFAULT (CURRENT_DATE),
    email VARCHAR(125) NOT NULL UNIQUE,
    endereco VARCHAR(255) NOT NULL,
    senha VARCHAR(255) NOT NULL,
    telefone VARCHAR(20) NOT NULL,

    CONSTRAINT chk_cliente_datas CHECK (dataInscricao >= dataNascimento)
);

-- =========================================================================
--  TABELA STATUS (Entidade forte - Identificada por ID)
-- =========================================================================

CREATE TABLE IF NOT EXISTS StatusOperacional (
    idStatus INT UNSIGNED NOT NULL PRIMARY KEY,
    nome VARCHAR(50) NOT NULL UNIQUE,
    descricao VARCHAR(80) NOT NULL,
    data_criacao DATE NOT NULL DEFAULT (CURRENT_DATE)
);

-- =========================================================================
--  TABELA FUNCIONÁRIO (Lado N da Unidade Regional)
-- =========================================================================

CREATE TABLE IF NOT EXISTS Funcionario (
	idFuncionario INT UNSIGNED NOT NULL PRIMARY KEY,
    cpfFuncionario VARCHAR(11) NOT NULL UNIQUE,
    nome VARCHAR(125) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    ocupacao VARCHAR(50) NOT NULL,
    status_funcionario VARCHAR(20) NOT NULL DEFAULT 'Inativo',
    idUnidadeRegional INT UNSIGNED NOT NULL,
    
    CONSTRAINT fk_funcionario_unidade
        FOREIGN KEY (idUnidadeRegional)
        REFERENCES UnidadeRegional(idUnidadeRegional)
);

-- =========================================================================
--  TABELA SERVIÇO (Entidade Forte)
-- =========================================================================

CREATE TABLE IF NOT EXISTS Servico (
    idServico INT UNSIGNED NOT NULL PRIMARY KEY,
    nome VARCHAR(125) NOT NULL,
    descricao VARCHAR(255) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL CHECK (preco >= 0)
);

-- =========================================================================
--  TABELA CATEGORIA (Entidade Forte)
-- =========================================================================

CREATE TABLE IF NOT EXISTS Categoria (
    idCategoria INT UNSIGNED NOT NULL PRIMARY KEY,
    nome VARCHAR(125) NOT NULL UNIQUE,
    descricao VARCHAR(255) NOT NULL,
    data_criacao DATE NOT NULL DEFAULT (CURRENT_DATE)
);

-- =========================================================================
--  TABELA PRODUTO (Entidade Forte)
-- =========================================================================

CREATE TABLE IF NOT EXISTS Produto (
    idProduto INT UNSIGNED NOT NULL PRIMARY KEY,
    nome VARCHAR(125) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL CHECK (preco >= 0),
    idCategoria INT UNSIGNED NOT NULL,

    CONSTRAINT fk_categoria_produto
        FOREIGN KEY (idCategoria)
        REFERENCES Categoria(idCategoria)
);

-- =========================================================================
--  TABELA JAZIGO (Lado N da Unidade Regional)
-- =========================================================================

CREATE TABLE IF NOT EXISTS Jazigo (
    idJazigo INT UNSIGNED NOT NULL PRIMARY KEY,
    numero INT NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    status_jazigo VARCHAR(20) NOT NULL DEFAULT 'Indisponível',
    vagas INT NOT NULL check (vagas >= 0),
    idUnidadeRegional INT UNSIGNED NOT NULL,
    
    CONSTRAINT fk_jazigo_unidade
        FOREIGN KEY (idUnidadeRegional)
        REFERENCES UnidadeRegional(idUnidadeRegional)
);

-- =========================================================================
--  TABELA FALECIDO (Relaciona-se com Cliente e Jazigo)
-- =========================================================================

CREATE TABLE IF NOT EXISTS Falecido (
	idFalecido INT UNSIGNED NOT NULL PRIMARY KEY,
    certObito VARCHAR(50) NOT NULL UNIQUE,
    nome VARCHAR(125) NOT NULL,
    dataNascimento DATE NOT NULL,
    cpf VARCHAR(11) NOT NULL UNIQUE,
    idCliente INT UNSIGNED NOT NULL,
    idJazigo INT UNSIGNED NOT NULL,
    
    CONSTRAINT fk_falecido_cliente
        FOREIGN KEY (idCliente)
        REFERENCES Cliente(idCliente),
        
    CONSTRAINT fk_falecido_jazigo
        FOREIGN KEY (idJazigo)
        REFERENCES Jazigo(idJazigo)
);

-- =========================================================================
--  TABELA ASSOCIATIVA: EXECUÇÃO (Relacionamento M:N - Funcionário e Serviço)
-- =========================================================================

CREATE TABLE IF NOT EXISTS Execucao (
    idFuncionario INT UNSIGNED NOT NULL,
    idServico INT UNSIGNED NOT NULL,
    data_execucao DATE NOT NULL,
    duracao TIME NOT NULL,
    
    PRIMARY KEY (idFuncionario, idServico, data_execucao),
    
    CONSTRAINT fk_exec_funcionario
        FOREIGN KEY (idFuncionario)
        REFERENCES Funcionario(idFuncionario),
        
    CONSTRAINT fk_exec_servico
        FOREIGN KEY (idServico)
        REFERENCES Servico(idServico)
);

-- =========================================================================
--  TABELA ASSOCIATIVA: CONTRATA (Relacionamento M:N - Cliente e Serviço)
-- =========================================================================

CREATE TABLE IF NOT EXISTS Contrata (
    idCliente INT UNSIGNED NOT NULL,
    idServico INT UNSIGNED NOT NULL,
    data_contratacao DATE NOT NULL,
    desconto DECIMAL(10, 2) NOT NULL DEFAULT 0.00 CHECK (desconto >= 0),

    PRIMARY KEY (idCliente, idServico, data_contratacao),
    
    CONSTRAINT fk_contrata_cliente
        FOREIGN KEY (idCliente)
        REFERENCES Cliente(idCliente),
        
    CONSTRAINT fk_contrata_servico
        FOREIGN KEY (idServico)
        REFERENCES Servico(idServico)
);

-- =========================================================================
--  TABELA ASSOCIATIVA: COMPRA (Relacionamento M:N - Cliente e Produto)
-- =========================================================================

CREATE TABLE IF NOT EXISTS Compra (
    idCliente INT UNSIGNED NOT NULL,
    idProduto INT UNSIGNED NOT NULL,
    data_compra DATE NOT NULL,
    quantidade INT UNSIGNED NOT NULL DEFAULT 1 CHECK (quantidade > 0),

    PRIMARY KEY (idCliente, idProduto, data_compra),
    
    CONSTRAINT fk_compra_cliente
        FOREIGN KEY (idCliente)
        REFERENCES Cliente(idCliente),
        
    CONSTRAINT fk_compra_produto
        FOREIGN KEY (idProduto)
        REFERENCES Produto(idProduto)
);

-- =========================================================================
-- ETAPA 1: AJUSTES EM TABELAS (ALTER TABLE)
-- =========================================================================

-- Adição de descontos também para produtos, já que antes só havia para serviços.

ALTER TABLE Compra
    ADD desconto DECIMAL(10, 2) NOT NULL DEFAULT 0.00 CHECK (desconto >= 0);

-- Coluna de status para facilitar visualmente a consulta.
-- Ao consultar os dados, não é necessário calcular se o contrato está dentro da validade.

ALTER TABLE Contrata
    ADD COLUMN status_contrato VARCHAR(20) NOT NULL DEFAULT 'Vigente'
    CHECK (status_contrato IN ('Vigente', 'Concluído', 'Cancelado'));

/* Nova Regra de Negócio (Tabela Jazigo): 
o Cemitério identificou a necessidade de registrar a data da última vistoria/manutenção dos Jazigos 
ampliamos o campo 'tipo' de VARCHAR(50) para VARCHAR(100) para 
comportar nomenclaturas completas de planos (ex: 'Jazigo Perpétuo Familiar Luxo - Ala Norte'). */

ALTER TABLE Jazigo
    ADD COLUMN data_ultima_manutencao DATE NOT NULL DEFAULT (CURRENT_DATE),
    MODIFY COLUMN tipo VARCHAR(100) NOT NULL;

/* O CEO do Cemitério Carvalho Sagrado optou por otimizar 
o banco de dados reduzindo o peso da variável "nome", 
que é desnecessariamente grande para algumas tabelas. */

ALTER TABLE UnidadeRegional 
    MODIFY COLUMN nome VARCHAR(50) NOT NULL;

-- 2. Tabela Cliente (Maior nome atual no DML: 21 caracteres)
ALTER TABLE Cliente 
    MODIFY COLUMN nome VARCHAR(85) NOT NULL;

-- 3. Tabela Funcionario (Maior nome atual no DML: 23 caracteres)
ALTER TABLE Funcionario 
    MODIFY COLUMN nome VARCHAR(85) NOT NULL;

-- 4. Tabela Servico (Maior nome atual no DML: 49 caracteres)
ALTER TABLE Servico 
    MODIFY COLUMN nome VARCHAR(60) NOT NULL;

-- 5. Tabela Categoria (Maior nome atual no DML: 24 caracteres)
ALTER TABLE Categoria 
    MODIFY COLUMN nome VARCHAR(30) NOT NULL;

-- 6. Tabela Produto (Maior nome atual no DML: 42 caracteres)
ALTER TABLE Produto 
    MODIFY COLUMN nome VARCHAR(60) NOT NULL;

-- 7. Tabela Falecido (Maior nome atual no DML: 22 caracteres)
ALTER TABLE Falecido 
    MODIFY COLUMN nome VARCHAR(85) NOT NULL;

/* Para facilitar a alteração de status entre às classes Jazigo, Funcionário e Contrato, a tabela 
StatusOperacional foi criada. Abaixo estão as alterações necessárias para atuzalização do banco de
 dados */

ALTER TABLE Funcionario
    DROP COLUMN status_funcionario,
    ADD COLUMN idStatus INT UNSIGNED NOT NULL DEFAULT 1, -- Ativo
    ADD CONSTRAINT fk_funcionario_status
        FOREIGN KEY (idStatus)
        REFERENCES StatusOperacional(idStatus);

ALTER TABLE Jazigo
    DROP COLUMN status_jazigo,
    ADD COLUMN idStatus INT UNSIGNED NOT NULL DEFAULT 5, -- Indisponível
    ADD CONSTRAINT fk_jazigo_status
        FOREIGN KEY (idStatus)
        REFERENCES StatusOperacional(idStatus);

ALTER TABLE Contrata
    DROP CHECK contrata_chk_2,
    DROP COLUMN status_contrato,
    ADD COLUMN idStatus INT UNSIGNED NOT NULL DEFAULT 6, -- Vigente
    ADD CONSTRAINT fk_contrata_status
        FOREIGN KEY (idStatus)
        REFERENCES StatusOperacional(idStatus);

/* =========================================================================
    NORMALIZAÇÃO 1FN: DECOMPOSIÇÃO DO ATRIBUTO COMPOSTO ENDEREÇO EM CLIENTE E UNIDADE REGIONAL
========================================================================= */

-- 1. Desmembra o atributo composto endereço
ALTER TABLE Cliente
    ADD COLUMN logradouro VARCHAR(150) NOT NULL DEFAULT '' AFTER email,
    ADD COLUMN numero VARCHAR(20) NOT NULL DEFAULT 'S/N' AFTER logradouro,
    ADD COLUMN bairro VARCHAR(100) NOT NULL DEFAULT '' AFTER numero,
    ADD COLUMN cidade VARCHAR(100) NOT NULL DEFAULT '' AFTER bairro,
    ADD COLUMN uf CHAR(2) NOT NULL DEFAULT '' AFTER cidade,
    ADD COLUMN cep VARCHAR(8) NOT NULL DEFAULT '' AFTER uf;

-- 2. (Após migrar os dados existentes via UPDATE) Remove a coluna composta antiga. Isso também vale para Unidade Regional.

ALTER TABLE UnidadeRegional
    ADD COLUMN logradouro VARCHAR(150) NOT NULL DEFAULT '' AFTER nome,
    ADD COLUMN numero VARCHAR(20) NOT NULL DEFAULT 'S/N' AFTER logradouro,
    ADD COLUMN bairro VARCHAR(100) NOT NULL DEFAULT '' AFTER numero,
    ADD COLUMN cidade VARCHAR(100) NOT NULL DEFAULT '' AFTER bairro,
    ADD COLUMN uf CHAR(2) NOT NULL DEFAULT '' AFTER cidade,
    ADD COLUMN cep VARCHAR(8) NOT NULL DEFAULT '' AFTER uf;

/* ALTER TABLE Cliente DROP COLUMN endereco;
ALTER TABLE UnidadeRegional DROP COLUMN endereco; */

-- 1. Criação da tabela Ocupacao (elimina repetição textual em Funcionario)
CREATE TABLE IF NOT EXISTS Ocupacao (
    idOcupacao INT UNSIGNED NOT NULL PRIMARY KEY,
    nome VARCHAR(60) NOT NULL UNIQUE,
    descricao VARCHAR(150) NOT NULL,
    data_criacao DATE NOT NULL DEFAULT (CURRENT_DATE)
);

-- 2. Criação da tabela TipoJazigo (elimina repetição textual em Jazigo)
CREATE TABLE IF NOT EXISTS TipoJazigo (
    idTipoJazigo INT UNSIGNED NOT NULL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL UNIQUE,
    descricao VARCHAR(150) NOT NULL,
    data_criacao DATE NOT NULL DEFAULT (CURRENT_DATE)
);

-- 3. Adiciona as colunas de FK nas tabelas Funcionario e Jazigo (mantendo DEFAULT temporário para migração)
ALTER TABLE Funcionario
    ADD COLUMN idOcupacao INT UNSIGNED NOT NULL DEFAULT 1 AFTER telefone,
    ADD CONSTRAINT fk_funcionario_ocupacao
        FOREIGN KEY (idOcupacao)
        REFERENCES Ocupacao(idOcupacao);

ALTER TABLE Jazigo
    ADD COLUMN idTipoJazigo INT UNSIGNED NOT NULL DEFAULT 1 AFTER numero,
    ADD CONSTRAINT fk_jazigo_tipo
        FOREIGN KEY (idTipoJazigo)
        REFERENCES TipoJazigo(idTipoJazigo);

-- ALTER TABLE Funcionario DROP COLUMN ocupacao;
-- ALTER TABLE Jazigo DROP COLUMN tipo;