create database sumirecosmeticos;
use sumirecosmeticos;

create table cliente(
    id_cliente int primary key auto_increment,
    cpf varchar(14) unique not null,
    nome varchar(100) not null,
    cep varchar(9) not null,
    endereco varchar(100) not null,
    cidade varchar(50),
    telefone varchar(15) unique,
    email varchar(255) unique not null
);

create table categoria(
    id_categoria int primary key auto_increment,
    nome_categoria varchar(100) not null,
    tipo varchar(100) not null
);

create table produto(
    id_produto int primary key auto_increment,
    id_categoria int not null,
    preco decimal(10,2) not null,
    nome varchar(100) not null,
    validade date not null, 
    foreign key (id_categoria) references categoria(id_categoria)
);

create table fornecedor(
    id_fornecedor int primary key auto_increment,
    nome_fornecedor varchar(100) not null,
    contato varchar(50)
);

create table estoque(
    id_estoque int primary key auto_increment,
    id_produto int not null,
    quantidade int not null,
    data_recebimento date not null,
    foreign key(id_produto) references produto(id_produto)
);

create table funcionario(
    id_funcionario int primary key auto_increment,
    cpf varchar(14) unique,
    nome varchar(100) not null,
    cep varchar(9) not null,
    endereco varchar(100) not null,
    telefone varchar(20) unique,
    email varchar(255) unique not null
);

create table venda(
    id_venda int primary key auto_increment,
    id_cliente int not null,
    id_funcionario int not null,
    data_venda date not null,
    valor_total decimal(10,2),
    foreign key(id_cliente) references cliente(id_cliente),
    foreign key(id_funcionario) references funcionario(id_funcionario)
);

create table item_vendido(
    id_item int primary key auto_increment,
    id_venda int not null,
    id_produto int not null,
    quantidade int not null,
    preco_unitario decimal(10,2) not null,
    foreign key(id_venda) references venda(id_venda),
    foreign key(id_produto) references produto(id_produto)
);

create table pagamento(
    id_pagamento int primary key auto_increment,
    id_venda int not null,
    forma_pagamento varchar(25) not null,
    foreign key(id_venda) references venda(id_venda)
);

-- 2. insercao de dados (5 registros por tabela)
insert into cliente (cpf, nome, cep, endereco, cidade, telefone, email) values
('123.456.789-01', 'pedro augusto', '06989-989', 'rua da benção, 12', 'goiânia', '1194848-1234', 'pedro@email.com'),
('234.567.890-02', 'renato augusto', '57839-989', 'rua da gloria, 15', 'são paulo', '1194848-3789', 'renato@email.com'),
('345.678.901-03', 'vitor rodrigues', '90801-989', 'rua josé, 23', 'rio de janeiro', '118765-3789', 'vitor@email.com'),
('456.789.012-04', 'rogerio augusto', '12301-989', 'rua carlos, 93', 'goiânia', '119665-3789', 'rogerio@email.com'),
('567.890.123-05', 'cristiano augusto', '95601-989', 'rua carlos, 97', 'são paulo', '119885-3789', 'cristiano@email.com');

insert into categoria (nome_categoria, tipo) values
('loreal', 'maquiagem'),
('clinique', 'skincare'),
('maybelline', 'maquiagem'),
('natura', 'perfumes'),
('vult', 'maquiagem');

insert into produto (id_categoria, preco, nome, validade) values
(1, 120.00, 'shampoo expert', '2026-12-01'),
(2, 250.00, 'hidratante clinique', '2026-11-02'),
(3, 85.00, 'rimel sky high', '2026-10-03'),
(4, 150.00, 'essencial natura', '2026-09-09'),
(5, 25.00, 'batom matte vult', '2027-01-10');

insert into fornecedor (nome_fornecedor, contato) values
('distribuidora abc', '119999-9999'),
('cosméticos atacado', '118888-8888'),
('beleza oficial', '117777-7777'),
('logística fast', '116666-6666'),
('premium supply', '115555-5555');

insert into estoque (id_produto, quantidade, data_recebimento) values
(1, 60, '2026-01-10'),
(2, 55, '2026-01-15'),
(3, 20, '2026-01-20'),
(4, 15, '2026-01-25'),
(5, 100, '2026-02-01');

insert into funcionario (cpf, nome, cep, endereco, telefone, email) values
('111.222.333-44', 'ana silva', '01001-000', 'av paulista, 1000', '1191111-1111', 'ana@sumire.com'),
('222.333.444-55', 'beatriz souza', '02002-000', 'rua augusta, 500', '1192222-2222', 'beatriz@sumire.com'),
('333.444.555-66', 'carlos lima', '03003-000', 'rua consolação, 300', '1193333-3333', 'carlos@sumire.com'),
('444.555.666-77', 'daniel oliveira', '04004-000', 'av brasil, 200', '1194444-4444', 'daniel@sumire.com'),
('555.666.777-88', 'eduarda costa', '05005-000', 'rua vergueiro, 800', '1195555-5555', 'eduarda@sumire.com');

insert into venda (id_cliente, id_funcionario, data_venda, valor_total) values
(1, 1, '2026-03-01', 120.00),
(2, 2, '2026-03-02', 250.00),
(3, 3, '2026-03-03', 85.00),
(4, 4, '2026-03-04', 150.00),
(5, 5, '2026-03-05', 25.00);

insert into item_vendido (id_venda, id_produto, quantidade, preco_unitario) values
(1, 1, 1, 120.00),
(2, 2, 1, 250.00),
(3, 3, 1, 85.00),
(4, 4, 1, 150.00),
(5, 5, 1, 25.00);

insert into pagamento (id_venda, forma_pagamento) values
(1, 'dinheiro'), (2, 'cartão'), (3, 'pix'), (4, 'débito'), (5, 'pix');


-- prova 2
select * from produto;

select * from estoque;

select * from venda;

select * from cliente;

select * from pagamento;

--  prova3 
select * from cliente;
select * from produto;
select nome, preco from produto;
select * from produto limit 5;
select nome as nome_cliente from cliente;
select nome as produto, preco as preco from produto;
select distinct nome_categoria from categoria;
select distinct cidade from cliente;
select * from fornecedor limit 3;
select nome as produto, preco as preco_produto from produto;
select nome, preco from produto order by nome asc;
select * from cliente order by id_cliente desc;
select nome, preco from produto order by preco desc;

--  prova 4 
select count(*) from cliente;
select avg(preco) from produto;
select max(preco), min(preco) from produto;
select count(distinct nome) from produto;
select upper(nome) from cliente;
select left(nome, 3) from produto;
select length(nome) from cliente;
select lower(nome) from produto;
select now();
select p.nome from produto p inner join estoque e on p.id_produto = e.id_produto where p.preco > 100.00 and e.quantidade > 50;
select * from cliente where cidade in ('são paulo', 'rio de janeiro');
select p.* from produto p inner join categoria c on p.id_categoria = c.id_categoria where c.nome_categoria = 'maquiagem' or c.nome_categoria = 'perfumes';
select id_cliente, sum(valor_total) from venda group by id_cliente;
select id_funcionario, count(*) from venda group by id_funcionario;
select * from produto order by preco desc limit 5;
