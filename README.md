 <p align="center">
  <strong>
    🇺🇸 <a href="#-english-version">English</a> |
    🇧🇷 <a href="#-versao-em-portugues">Português</a>
  </strong>
</p>

<a id="-english-version"></a>

# E-commerce Video Management System
### Relational Database Design

## About the Project

Official repository of the project developed for the **Melhores Compras Challenge**, as part of **FIAP's academic program**.

The project consists of two main components:

- **Relational Database & Video Management (SGV):** design and implementation of a relational database for managing products, videos, classifications, views, and customer service operations.
- **Customer Satisfaction Classification:** Python desktop application built with PySide6 to classify customer service evaluation scores.

## Project Objectives

- Design a relational database consisting of 17 tables.
- Structure product and video information through entities and relationships.
- Record video views with date, time, and product information.
- Manage customer service tickets, categories, statuses, and interactions.
- Apply database constraints to ensure data integrity and consistency.
- Develop a graphical application for customer satisfaction classification.

## Repository Structure

```text
ecommerce-video-management-system/
├── Melhores_Compras_MER_Logico.pdf
├── Melhores_Compras_MER_Físico.pdf
├── Evidencia_Teste_Melhores_Compras.pdf
├── Script_DDL_Melhores_Compras.sql
├── Codigo_Nivel_Atendimento_SAC_Melhores_Compras.py
├── Evidencia_Teste_Nivel_Atendimento_SAC_Melhores_Compras.pdf
└── README.md
```

## 1. Relational Database & Video Management (SGV)

**Main files:**

- `Melhores_Compras_MER_Logico.pdf`
- `Melhores_Compras_MER_Físico.pdf`
- `Script_DDL_Melhores_Compras.sql`

The database was designed around the core business entities of the **Melhores Compras** platform, including:

| Entity | Description |
| :--- | :--- |
| `MC_CLIENTE` | Customer registration |
| `MC_CLI_FISICA` | Individual customer information |
| `MC_CLI_JURIDICA` | Corporate customer information |
| `MC_PRODUTO` | Product management |
| `MC_CATEGORIA_PROD` | Product categories |
| `MC_VIDEO` | Video registration |
| `MC_CLASSIFICACAO_VIDEO` | Video classification |
| `MC_VISUALIZACAO_VIDEO` | Video view tracking |
| `MC_SGV_SAC` | Customer service management |
| `MC_FUNCIONARIO` | Employee registration |

Additional tables support address management, neighborhoods, cities, states, and organizational departments.

**Implemented concepts:**

| Concept | Application |
| :--- | :--- |
| PostgreSQL | Relational database implementation |
| SQL DDL | Table creation and database structure |
| Primary Keys (PK) | Entity identification |
| Foreign Keys (FK) | Referential integrity |
| UNIQUE | Unique value constraints |
| CHECK | Data validation rules |
| NOT NULL | Mandatory fields |
| MER | Logical and physical data modeling |

## 2. Customer Satisfaction Classification

**Main file:** `Codigo_Nivel_Atendimento_SAC_Melhores_Compras.py`

A desktop application developed with **Python and PySide6**, featuring a graphical interface (`AtendimentoApp`) that validates integer scores from 0 to 100 and classifies customer service quality.

| Score | Classification |
| :---: | :--- |
| 90–100 | Quality |
| 70–89 | Neutral |
| 0–69 | Unsatisfactory |

The application also handles invalid inputs and scores outside the accepted range.

## How to Run

**1. Clone the repository:**

```bash
git clone https://github.com/Biihz/ecommerce-video-management-system.git
cd ecommerce-video-management-system
```

**2. Create a database in PostgreSQL and execute the DDL script:**

```bash
psql -U postgres -d your_database -f Script_DDL_Melhores_Compras.sql
```

Alternatively, execute the SQL file directly through your preferred database client.

**3. Install the Python dependency:**

```bash
pip install PySide6
```

**4. Run the application:**

```bash
python Codigo_Nivel_Atendimento_SAC_Melhores_Compras.py
```

## Technologies Used

| Category | Technology |
| :--- | :--- |
| Programming Language | Python 3.x |
| GUI Framework | PySide6 |
| Database | PostgreSQL |
| Database Language | SQL (DDL) |
| Data Modeling | Relational Modeling (MER) |
| Database Constraints | PK, FK, UNIQUE, CHECK, NOT NULL |
| Documentation | PDF |

## Documentation

The repository includes:

- Logical and Physical Entity-Relationship Models (MER).
- PostgreSQL DDL execution evidence.
- Customer satisfaction application execution evidence.

---

<a id="-versao-em-portugues"></a>

# Sistema de Gerenciamento de Vídeos para E-commerce
### Modelagem de Banco de Dados Relacional

## Sobre o Projeto

Repositório oficial do projeto desenvolvido para o **Challenge Melhores Compras**, como parte do programa acadêmico da **FIAP**.

O projeto é composto por dois módulos principais:

- **Banco de Dados Relacional e SGV:** modelagem e implementação de um banco de dados relacional para gerenciamento de produtos, vídeos, classificações, visualizações e operações de atendimento ao cliente.
- **Classificação de Satisfação do Cliente:** aplicação desktop desenvolvida em Python com PySide6 para classificar notas de avaliação do atendimento.

## Objetivos do Projeto

- Projetar um banco de dados relacional composto por 17 tabelas.
- Estruturar informações de produtos e vídeos por meio de entidades e relacionamentos.
- Registrar visualizações de vídeos com data, horário e informações dos produtos.
- Gerenciar chamados, categorias, status e interações do SAC.
- Aplicar restrições para garantir a integridade e consistência dos dados.
- Desenvolver uma aplicação gráfica para classificação da satisfação do cliente.

## Estrutura do Repositório

```text
ecommerce-video-management-system/
├── Melhores_Compras_MER_Logico.pdf
├── Melhores_Compras_MER_Físico.pdf
├── Evidencia_Teste_Melhores_Compras.pdf
├── Script_DDL_Melhores_Compras.sql
├── Codigo_Nivel_Atendimento_SAC_Melhores_Compras.py
├── Evidencia_Teste_Nivel_Atendimento_SAC_Melhores_Compras.pdf
└── README.md
```

## 1. Banco de Dados Relacional e SGV

**Arquivos principais:**

- `Melhores_Compras_MER_Logico.pdf`
- `Melhores_Compras_MER_Físico.pdf`
- `Script_DDL_Melhores_Compras.sql`

O banco de dados foi modelado a partir das principais entidades da plataforma **Melhores Compras**, contemplando:

| Entidade | Descrição |
| :--- | :--- |
| `MC_CLIENTE` | Cadastro de clientes |
| `MC_CLI_FISICA` | Informações de pessoas físicas |
| `MC_CLI_JURIDICA` | Informações de pessoas jurídicas |
| `MC_PRODUTO` | Gerenciamento de produtos |
| `MC_CATEGORIA_PROD` | Categorias de produtos |
| `MC_VIDEO` | Cadastro de vídeos |
| `MC_CLASSIFICACAO_VIDEO` | Classificação de vídeos |
| `MC_VISUALIZACAO_VIDEO` | Registro de visualizações |
| `MC_SGV_SAC` | Gerenciamento de atendimentos |
| `MC_FUNCIONARIO` | Cadastro de funcionários |

O modelo também contempla tabelas complementares para gerenciamento de endereços, bairros, cidades, estados e departamentos.

**Conceitos implementados:**

| Conceito | Aplicação |
| :--- | :--- |
| PostgreSQL | Implementação do banco de dados relacional |
| SQL DDL | Criação de tabelas e estrutura do banco |
| Chaves Primárias (PK) | Identificação das entidades |
| Chaves Estrangeiras (FK) | Integridade referencial |
| UNIQUE | Restrição de valores únicos |
| CHECK | Regras de validação de dados |
| NOT NULL | Definição de campos obrigatórios |
| MER | Modelagem lógica e física dos dados |

## 2. Classificação de Satisfação do Cliente

**Arquivo principal:** `Codigo_Nivel_Atendimento_SAC_Melhores_Compras.py`

Aplicação desktop desenvolvida com **Python e PySide6**, contendo uma interface gráfica (`AtendimentoApp`) que valida notas inteiras de 0 a 100 e classifica a qualidade do atendimento.

| Pontuação | Classificação |
| :---: | :--- |
| 90–100 | Qualidade |
| 70–89 | Neutro |
| 0–69 | Insatisfatório |

A aplicação também trata entradas inválidas e valores fora do intervalo permitido.

## Como Executar

**1. Clone o repositório:**

```bash
git clone https://github.com/Biihz/ecommerce-video-management-system.git
cd ecommerce-video-management-system
```

**2. Crie um banco de dados no PostgreSQL e execute o script DDL:**

```bash
psql -U postgres -d seu_banco -f Script_DDL_Melhores_Compras.sql
```

Também é possível executar o arquivo SQL diretamente pela ferramenta de gerenciamento de banco de dados de sua preferência.

**3. Instale a dependência Python:**

```bash
pip install PySide6
```

**4. Execute a aplicação:**

```bash
python Codigo_Nivel_Atendimento_SAC_Melhores_Compras.py
```

## Tecnologias Utilizadas

| Categoria | Tecnologia |
| :--- | :--- |
| Linguagem de Programação | Python 3.x |
| Framework de Interface | PySide6 |
| Banco de Dados | PostgreSQL |
| Linguagem de Banco de Dados | SQL (DDL) |
| Modelagem de Dados | Modelagem Relacional (MER) |
| Restrições do Banco | PK, FK, UNIQUE, CHECK, NOT NULL |
| Documentação | PDF |

## Documentação

O repositório contém:

- Modelos Entidade-Relacionamento lógico e físico (MER).
- Evidência de execução do DDL no PostgreSQL.
- Evidência de execução da aplicação de classificação de satisfação.

---

<p align="center">
  <img src="https://img.shields.io/badge/FIAP-Academic%20Project-ED145B?style=for-the-badge" alt="FIAP Academic Project"/>
  <img src="https://img.shields.io/badge/PostgreSQL-Database-4169E1?style=for-the-badge&logo=postgresql&logoColor=white" alt="PostgreSQL"/>
  <img src="https://img.shields.io/badge/SQL-Database%20Design-4479A1?style=for-the-badge&logo=databricks&logoColor=white" alt="SQL"/>
  <img src="https://img.shields.io/badge/Python-3.x-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python"/>
</p>
