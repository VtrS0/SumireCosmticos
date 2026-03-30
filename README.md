# 💄 Banco de Dados - Sumire Cosméticos

Este projeto contém a estrutura e as consultas SQL para o gerenciamento do sistema da **Sumire Cosméticos**. O banco de dados abrange desde o cadastro de clientes e funcionários até o controle de estoque e registro de vendas.

## 📌 Estrutura do Projeto

O banco de dados é composto pelas seguintes entidades:
* **Clientes e Funcionários**: Dados cadastrais completos.
* **Produtos e Categorias**: Organização por tipo de cosmético e marca.
* **Estoque**: Controle de quantidades e recebimento de mercadorias.
* **Vendas e Itens Vendidos**: Registro detalhado de transações.
* **Pagamentos**: Controle das formas de pagamento (Pix, Cartão, Dinheiro).

## 🛠️ Tecnologias Utilizadas
* **MySQL**: Linguagem para manipulação e criação do banco.
* **brModelo**: Utilizado para a modelagem conceitual e lógica.

## 📊 Modelagem Lógica
Abaixo, a representação de como as tabelas se conectam (Relacionamentos):



* **Venda** se conecta a **Cliente** (quem comprou) e **Funcionário** (quem vendeu).
* **Venda** se conecta a **Item_Vendido**, que por sua vez detalha quais **Produtos** foram saindo.
* **Produto** está vinculado a uma **Categoria** (ex: Maquiagem, Perfumes).

## 🚀 Como Executar
1. Copie o código SQL do arquivo principal.
2. Cole no seu terminal MySQL ou Workbench.
3. Execute os comandos de `CREATE` seguidos pelos `INSERT` para popular o banco.

## 🔍 Exemplos de Consultas
O projeto inclui resoluções de desafios como:
* Listagem de produtos em ordem alfabética.
* Cálculo de média de preços e produtos mais caros.
* Filtros por cidades (São Paulo, Rio de Janeiro, Goiânia).
* Contagem de vendas por funcionário e por cliente.

---
Projetado para a Prova Parcial de Banco de Dados. 🚀
