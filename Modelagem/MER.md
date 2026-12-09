## 1. Entidades

- **Cliente**
- **Produto**
- **Categoria**
- **Serviço**
- **Falecido**
- **Jazigo**
- **Funcionário**
- **Unidade_Regional**
- **StatusOperacional**

#### Descrição das entidades
O **CLIENTE** pode comprar **PRODUTOS** do cemitério (organizados por **CATEGORIA**, como urnas, arranjos e memoriais) ou contratar **SERVIÇOS** funerários para a preparação e cerimônia do **FALECIDO**, o qual está alocado em um **JAZIGO**. Cada **JAZIGO** está vinculado a uma **UNIDADE REGIONAL**, permitindo a gestão descentralizada do espaço físico. Os **FUNCIONÁRIOS** pertencem a uma **UNIDADE REGIONAL** e possuem ocupação e vínculo com **STATUS OPERACIONAL** (que também padroniza os estados de jazigos e contratos de serviços) para serem alocados conforme a necessidade na execução dos **SERVIÇOS** contratados pelos **CLIENTES**.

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

- **[Unidade_Regional] (1,1) — (0,N) [Jazigo]** *(via relacionamento Possui)*  
  **Descrição:** Uma unidade regional pode conter (0) ou vários (N) jazigos, enquanto cada jazigo pertence obrigatoriamente a (1) única unidade regional.

- **[Unidade_Regional] (1,1) — (0,N) [Funcionário]** *(via relacionamento Alocado)*  
  **Descrição:** Uma unidade regional possui (0) ou vários (N) funcionários alocados, e cada funcionário está vinculado obrigatoriamente a (1) única unidade regional de lotação.

- **[StatusOperacional] (1,1) — (0,N) [Funcionário / Jazigo / Contrata]** *(via relacionamento Define_Status)*  
  **Descrição:** Centraliza os estados operacionais do sistema (como *Ativo*, *Inativo*, *Disponível*, *Ocupado*, *Indisponível*, *Vigente*, *Concluído* e *Cancelado*). Cada registro de funcionário, jazigo ou contrato possui obrigatoriamente (1) status operacional vigente, enquanto um mesmo status pode estar associado a (0) ou vários (N) registros.

---

## 3. Dicionário de Atributos (Modelo Lógico/Físico Atualizado)

- **Cliente:** `idCliente` (PK), `cpfCliente` (UNIQUE), `nome`, `dataNascimento`, `dataInscricao`, `email` (UNIQUE), `endereco`, `senha`, `telefone`
- **Categoria:** `idCategoria` (PK), `nome` (UNIQUE), `descricao`, `data_criacao`
- **Produto:** `idProduto` (PK), `nome`, `preco`, `idCategoria` (FK)
- **Serviço:** `idServico` (PK), `nome`, `descricao`, `preco`
- **StatusOperacional:** `idStatusOperacional` (PK), `nome` (UNIQUE), `descricao`, `data_criacao`
- **Funcionário:** `idFuncionario` (PK), `cpfFuncionario` (UNIQUE), `nome`, `telefone`, `ocupacao`, `idStatus` (FK), `idUnidadeRegional` (FK)
- **Unidade_Regional:** `idUnidadeRegional` (PK), `nome`, `endereco`, `telefone`
- **Jazigo:** `idJazigo` (PK), `numero`, `tipo`, `vagas`, `data_ultima_manutencao`, `idStatus` (FK), `idUnidadeRegional` (FK)
- **Falecido:** `idFalecido` (PK), `certObito` (UNIQUE), `nome`, `dataNascimento`, `cpf` (UNIQUE), `idCliente` (FK), `idJazigo` (FK)
- **Compra (Associativa):** `idCliente` (PK, FK), `idProduto` (PK, FK), `data_compra` (PK), `quantidade`, `desconto`
- **Contrata (Associativa):** `idCliente` (PK, FK), `idServico` (PK, FK), `data_contratacao` (PK), `desconto`, `idStatus` (FK)
- **Execução (Associativa):** `idFuncionario` (PK, FK), `idServico` (PK, FK), `data_execucao` (PK), `duracao`

---

## 4. Diagrama Entidade e Relacionamento (DER)

erDiagram
    UNIDADE_REGIONAL {
        int idUnidadeRegional PK
        string nome
        string endereco
        string telefone
    }

    STATUS_OPERACIONAL {
        int idStatusOperacional PK
        string nome
        string descricao
        date data_criacao
    }

    FUNCIONARIO {
        int idFuncionario PK
        string cpfFuncionario UK
        string nome
        string telefone
        string ocupacao
    }

    JAZIGO {
        int idJazigo PK
        int numero
        string tipo
        int vagas
        date data_ultima_manutencao
    }

    CLIENTE {
        int idCliente PK
        string cpfCliente UK
        string nome
        date dataNascimento
        date dataInscricao
        string email UK
        string endereco
        string senha
        string telefone
    }

    FALECIDO {
        int idFalecido PK
        string certObito UK
        string nome
        date dataNascimento
        string cpf UK
    }

    CATEGORIA {
        int idCategoria PK
        string nome UK
        string descricao
        date data_criacao
    }

    PRODUTO {
        int idProduto PK
        string nome
        decimal preco
    }

    SERVICO {
        int idServico PK
        string nome
        string descricao
        decimal preco
    }

    COMPRA {
        date data_compra PK
        int quantidade
        decimal desconto
    }

    CONTRATA {
        date data_contratacao PK
        decimal desconto
    }

    EXECUCAO {
        date data_execucao PK
        time duracao
    }

    UNIDADE_REGIONAL ||--o{ FUNCIONARIO : "aloca"
    UNIDADE_REGIONAL ||--o{ JAZIGO : "possui"
    STATUS_OPERACIONAL ||--o{ FUNCIONARIO : "define_status"
    STATUS_OPERACIONAL ||--o{ JAZIGO : "define_status"
    STATUS_OPERACIONAL ||--o{ CONTRATA : "define_status"
    CLIENTE ||--o{ FALECIDO : "responsavel_por"
    JAZIGO ||--o{ FALECIDO : "acomoda"
    CATEGORIA ||--o{ PRODUTO : "classifica"

    CLIENTE ||--o{ COMPRA : "realiza"
    PRODUTO ||--o{ COMPRA : "adquirido_em"

    CLIENTE ||--o{ CONTRATA : "solicita"
    SERVICO ||--o{ CONTRATA : "contratado_em"

    FUNCIONARIO ||--o{ EXECUCAO : "executa"
    SERVICO ||--o{ EXECUCAO : "realizado_em"
