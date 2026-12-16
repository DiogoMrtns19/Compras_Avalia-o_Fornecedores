# 🛒 SCAF | Sistema de Compras e Avaliação de Fornecedores

## 📌 Apresentação do Projeto

O Sistema de Compras e Avaliação de Fornecedores (SCAF)
é um projeto académico desenvolvido no âmbito da unidade
curricular de Introdução à Engenharia de Software Industrial,
pelo grupo TP05.

O projeto tem como principal objetivo a análise, modelação
e desenvolvimento de uma solução informática destinada
à gestão de compras e à avaliação do desempenho dos
fornecedores.

O sistema procura apoiar as organizações na gestão dos
seus processos de aquisição, permitindo organizar
informações relativas a fornecedores, produtos, pedidos
de compra, receções de mercadorias e avaliações de
desempenho.

A solução foi concebida com recurso a técnicas de
Engenharia de Software, modelação de sistemas e
implementação de bases de dados relacionais.

---

## 🎯 Objetivos do Projeto

Os principais objetivos do SCAF são:

- Centralizar a informação relativa aos fornecedores.
- Facilitar a gestão de produtos e pedidos de compra.
- Permitir o registo e acompanhamento das receções.
- Avaliar o desempenho dos fornecedores.
- Analisar a qualidade dos produtos fornecidos.
- Verificar o cumprimento dos prazos de entrega.
- Apoiar a tomada de decisões na seleção de fornecedores.
- Garantir uma organização estruturada dos dados.

---

## 🛠️ Tecnologias e Ferramentas Utilizadas

O desenvolvimento do projeto envolveu as seguintes
tecnologias e ferramentas:

| Tecnologia | Finalidade |
|------------|------------|
| Microsoft SQL Server | Gestão da base de dados |
| SQL Server Management Studio | Implementação e execução de SQL |
| SQL | Criação, manipulação e consulta de dados |
| Draw.io | Desenvolvimento de diagramas |
| Figma | Desenvolvimento do mockup |
| Microsoft Word | Elaboração do relatório académico |
| GitHub | Organização e disponibilização do projeto |

---

## 🗄️ Implementação da Base de Dados

A base de dados do projeto, denominada
**ComprasFornecedores**, foi desenvolvida em
Microsoft SQL Server.

A sua estrutura é constituída por seis tabelas
principais:

1. **Fornecedor:** armazenamento dos dados dos fornecedores.
2. **Produto:** registo dos produtos disponíveis.
3. **Pedido:** gestão dos pedidos de compra.
4. **LinhaPedido:** identificação dos produtos e quantidades de cada pedido.
5. **Receção:** registo das entregas de mercadorias.
6. **Avaliação:** armazenamento das avaliações dos fornecedores.

### 📊 Dados de Teste

Para validar a implementação, foram inseridos
**160 registos fictícios**, distribuídos da seguinte forma:

| Tabela | Número de Registos |
|--------|-------------------|
| Fornecedor | 20 |
| Produto | 20 |
| Pedido | 30 |
| LinhaPedido | 50 |
| Receção | 20 |
| Avaliação | 20 |
| **Total** | **160** |

### 💻 Desenvolvimento SQL

A implementação da base de dados contempla:

- Criação das tabelas.
- Definição de chaves primárias e estrangeiras.
- Estabelecimento das relações entre tabelas.
- Inserção de dados fictícios.
- Desenvolvimento de 10 consultas SQL.
- Implementação de Stored Procedures.
- Realização de testes de funcionamento.

---

## ⭐ Avaliação de Fornecedores

Uma das principais funcionalidades do SCAF
consiste na avaliação do desempenho dos fornecedores.

O processo de avaliação considera dois critérios:

- **Qualidade:** avaliação da qualidade dos produtos fornecidos.
- **Cumprimento dos prazos:** avaliação do desempenho
  relativamente aos prazos de entrega.

A avaliação global é determinada através da
média aritmética dos critérios considerados.

**Fórmula:**

Avaliação Global = (Qualidade + Cumprimento dos Prazos) / 2

Este método permite obter uma classificação global
do desempenho de cada fornecedor.

---

## 📐 Análise e Modelação do Sistema

Durante o desenvolvimento do projeto foram
elaborados diferentes elementos de modelação,
nomeadamente:

### Diagrama de Casos de Uso

Representa as principais funcionalidades do sistema
e as interações entre os utilizadores e o SCAF.

### Diagrama de Classes

Apresenta a estrutura conceptual do sistema,
identificando as classes, os seus atributos
e as relações existentes.

### Modelo Entidade-Relação (MER)

Representa a organização lógica da base de dados,
incluindo as entidades, os atributos e as
relações estabelecidas.

**Nota:** Todos os diagramas encontram-se
integrados no relatório final do projeto.

---

## 🎨 Protótipo e Interface

Foi desenvolvido um mockup do SCAF através
da ferramenta Figma.

O protótipo tem como objetivo representar
visualmente a interface do sistema e demonstrar
a organização das principais funcionalidades.

O mockup contempla áreas relacionadas com:

- Autenticação de utilizadores.
- Página inicial do sistema.
- Gestão de fornecedores.
- Gestão de produtos.
- Gestão de pedidos.
- Registo de receções.
- Avaliação de fornecedores.

### 🔗 Acesso ao Mockup

O link de acesso ao protótipo encontra-se
disponível na pasta:

[📁 Consultar Mockup](03_Mockup)

---

## 📁 Organização do Repositório

O repositório encontra-se organizado em três
diretórios principais, de forma a facilitar
a consulta dos diferentes componentes do projeto.

### 📄 01_Relatorio

Contém o relatório académico completo do SCAF.

Inclui a contextualização do projeto, os requisitos,
a modelação do sistema, os diagramas, a implementação
da base de dados, os testes e as conclusões.

➡️ [Consultar Relatório](01_Relatorio)

### 🗄️ 02_Base_de_Dados

Contém os scripts SQL utilizados na implementação
da base de dados ComprasFornecedores.

Inclui os scripts de criação das tabelas,
inserção de dados, consultas SQL e Stored Procedures.

➡️ [Consultar Base de Dados](02_Base_de_Dados)

### 🎨 03_Mockup

Contém a documentação e o link de acesso
ao protótipo desenvolvido no Figma.

➡️ [Consultar Mockup](03_Mockup)

---

## 📄 Documentação

O relatório final apresenta detalhadamente
o processo de desenvolvimento do projeto,
desde a identificação do problema até à
implementação e validação da solução proposta.

A documentação inclui:

- Introdução e contextualização.
- Objetivos do sistema.
- Levantamento e análise dos requisitos.
- Identificação dos atores e casos de uso.
- Modelação do sistema.
- Desenvolvimento da base de dados.
- Implementação SQL.
- Testes e validação.
- Desenvolvimento do mockup.
- Conclusões.

---

## 👥 Equipa de Desenvolvimento

**Grupo*
Sistema de Compras e Avaliação de Fornecedores

**Ano Letivo:** 2026/2027

---

## 📚 Finalidade Académica

O SCAF foi desenvolvido exclusivamente para
fins académicos, no âmbito da unidade curricular
de Introdução à Engenharia de Software Industrial.

Os dados utilizados na implementação e nos
testes são fictícios e destinam-se apenas
à demonstração do funcionamento do sistema.
