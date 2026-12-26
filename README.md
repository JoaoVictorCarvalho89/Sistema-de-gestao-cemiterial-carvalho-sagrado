# Sistema de Gestão - Cemitério Carvalho Sagrado 🪦

Repositório criado para a atividade prática proposta pelo professor **Fábio Penha**, com o objetivo de modelar e implementar um banco de dados relacional normalizado (até a **3FN**) para um sistema de gestão cemiterial.

---

## 📌 1. Introdução e Contexto

O **Cemitério Carvalho Sagrado** é uma instituição fictícia criada para simular os desafios operacionais e administrativos de um cemitério moderno com múltiplas unidades regionais. O banco de dados (`CemiterioCarvalhoSagradoDB`) centraliza o cadastro de clientes titulares, registros de óbitos, alocação de jazigos, equipe operacional, catálogo de produtos e contratação de serviços funerários e memoriais digitais.

---

## 🎯 2. Objetivos do Banco de Dados

O banco de dados foi projetado para armazenar, gerenciar e assegurar a integridade referencial das informações do cemitério, permitindo:
- Armazenar os dados cadastrais (em formato atômico — **1FN**) de clientes titulares, unidades regionais e registros de falecidos.
- Controlar a capacidade e a disponibilidade física de jazigos por unidade regional, bem como o histórico de manutenção.
- Gerenciar o catálogo de produtos por categoria e o portfólio de serviços cemiteriais e digitais.
- Controlar a execução operacional dos serviços por funcionários e aplicar descontos comerciais em vendas e contratações.
- Padronizar domínios e estados operacionais por meio de entidades auxiliares normalizadas (**3FN**).

---

## ⚙️ 3. Regras de Negócio

1. **Gestão de Clientes e Endereços (1FN):** Cada cliente titular possui cadastro único (identificado por `idCliente`, com CPF e e-mail únicos, um telefone de contato e endereço desmembrado em campos atômicos), podendo ser responsável por um ou mais registros de falecidos, compras e contratos.
2. **Unidades Regionais e Jazigos:** O cemitério opera de forma descentralizada por unidades regionais. Cada jazigo pertence a uma unidade, possui capacidade definida (`vagas`), controle de data da última manutenção e classificação padronizada (`TipoJazigo`).
3. **Produtos Funerários e Serviços:** Os produtos são organizados por `Categoria` (Urnas, Ornamentação, Memoriais, etc.) e os serviços possuem valores tabelados. Ambos suportam aplicação de descontos comerciais por transação.
4. **Execução Operacional:** Os serviços contratados pelos clientes são executados por funcionários vinculados às unidades regionais e classificados por `Ocupacao`, registrando data e duração do atendimento.
5. **Controle de Estados (`StatusOperacional`):** Os estados de funcionários (*Ativo*, *Inativo*), jazigos (*Disponível*, *Ocupado*, *Indisponível*) e contratos (*Vigente*, *Concluído*, *Cancelado*) são gerenciados de forma centralizada.

---

## 🗂️ 4. Estrutura do Repositório

- **`Carvalho_Sagrado_Script_DDL.sql`**: Criação do banco de dados, definição das **13 tabelas**, chaves primárias e estrangeiras, restrições (`CHECK`, `UNIQUE`, `NOT NULL`) e evoluções estruturais de normalização (1FN e 3FN).
- **`Carvalho_Sagrado_Script_DML.sql`**: Povoamento orientado a cenários cronológicos (`INSERT`), rotinas de saneamento e atualização cadastral (`UPDATE`) e expurgo seguro de registros (`DELETE`).
- **`Carvalho_Sagrado_Script_DQL.sql`**: Consultas exploratórias por entidade, cruzamentos relacionais (`INNER JOIN` e `LEFT JOIN`), auditoria para saneamento e relatórios gerenciais com agregação (`GROUP BY`, `SUM`, `AVG`, `COUNT` e `ORDER BY`).
- **`Modelagem/` (ou `MER.md`)**: Documentação do Modelo Entidade-Relacionamento (MER/DER), cardinalidades e dicionário de dados atualizado.
