## 1. Entidades

- **Cliente**
- **Produto**
- **Categoria**
- **Serviço**
- **Falecido**
- **Jazigo**
- **TipoJazigo**
- **Funcionário**
- **Ocupação**
- **Unidade_Regional**
- **StatusOperacional**

#### Descrição das entidades
O **CLIENTE** (com dados cadastrais e endereço atômico na **1FN**) pode comprar **PRODUTOS** do cemitério (organizados por **CATEGORIA**, como urnas, arranjos e memoriais) ou contratar **SERVIÇOS** funerários para a preparação e cerimônia do **FALECIDO**, o qual está alocado em um **JAZIGO**. Cada **JAZIGO** possui uma classificação padronizada em **TIPO DE JAZIGO** e está vinculado a uma **UNIDADE REGIONAL**, permitindo a gestão descentralizada do espaço físico. Os **FUNCIONÁRIOS** pertencem a uma **UNIDADE REGIONAL**, possuem uma **OCUPAÇÃO** definida e vínculo com **STATUS OPERACIONAL** (que também padroniza os estados de jazigos e contratos de serviços) para serem alocados conforme a necessidade na execução dos **SERVIÇOS** contratados pelos **CLIENTES**.

---

## 2. Relacionamentos e Cardinalidades

- **[Cliente] (0,N) — (0,N) [Produto]** *(via associativa Compra)*  
  **Descrição:** Cada cliente pode realizar a compra de (0) ou vários (N) produtos em diferentes datas, e um mesmo produto pode ser adquirido por (0) ou vários (N) clientes. Cada registro de compra armazena a data, a quantidade adquirida e eventuais descontos promocionais.

- **[Categoria] (1,1) — (0,N) [Produto]** *(via relacionamento Classifica)*  
  **Descrição:** Cada produto pertence obrigatoriamente a (1) única categoria, enquanto uma categoria pode classificar (0) ou vários (N) produtos do catálogo.

- **[Cliente] (0,N) — (0,N) [Serviço]** *(via associativa Contrata)*  
  **Descrição:** Cada cliente pode contratar (0) ou vários (N) serviços, e um serviço do catálogo pode ser contratado por (0) ou vários (N) clientes. Cada contrato registra a data de contratação, o desconto aplicado e o seu status operacional.

- **[Cliente] (1,1) — (0,N) [Falecido]** *(via relacionamento Responsável)*  
  **Descrição:** Um cliente titular pode ser o responsável pelo sepultamento de (0) ou vários (N) falecidos, enquanto cada falecido está vinculado obrigatoriamente a (1) único cliente titular responsável.

- **[Serviço] (0,N) — (0,N) [Funcionário]** *(via associativa Execução)*  
  **Descrição:** Cada serviço do catálogo pode ter (0) ou várias (N) execuções registradas por diferentes funcionários ao longo do tempo, e cada funcionário pode participar de (0) ou várias (N) execuções de serviços, registrando a data e a duração do atendimento.

- **[Falecido] (0,N) — (1,1) [Jazigo]** *(via relacionamento Sepultado)*  
  **Descrição:** Cada falecido cadastrado está alocado obrigatoriamente em (1) único jazigo, enquanto um mesmo jazigo pode acomodar (0) até vários (N) falecidos, respeitando o limite máximo de sua capacidade (`vagas`).

- **[TipoJazigo] (1,1) — (0,N) [Jazigo]** *(via relacionamento Categoriza_Jazigo)*  
  **Descrição:** Cada jazigo pertence obrigatoriamente a (1) único tipo de estrutura ou plano (como *Perpétuo Familiar*, *Gaveta Individual* ou *Jardim Familiar*), enquanto um tipo pode classificar (0) ou vários (N) jazigos.

- **[Unidade_Regional] (1,1) — (0,N) [Jazigo]** *(via relacionamento Possui)*  
  **Descrição:** Uma unidade regional pode conter (0) ou vários (N) jazigos, enquanto cada jazigo pertence obrigatoriamente a (1) única unidade regional.

- **[Ocupação] (1,1) — (0,N) [Funcionário]** *(via relacionamento Exerce)*  
  **Descrição:** Cada funcionário exerce obrigatoriamente (1) função/cargo padronizado (como *Sepultador*, *Tanatopractor* ou *Atendente Comercial*), enquanto uma ocupação pode estar associada a (0) ou vários (N) funcionários.

- **[Unidade_Regional] (1,1) — (0,N) [Funcionário]** *(via relacionamento Alocado)*  
  **Descrição:** Uma unidade regional possui (0) ou vários (N) funcionários alocados, e cada funcionário está vinculado obrigatoriamente a (1) única unidade regional de lotação.

- **[StatusOperacional] (1,1) — (0,N) [Funcionário / Jazigo / Contrata]** *(via relacionamento Define_Status)*  
  **Descrição:** Centraliza os estados operacionais do sistema (como *Ativo*, *Inativo*, *Disponível*, *Ocupado*, *Indisponível*, *Vigente*, *Concluído* e *Cancelado*). Cada registro de funcionário, jazigo ou contrato possui obrigatoriamente (1) status operacional vigente, enquanto um mesmo status pode estar associado a (0) ou vários (N) registros.

---

## 3. Dicionário de Atributos (Modelo Lógico/Físico Atualizado — 3FN)

- **Cliente:** `idCliente` (PK), `cpfCliente` (UNIQUE), `nome`, `dataNascimento`, `dataInscricao`, `email` (UNIQUE), `logradouro`, `numero`, `bairro`, `cidade`, `uf`, `cep`, `senha`, `telefone`
- **Categoria:** `idCategoria` (PK), `nome` (UNIQUE), `descricao`, `data_criacao`
- **Produto:** `idProduto` (PK), `nome`, `preco`, `idCategoria` (FK)
- **Serviço:** `idServico` (PK), `nome`, `descricao`, `preco`
- **StatusOperacional:** `idStatus` (PK), `nome` (UNIQUE), `descricao`, `data_criacao`
- **Ocupação:** `idOcupacao` (PK), `nome` (UNIQUE), `descricao`, `data_criacao`
- **Funcionário:** `idFuncionario` (PK), `cpfFuncionario` (UNIQUE), `nome`, `telefone`, `idOcupacao` (FK), `idStatus` (FK), `idUnidadeRegional` (FK)
- **Unidade_Regional:** `idUnidadeRegional` (PK), `nome`, `logradouro`, `numero`, `bairro`, `cidade`, `uf`, `cep`, `telefone`
- **TipoJazigo:** `idTipoJazigo` (PK), `nome` (UNIQUE), `descricao`, `data_criacao`
- **Jazigo:** `idJazigo` (PK), `numero`, `vagas`, `data_ultima_manutencao`, `idTipoJazigo` (FK), `idStatus` (FK), `idUnidadeRegional` (FK)
- **Falecido:** `idFalecido` (PK), `certObito` (UNIQUE), `nome`, `dataNascimento`, `cpf` (UNIQUE), `idCliente` (FK), `idJazigo` (FK)
- **Compra (Associativa):** `idCliente` (PK, FK), `idProduto` (PK, FK), `data_compra` (PK), `quantidade`, `desconto`
- **Contrata (Associativa):** `idCliente` (PK, FK), `idServico` (PK, FK), `data_contratacao` (PK), `desconto`, `idStatus` (FK)
- **Execução (Associativa):** `idFuncionario` (PK, FK), `idServico` (PK, FK), `data_execucao` (PK), `duracao`

---

## 4. Diagrama Entidade e Relacionamento (DER)

<!-- Substitua a imagem abaixo após exportar a nova versão do DER no MySQL Workbench (Database > Reverse Engineer) contendo as tabelas Ocupacao, TipoJazigo e os campos atômicos de endereço -->
<img width="7885" height="5563" alt="image" src="https://github.com/user-attachments/assets/f6a65dc8-c670-4d8e-883f-8a5a803d8947" />
