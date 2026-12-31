CREATE DATABASE Nexus_Comercial;
GO

USE Nexus_comercial;
GO

--================
--TABELAS
--================

CREATE TABLE Clientes (
    ID_Cliente INT IDENTITY(1,1) PRIMARY KEY,
	Nome varchar(100) not null,
	CPF varchar(14) not null,
	Email varchar(150),
	Telefone varchar(15),
	Cidade varchar(100),
	Data_Cadastro datetime default getdate()
);
GO

CREATE TABLE Funcionarios(
    ID_Funcionarios INT IDENTITY(1,1) PRIMARY KEY,
	Nome_Funcionario varchar(100) not null,
	Cargo varchar(50) not null,
	Email varchar(150), -- data de adimissão
	Setor Varchar(50)
);
GO

CREATE TABLE Fornecedores(
    ID_Fornecedores INT IDENTITY(1,1) PRIMARY KEY,
	Razão_social varchar(50) not null,
	CNPJ varchar(18) not null,
	Telefone varchar(15),
	Email varchar(150)
);
GO


CREATE TABLE Produtos(
    ID_Produto INT IDENTITY(1,1) PRIMARY KEY,
	ID_Fornecedores INT not null,
	Nome_Produto varchar (50) not null,
	Categoria varchar(50),
	Preco decimal(10,2),
	Comissao decimal(5,2),

    CONSTRAINT FK_Fornecedores_product
        FOREIGN KEY (ID_Fornecedores) 
        REFERENCES Fornecedores(ID_Fornecedores) 
);
GO

CREATE TABLE Estoque(
    ID_Estoque INT IDENTITY(1,1) PRIMARY KEY,
	Quantidade int,
	Tipo_de_movimentacao varchar(15),
	Data_estoque datetime default getdate(),
	ID_Funcionarios INT,
	ID_Produto INT,

	 CONSTRAINT FK_Funcionario_responsavel
        FOREIGN KEY (ID_funcionarios) 
        REFERENCES Funcionarios(ID_Funcionarios),

		 CONSTRAINT FK_Produto_estoque 
        FOREIGN KEY (ID_Produto) 
        REFERENCES Produtos(ID_produto)

);
GO

CREATE TABLE Pedidos(
    ID_Pedidos INT IDENTITY(1,1) PRIMARY KEY,
	Data_Pedido datetime default getdate(),
	Status varchar(30),
	Valor decimal(10,2),
	ID_Cliente INT not null,
	ID_Funcionarios INT not null,

	 CONSTRAINT FK_Cliente_Pedido
        FOREIGN KEY (ID_Cliente) 
        REFERENCES Clientes(ID_Cliente),

		 CONSTRAINT FK_Funcionario_Pedido
        FOREIGN KEY (ID_funcionarios) 
        REFERENCES Funcionarios(ID_Funcionarios)

);
GO

CREATE TABLE ItemPedido(
    Quantidade_item int,
	preco decimal(10,2),
	comissao_gerada decimal(5,2),
	ID_Produto INT not null,
	ID_Pedidos INT not null,


	 CONSTRAINT FK_Item_produto
        FOREIGN KEY (ID_Produto) 
        REFERENCES Produtos(ID_Produto),

		 CONSTRAINT FK_Item_Pedido
        FOREIGN KEY (ID_Pedidos) 
        REFERENCES Pedidos(ID_Pedidos)

);
GO

CREATE TABLE Pagamento(
    ID_Pagamentos INT IDENTITY(1,1) PRIMARY KEY,
	Forma_pagamento VARCHAR(20) not null check (Forma_pagamento in ('Dinheiro', 'Pix', 'Crédito', 'Débito')),
	Valor decimal(10,2) not null,
	data_Pagamento datetime default getdate(),
	status varchar(30),
	ID_Pedidos INT not null,

	CONSTRAINT FK_pagamento_pedido
        FOREIGN KEY (ID_Pedidos) 
        REFERENCES Pedidos(ID_Pedidos)

);
GO

CREATE TABLE Financeiro(
    ID_Financeiro INT IDENTITY(1,1) PRIMARY KEY,
	Ano int,
	Mes int,
	Faturamento decimal(10,2),
	ID_Pagamentos INT not null,

	CONSTRAINT FK_pagemento_financeiro
        FOREIGN KEY (ID_Pagamentos) 
        REFERENCES Pagamento(ID_Pagamentos)
);
GO

CREATE TABLE Salario(
    ID_salario INT IDENTITY(1,1) PRIMARY KEY,
	Salario decimal(10,2),
	Data_Pagamento datetime default getdate(),
	Status varchar(30),
	Valor_Total decimal(10,2), 
	ID_Funcionarios INT not null,

	CONSTRAINT FK_salario_funcionario
        FOREIGN KEY (ID_Funcionarios) 
        REFERENCES Funcionarios(ID_Funcionarios)

);
GO

--===============
  --AUDITORIA
--===============
CREATE TABLE Auditoria(
    ID_Log INT IDENTITY(1,1) PRIMARY KEY,
    Tabela_Afetada VARCHAR(50) NOT NULL,
    Acao VARCHAR(10) NOT NULL,                  -- Guarda 'INSERT', 'UPDATE' OU 'DELETE'
    Usuario VARCHAR(100) DEFAULT SYSTEM_USER,   -- Pega automaticamente o usuário logado no banco
    Data_Hora DATETIME DEFAULT GETDATE(),       -- Pega automaticamente a data e hora que ocorreu a alteração
    Detalhe_Modificacao VARCHAR(MAX)            -- Descreve o que mudou
);
GO
select * from Auditoria;

--======================
--INSERT DE CLIENTES 
--======================

;WITH Numeros AS
(
     SELECT TOP (100000)
	     ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS Numero
	FROM sys.all_objects A
	CROSS JOIN sys.all_objects B
)
INSERT INTO Clientes (Nome, CPF, Email, Telefone, Cidade)
SELECT
     'Cliente' + CAST(Numero AS VARCHAR(10)),
	 RIGHT('00000000000' + CAST(Numero AS VARCHAR(11)), 11),
	 'cliente' + CAST(Numero AS VARCHAR(10)) + '@empresa.com',
	 '(11) 9' + RIGHT('00000000' + CAST(Numero AS VARCHAR(8)), 8),
	 CASE Numero % 5
	     WHEN 0 THEN 'São Paulo'
		 WHEN 1 THEN 'Guarulhos'
		 WHEN 2 THEN 'Santo André'
		 WHEN 3 THEN 'Osasco'
		 ELSE 'Mogi das Cruzes'
	END
FROM Numeros;
GO
	  
select * from Clientes;


--=======================
--INSERT FUNCIONÁRIOS
--=======================

INSERT INTO Funcionarios

(Nome_Funcionario, Cargo, Email, Setor)
VALUES
('João Silva', 'Analista Administrativo', 'joao.silva@empresa.com', 'Administrativo'),
('Maria Santos', 'Gerente de RH', 'maria.santos@empresa.com', 'Recursos Humanos'),
('Carlos Oliveira', 'Analista Financeiro', 'carlos.oliveira@empresa.com', 'Financeiro'),
('Ana Souza', 'Assistente Comercial', 'ana.souza@empresa.com', 'Comercial'),
('Pedro Costa',	'Executivo de Vendas', 'pedro.costa@empresa.com', 'Vendas'),
('Juliana Almeida',	'Coordenadora de Marketing', 'juliana.almeida@empresa.com','Marketing'),
('Rafael Lima',	'Vendedor',	'rafael.lima@empresa.com', 'Vendas'),
('Fernanda Rocha', 'Coordenadora de Vendas', 'fernanda.rocha@empresa.com','Vendas'),
('Camila Rodrigues', 'Vendedor', 'camila.rodrigues@empresa.com', 'Vendas'),
('Thiago Nunes', 'Vendedor', 'thiago.nunes@empresa.com', 'Vendas'),
('Isabela Teixeira', 'Vendedor', 'isabela.teixeira@empresa.com', 'Vendas'),
('Lucas Martins', 'Vendedor', 'lucas.martins@empresa.com', 'Vendas');
GO
select * from Funcionarios


--=======================
-- INSERT FORNECEDORES
--=======================

INSERT INTO fornecedores (Razão_social, CNPJ, Telefone, Email)
VALUES
('Distribuidora Alpha Ltda', '12.345.678/0001-90', '(11) 3456-7890', 'contato@alpha.com'),
('Comercial Beta Ltda', '23.456.789/0001-01', '(11) 2345-6789', 'vendas@beta.com'),
('Fornecedor Gama Ltda', '34.567.890/0001-12', '(21) 3456-7890', 'contato@gama.com'),
('Atacadista Delta Ltda', '45.678.901/0001-23', '(31) 4567-8901', 'atendimento@delta.com'),
('Mercantil Sol Nascente Ltda', '56.789.012/0001-34', '(41) 5678-9012', 'contato@solnascente.com'),
('Distribuidora Horizonte Ltda', '67.890.123/0001-45', '(51) 6789-0123', 'vendas@horizonte.com'),
('Comercial Nova Era Ltda', '78.901.234/0001-56', '(61) 7890-1234', 'contato@novaera.com'),
('Atacado Brasil Ltda', '89.012.345/0001-67', '(71) 8901-2345', 'atendimento@atacadobrasil.com'),
('Global Distribuidora S/A', '90.123.456/0001-78', '(81) 9012-3456', 'contato@globaldist.com'),
('Comercial Omega Ltda', '01.234.567/0001-89', '(85) 3234-5678', 'vendas@omega.com'),
('Suprema Distribuidora Ltda', '12.321.456/0001-90', '(31) 3322-1144', 'suporte@suprema.com'),
('Pioneira Atacados Ltda', '21.436.587/0001-02', '(41) 3344-5566', 'contato@pioneira.com'),
('Mega Comércio de Produtos Ltda', '32.547.698/0001-13', '(51) 3355-7788', 'comercial@megacomercio.com'),
('Central de Distribuição Master Ltda', '43.658.709/0001-24', '(61) 3366-8899', 'master@centraldist.com'),
('Top Comercial Ltda', '54.769.810/0001-35', '(71) 3377-9900', 'atendimento@topcomercial.com'),
('Excelência Atacadista Ltda', '65.870.921/0001-46', '(11) 3388-0011', 'contato@excelenciaatacadista.com');
GO


select * from Fornecedores


--==================
--INSERT PRODUTOS
--==================

INSERT INTO Produtos 
    (Nome_Produto, Categoria, Preco, Comissao, ID_Fornecedores)
VALUES
('Notebook Lenovo', 'Informática', 2899.90, 5.00, 1),
('Mouse Logitech', 'Informática', 89.90, 3.50, 2),
('Teclado Mecânico', 'Informática', 249.90, 4.00, 3),
('Monitor LG 24"', 'Eletrônicos', 899.90, 5.00, 4),
('Impressora HP', 'Eletrônicos', 749.90, 4.50, 5),
('Cadeira Escritório', 'Móveis', 599.90, 6.00, 6),
('Mesa Escritório', 'Móveis', 799.90, 5.50, 7),
('Headset Gamer', 'Acessórios', 199.90, 4.00, 8);
GO

--==================
-- Novo Produtos
--==================
INSERT INTO Produtos 
    (Nome_Produto, Categoria, Preco, Comissao, ID_Fornecedores)
VALUES
('Webcam Full HD 1080p', 'Informática', 199.90, 4.00, 4),
('SSD 480GB SATA III', 'Informática', 269.90, 4.00, 5),
('Memória RAM 16GB DDR4', 'Informática', 329.90, 4.50, 6),
('Roteador Wi-Fi 6 Gigabit', 'Informática', 399.90, 5.00, 7),
('Placa de Vídeo RTX 3060', 'Informática', 1899.90, 6.00, 8),
('Processador Intel Core i5', 'Informática', 1199.90, 5.50, 1),
('Placa-Mãe LGA 1200', 'Informática', 749.90, 4.50, 2),
('Fonte 600W 80 Plus Bronze', 'Informática', 349.90, 4.00, 3),
('Gabinete Gamer RGB', 'Informática', 289.90, 4.00, 4),
('Water Cooler 240mm', 'Informática', 459.90, 5.00, 5),
('Monitor Gamer 144Hz 27"', 'Informática', 1499.90, 5.50, 6),
('Headset Gamer USB 7.1', 'Informática', 229.90, 4.00, 7),
('Mousepad Gamer Grande', 'Informática', 59.90, 3.00, 8),
('SSD M.2 NVMe 1TB', 'Informática', 499.90, 4.50, 1),
('Pen Drive 128GB USB 3.0', 'Informática', 79.90, 3.00, 2),
('Hub USB-C 7 em 1', 'Informática', 159.90, 3.50, 3),
('Adaptador Wi-Fi USB', 'Informática', 49.90, 3.00, 4),
('Cabo HDMI 2.0 2 metros', 'Informática', 39.90, 2.50, 5),
('Pasta Térmica de Alto Desempenho', 'Informática', 29.90, 3.00, 6),
('Notebook Dell Inspiron', 'Informática', 3499.90, 5.50, 7),
('Kit Teclado e Mouse Sem Fio', 'Informática', 129.90, 3.50, 8),
('Switch 8 Portas Gigabit', 'Informática', 119.90, 3.50, 1),
('Mesa Digitalizadora para Desenho', 'Informática', 389.90, 4.50, 2),
('Teclado Mecânico RGB Switch Red', 'Informática', 349.90, 4.50, 4),
('Mouse Gamer Sem Fio 16000 DPI', 'Informática', 279.90, 4.00, 5),
('Placa de Captura de Vídeo HDMI', 'Informática', 399.90, 4.50, 6),
('Cabo DisplayPort 1.4 3m', 'Informática', 79.90, 3.00, 7),
('Filtro de Linha 6 Tomadas', 'Informática', 49.90, 2.50, 8),
('No-break 1200VA Bivolt', 'Informática', 699.90, 5.00, 1),
('HD Externo Portátil 1TB', 'Informática', 379.90, 4.00, 2),
('Leitor de Código de Barras USB', 'Informática', 159.90, 3.50, 3),
('Mochila para Notebook Impermeável', 'Informática', 199.90, 4.00, 4),
('Kit Lentes para Smartphone', 'Informática', 89.90, 3.00, 5),
('Ring Light 18 Polegadas com Tripé', 'Informática', 229.90, 4.00, 6),
('Suporte para Notebook Ventilado', 'Informática', 79.90, 3.00, 7),
('Cabo de Rede Cat6 5 metros', 'Informática', 35.90, 2.50, 8),
('Switch KVM 2 Portas', 'Informática', 129.90, 3.50, 1),
('Base de Carga para Controle', 'Informática', 119.90, 3.50, 2),
('Adaptador Bluetooth USB 5.0', 'Informática', 39.90, 2.50, 3),
('Fone de Ouvido Intra-auricular', 'Informática', 59.90, 3.00, 4),
('Tablet 10.4 polegadas 64GB', 'Informática', 1499.90, 5.50, 5),
('Caneta Capacitiva para Tablet', 'Informática', 99.90, 3.00, 6),
('Hub USB 3.0 4 Portas', 'Informática', 69.90, 3.00, 7),
('Case para HD Externo 2.5"', 'Informática', 45.90, 3.00, 3);
GO

SELECT * FROM Produtos


--==================
-- INSERT ESTOQUE
--==================
INSERT INTO Estoque
(Quantidade, Tipo_de_movimentacao, ID_Funcionarios, ID_Produto)
VALUES
(50,  'Entrada', 7, 1),
(30,  'Saida',  8, 1),
(80,  'Entrada', 9, 2),
(20,  'Saida',  10, 2),
(100, 'Entrada', 11, 3),
(15,  'Saida',  12, 3),
(60,  'Entrada', 7, 4),
(25,  'Saida',   8, 4),
(90,  'Entrada', 9, 5),
(40,  'Saida',  10, 5),
(120, 'Entrada', 11, 2),
(35,  'Saida',  12, 3),
(70,  'Entrada', 7, 4),
(10,  'Saida',  8, 5),
(200, 'Entrada', 9, 1),
(50,  'Saida',  10, 3),
(130, 'Entrada', 11, 4),
(45,  'Saida',  12, 5),
(75,  'Entrada', 7, 1),
(30,  'Saida', 9, 1),
(20,  'Saida', 11, 2),
(15,  'Saida', 7, 3),
(25,  'Saida', 10, 4),
(40,  'Saida', 12, 5),
(35,  'Saida', 8, 6),
(10,  'Saida', 10, 7),
(50,  'Saida', 7, 8),
(45,  'Saida', 9, 9),
(20,  'Saida', 11, 10),
(30,  'Saida', 8, 11),
(15,  'Saida', 12, 12),
(40,  'Saida', 7, 13),
(60,  'Saida', 10, 14),
(10,  'Saida', 9, 15),
(50,  'Saida', 8, 16),
(25,  'Saida', 11, 17),
(70,  'Saida', 7, 18),
(35,  'Saida', 10, 19),
(45,  'Saida', 12, 20),
(55,  'Saida', 8, 21),
(20,  'Saida', 11, 22),
(30,  'Saida', 7, 23),
(40,  'Saida', 9, 24),
(15,  'Saida', 12, 25),
(25,  'Saida', 8, 26),
(35,  'Saida', 10, 27),
(20,  'Saida', 7, 28),
(45,  'Saida', 9, 29),
(30,  'Saida', 12, 30),
(40,  'Saida', 8, 31),
(50,  'Saida', 11, 32),
(20,  'Saida',  8, 2);
GO

SELECT * FROM Estoque


--================
-- INSERT PEDIDOS
--================

INSERT INTO Pedidos
(Status, Valor, ID_Cliente, ID_Funcionarios)
VALUES
('Pendente',   150.50, 1, 7),
('Concluido',  320.00, 2, 9),
('Pendente',    89.90, 3, 7),
('Cancelado',   45.00, 4, 9),
('Concluido',  780.25, 5, 10),
('Pendente',   199.99, 1, 10),
('Concluido',   67.80, 2, 11),
('Pendente',   450.00, 3, 12),
('Concluido',  125.75, 4, 9),
('Cancelado',   99.90, 5, 12),
('Pendente',   540.30, 1, 10),
('Concluido',  230.00, 2, 10),
('Pendente',   160.40, 3, 11),
('Concluido',  890.00, 4, 7),
('Pendente',    70.50, 5, 9),
('Cancelado',  310.99, 1, 11),
('Concluido', 1200.00, 2, 11),
('Pendente',   430.25, 3, 12),
('Concluido',  275.60, 4, 12),
('Pendente',   145.90, 5, 9),
('Concluido',  850.00, 1, 7),
('Pendente',   999.99, 2, 10),
('Cancelado',   24.90, 3, 11),
('Concluido',  560.80, 4, 12),
('Pendente',   330.15, 5, 10),
('Concluido',  750.45, 1, 9),
('Pendente',   140.00, 2, 7),
('Concluido',  280.70, 3, 10),
('Pendente',   410.20, 4, 12),
('Concluido',  620.90, 5, 7);
GO

--=================
--Novos Pedidos
--=================
DECLARE @i INT = 1;
WHILE @i <= 1000 -- Altere para a quantidade de pedidos que deseja gerar
BEGIN
    INSERT INTO Pedidos (Status, Valor, ID_Cliente, ID_Funcionarios)
    VALUES (
        CASE (@i % 3) WHEN 0 THEN 'Pendente' WHEN 1 THEN 'Concluido' ELSE 'Cancelado' END,
        CAST((RAND(CHECKSUM(NEWID())) * 1000 + 20) AS DECIMAL(10,2)), -- Valor aleatório entre 20 e 1020
        CAST((RAND(CHECKSUM(NEWID())) * 100000 + 1) AS INT),           -- Cliente aleatório de 1 a 100.000
        CAST((RAND(CHECKSUM(NEWID())) * 6 + 7) AS INT)                 -- Sorteia apenas entre 7 e 12 (7, 8, 9, 10, 11, 12)
    );
    SET @i = @i + 1;
END
GO

SELECT * FROM Pedidos


--================
--INSERT ITENS PEDIDOS
--================

INSERT INTO ItemPedido
(Quantidade_item, preco, comissao_gerada, ID_Produto, ID_Pedidos)
VALUES
(1, 2899.90, 145.00, 1, 1),  
(2, 89.90, 6.29, 2, 1),       
(1, 249.90, 10.00, 3, 2),    
(2, 899.90, 89.99, 4, 2),    
(1, 749.90, 33.75, 5, 3),    
(3, 599.90, 107.98, 6, 3),   
(1, 799.90, 43.99, 7, 4),    
(2, 199.90, 15.99, 8, 4),    
(2, 2899.90, 290.00, 1, 5),
(5, 89.90, 15.73, 2, 5),
(2, 249.90, 20.00, 3, 6),
(1, 899.90, 45.00, 4, 6),
(2, 749.90, 67.49, 5, 7),
(4, 599.90, 143.98, 6, 7),
(1, 799.90, 43.99, 7, 8),
(3, 199.90, 23.99, 8, 8),
(1, 2899.90, 145.00, 1, 9),
(2, 899.90, 89.99, 4, 9),
(1, 749.90, 33.75, 5, 10),
(2, 599.90, 71.99, 6, 10);
GO

--==============
--Novos itens
--===============
INSERT INTO ItemPedido
(Quantidade_item, preco, comissao_gerada, ID_Produto, ID_Pedidos)
VALUES
(1, 199.90, 7.99, 9, 11),
(2, 269.90, 21.60, 10, 11),
(1, 329.90, 14.84, 11, 12),
(1, 399.90, 20.00, 12, 12),
(2, 1899.90, 227.88, 13, 13),
(1, 1199.90, 65.95, 14, 13),
(1, 749.90, 33.71, 15, 14),
(2, 349.90, 27.92, 16, 14),
(1, 289.90, 11.56, 17, 15),
(1, 459.90, 23.00, 18, 15),
(1, 1499.90, 82.49, 19, 16),
(2, 229.90, 18.39, 20, 16),
(3, 59.90, 5.39, 21, 17),
(1, 499.90, 22.49, 22, 17),
(2, 79.90, 4.79, 23, 18),
(1, 159.90, 5.56, 24, 18),
(4, 49.90, 5.99, 25, 19),
(3, 39.90, 2.99, 26, 19),
(2, 29.90, 1.79, 27, 20),
(1, 3499.90, 192.44, 28, 20),
(2, 129.90, 9.09, 29, 21),
(1, 119.90, 4.19, 30, 21),
(1, 389.90, 17.54, 31, 22),
(2, 45.90, 2.75, 32, 22),
(2, 2899.90, 290.00, 1, 23),
(1, 89.90, 3.14, 2, 23),
(3, 249.90, 29.98, 3, 24),
(2, 899.90, 89.99, 4, 24),
(1, 749.90, 33.75, 5, 25),
(3, 599.90, 107.98, 6, 25),
(1, 799.90, 43.99, 7, 26),
(2, 199.90, 15.99, 8, 26),
(1, 199.90, 7.99, 9, 27),
(2, 269.90, 21.60, 10, 27),
(1, 329.90, 14.84, 11, 28),
(1, 399.90, 20.00, 12, 28),
(2, 1899.90, 227.88, 13, 29),
(1, 1199.90, 65.95, 14, 29),
(1, 749.90, 33.71, 15, 30),
(1, 289.90, 11.56, 17, 31),
(1, 459.90, 23.00, 18, 31),
(1, 1499.90, 82.49, 19, 32),
(2, 229.90, 18.39, 20, 32),
(3, 59.90, 5.39, 21, 33),
(1, 499.90, 22.49, 22, 33),
(2, 79.90, 4.79, 23, 34),
(1, 159.90, 5.56, 24, 34),
(4, 49.90, 5.99, 25, 35),
(3, 39.90, 2.99, 26, 35),
(2, 29.90, 1.79, 27, 36),
(1, 3499.90, 192.44, 28, 36),
(2, 129.90, 9.09, 29, 37),
(1, 119.90, 4.19, 30, 37),
(1, 389.90, 17.54, 31, 38),
(2, 45.90, 2.75, 32, 38),
(2, 2899.90, 290.00, 1, 39),
(1, 89.90, 3.14, 2, 39),
(3, 249.90, 29.98, 3, 40),
(2, 899.90, 89.99, 4, 40),
(1, 749.90, 33.75, 5, 41),
(3, 599.90, 107.98, 6, 41),
(1, 799.90, 43.99, 7, 42),
(2, 199.90, 15.99, 8, 42),
(1, 199.90, 7.99, 9, 43),
(2, 269.90, 21.60, 10, 43),
(1, 329.90, 14.84, 11, 44),
(1, 399.90, 20.00, 12, 44),
(2, 1899.90, 227.88, 13, 45),
(1, 1199.90, 65.95, 14, 45),
(1, 749.90, 33.71, 15, 46),
(2, 349.90, 27.92, 16, 46),
(1, 289.90, 11.56, 17, 47),
(1, 459.90, 23.00, 18, 47),
(1, 1499.90, 82.49, 19, 48),
(2, 229.90, 18.39, 20, 48),
(3, 59.90, 5.39, 21, 49),
(1, 499.90, 22.49, 22, 49),
(2, 79.90, 4.79, 23, 50),
(2, 349.90, 27.92, 16, 30);
GO
 SELECT * FROM ItemPedido

 ALTER TABLE dbo.ItemPedido ALTER COLUMN preco DECIMAL(12,2);
ALTER TABLE dbo.ItemPedido ALTER COLUMN comissao_gerada DECIMAL(12,2);
GO


 --====================
 -- INSERT PAGAMENTO 
 --====================
INSERT INTO Pagamento (Forma_pagamento, Valor, status, ID_Pedidos)
VALUES 
    ('Pix', 2899.90, 'Aprovado', 1),
    ('Crédito', 89.90, 'Aprovado', 2),
    ('Dinheiro', 249.90, 'Aprovado', 3),
    ('Débito', 899.90, 'Aprovado', 4),
    ('Pix', 749.90, 'Aprovado', 5),
    ('Crédito', 599.90, 'Aprovado', 6),
    ('Dinheiro', 799.90, 'Pendente', 7),
    ('Débito', 199.90, 'Aprovado', 8),
    ('Pix', 2899.90, 'Aprovado', 9),
    ('Crédito', 89.90, 'Cancelado', 10),
    ('Dinheiro', 249.90, 'Aprovado', 11),
    ('Débito', 899.90, 'Aprovado', 12),
    ('Pix', 749.90, 'Aprovado', 13),
    ('Crédito', 599.90, 'Aprovado', 14),
    ('Dinheiro', 799.90, 'Pendente', 15),
    ('Débito', 199.90, 'Aprovado', 16),
    ('Pix', 2899.90, 'Aprovado', 17),
    ('Crédito', 89.90, 'Aprovado', 18),
    ('Dinheiro', 249.90, 'Aprovado', 19),
    ('Débito', 899.90, 'Aprovado', 20),
    ('Pix', 749.90, 'Aprovado', 21),
    ('Crédito', 599.90, 'Aprovado', 22),
    ('Dinheiro', 799.90, 'Pendente', 23),
    ('Débito', 199.90, 'Aprovado', 24),
    ('Pix', 2899.90, 'Aprovado', 25),
    ('Crédito', 89.90, 'Cancelado', 26),
    ('Dinheiro', 249.90, 'Aprovado', 27),
    ('Débito', 899.90, 'Aprovado', 28),
    ('Pix', 749.90, 'Aprovado', 29),
	('Pix', 1899.90, 'Aprovado', 91),
    ('Crédito', 1199.90, 'Aprovado', 92),
    ('Dinheiro', 749.90, 'Aprovado', 93),
    ('Débito', 349.90, 'Aprovado', 94),
    ('Pix', 289.90, 'Aprovado', 95),
    ('Crédito', 459.90, 'Aprovado', 96),
    ('Dinheiro', 1499.90, 'Pendente', 97),
    ('Débito', 229.90, 'Aprovado', 98),
    ('Pix', 59.90, 'Aprovado', 99),
    ('Crédito', 599.90, 'Aprovado', 30);
    
GO

 SELECT * FROM Pagamento


 --=====================
 -- INSERT FINANCEIRO
 --=====================
INSERT INTO Financeiro (Ano, Mes, Faturamento, ID_Pagamentos)
VALUES  
    (2026, 7,  45900.50, 1),
    (2026, 7,  32150.00, 2),
    (2026, 8,  58400.80, 3),
    (2026, 8,  61200.00, 4),
    (2026, 9,  78900.25, 5),
    (2026, 9,  54300.00, 6),
    (2026, 10, 89100.90, 7),
    (2026, 10, 67400.10, 8),
    (2026, 11, 95200.00, 9),
    (2026, 11, 71300.50, 10),
    (2026, 12, 120500.00, 11),
    (2026, 12, 145000.75, 12),
    (2026, 7,  39800.00, 13),
    (2026, 8,  48200.30, 14),
    (2026, 9,  63100.00, 15),
    (2026, 10, 72500.40, 16),
    (2026, 11, 88900.00, 17),
    (2026, 12, 134200.20, 18),
    (2026, 7,  41500.00, 19),
    (2026, 8,  52900.80, 20),
    (2026, 9,  69400.10, 21),
    (2026, 10, 75300.00, 22),
    (2026, 11, 91200.60, 23),
    (2026, 12, 118900.00, 24),
    (2026, 7,  48700.25, 25),
    (2026, 8,  56100.00, 26),
    (2026, 9,  81400.90, 27);
GO


--================
-- INSERT SALÁRIO
--================
INSERT INTO Salario (Salario, Status, Valor_Total, ID_Funcionarios)
VALUES  
    (4500.00, 'Pago', 4500.00, 1),    
    (7200.00, 'Pago', 7200.00, 2),    
    (5000.00, 'Pago', 5000.00, 3),   
    (3100.00, 'Pago', 3100.00, 4),    
    (6500.00, 'Pago', 7800.00, 5),    
    (6000.00, 'Pago', 6000.00, 6),  
    (2800.00, 'Pago', 3400.00, 7),    
    (5500.00, 'Pago', 6500.00, 8),   
    (2800.00, 'Pago', 3200.00, 9),    
    (2800.00, 'Pendente', 2800.00, 10), 
    (2800.00, 'Pago', 3100.00, 11), 
    (2800.00, 'Pendente', 2800.00, 12);
	GO

SELECT * FROM Salario



--================
  --PERGUNTAS E CONSULTAS
--================

-- SELECTS
SELECT * FROM Clientes; 
SELECT * FROM Estoque; 
SELECT * FROM Financeiro;
SELECT * FROM Fornecedores; 
SELECT * FROM Funcionarios; 
SELECT * FROM ItemPedido; 
SELECT * FROM Pagamento; 
SELECT * FROM Pedidos;
SELECT * FROM Produtos; 
SELECT * FROM Salario;
 

 -- Select cidade
SELECT Nome, Email, Cidade
FROM Clientes
WHERE Cidade = 'São Paulo'
ORDER BY Nome ASC;

-- Quais pedidos foram cancelados ou estão com pagamento pendente?
SELECT
    ID_Pedidos,
    Data_Pedido,
    Status
FROM Pedidos
WHERE Status IN ('Cancelado', 'Pendente');
GO


--Select pedido
SELECT
p.ID_Pedidos, 
p.Data_Pedido,
p.valor,
c.Nome AS Nome_Cliente
FROM Pedidos p
INNER JOIN Clientes c ON p.ID_Cliente = c.ID_Cliente;


-- Select funcionário que vendeu tal produto
SELECT
f.Nome_Funcionario,
p.ID_Pedidos,
pr.Nome_Produto,
ip.Quantidade_item
FROM Funcionarios f
INNER JOIN Pedidos p ON f.ID_Funcionarios = p.ID_Funcionarios
INNER JOIN ItemPedido ip ON p.ID_Pedidos = ip.ID_Pedidos
INNER JOIN Produtos pr ON ip.ID_Produto = pr.ID_Produto
ORDER BY f.Nome_Funcionario;
GO


--Select de faturamento total por mês
   SELECT 
    Ano, 
    Mes, 
    SUM(Faturamento) AS Faturamento_Total_Mes
FROM Financeiro
GROUP BY Ano, Mes
ORDER BY Ano, Mes;
GO

--Qual é o faturamento total da empresa agrupado por mês?
SELECT
    YEAR(p.Data_Pedido) AS Ano,
	MONTH(p.Data_Pedido) AS Mes,
	SUM(ip.Quantidade_item * ip.preco) AS Faturamento_Total
FROM Pedidos p
INNER JOIN ItemPedido ip on p.ID_Pedidos = ip.ID_Pedidos
GROUP BY YEAR(p.Data_Pedido), MONTH(p.Data_Pedido)
ORDER BY Ano, Mes;


--Quais funcionários mais venderam (em valor total de pedidos) e qual o total de comissão gerada por eles?
SELECT
    f.Nome_Funcionario,
	SUM(ip.Quantidade_item * ip.preco) AS Valor_Total_Vendido,
	SUM(ip.Comissao_gerada) AS Total_Comissao
FROM Funcionarios f
INNER JOIN Pedidos p ON f.ID_Funcionarios = p.ID_Funcionarios
INNER JOIN ItemPedido ip ON p.ID_Pedidos = ip.ID_Pedidos
GROUP BY f.ID_Funcionarios, f.Nome_Funcionario
ORDER BY Valor_Total_Vendido DESC;


--Qual é o salário final (Salário Base + Comissão de Vendas) que cada funcionário vai receber?

 --================
-- TESTE
--================
WITH ComissoesFuncionarios AS (
    SELECT 
        p.ID_Funcionarios,
        SUM(ip.Comissao_gerada) AS Total_Comissoes
    FROM Pedidos p
    INNER JOIN ItemPedido ip ON p.ID_Pedidos = ip.ID_Pedidos
    GROUP BY p.ID_Funcionarios
)
SELECT 
    f.ID_Funcionarios,
    f.Nome_Funcionario,
    f.Cargo,
    s.Salario AS Salario_Base,
    ISNULL(cf.Total_Comissoes, 0.00) AS Total_Comissoes_Vendas,
    (s.Salario + ISNULL(cf.Total_Comissoes, 0.00)) AS Valor_Total_Receber
FROM Funcionarios f
INNER JOIN Salario s ON f.ID_Funcionarios = s.ID_Funcionarios
LEFT JOIN ComissoesFuncionarios cf ON f.ID_Funcionarios = cf.ID_Funcionarios;
GO


--Quais são os produtos mais vendidos em quantidade e qual sua categoria?
SELECT
    prod.Nome_Produto,
	prod.Categoria,
	SUM(ip.Quantidade_item) AS Qts_Vendida
FROM ItemPedido ip
INNER JOIN Produtos prod ON IP.ID_Produto = prod.ID_Produto
GROUP BY prod.ID_Produto, prod.Nome_Produto, prod.Categoria
ORDER BY Qts_Vendida DESC;


--Qual é o ranking das formas de pagamento mais utilizadas pelos clientes?
SELECT 
    Forma_pagamento,
	COUNT(*) AS Total_Uso
FROM Pagamento
GROUP BY Forma_pagamento
ORDER BY Total_Uso DESC;


--Quais pedidos foram cancelados ou estão com pagamento pendente?
SELECT
    ID_Pedidos,
	Data_Pedido,
	Status
FROM Pedidos
WHERE Status in ('Cancelado', 'Pendente');


--=============
--AUTOMAÇÃO/TRIGGERS 
--=============
  
  CREATE TRIGGER trg_Auditoria_Clientes 
ON Clientes
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    -- 1. Se foi feita uma Inserção (INSERT)
    IF EXISTS (SELECT * FROM inserted) AND NOT EXISTS (SELECT * FROM deleted)
    BEGIN
        INSERT INTO Auditoria (Tabela_Afetada, Acao, Detalhe_Modificacao)
        SELECT 
            'Clientes', 
            'INSERT', 
            'Novo registro inserido.'
        FROM inserted;
    END

    -- 2. Se foi feita uma Exclusão (DELETE)
    IF EXISTS (SELECT * FROM deleted) AND NOT EXISTS (SELECT * FROM inserted)
    BEGIN
        INSERT INTO Auditoria (Tabela_Afetada, Acao, Detalhe_Modificacao)
        SELECT 
            'Clientes', 
            'DELETE', 
            'Registro removido.'
        FROM deleted;
    END

    -- 3. Se foi feita uma Atualização (UPDATE)
    IF EXISTS (SELECT * FROM inserted) AND EXISTS (SELECT * FROM deleted)
    BEGIN
        INSERT INTO Auditoria (Tabela_Afetada, Acao, Detalhe_Modificacao)
        SELECT 
            'Clientes', 
            'UPDATE', 
            'Registro atualizado.'
        FROM inserted;
    END
END;
GO
--=========
-- TESTE
--=========

insert into Clientes (Nome, CPF, Email, Telefone, Cidade)
values
('Marina souza', '543736453267', 'fulana@empresa.com', '(11) 857664325', 'Santana');
go


-- =====================
-- USUÁRIOS DO SISTEMA
-- =====================

 CREATE TABLE UsuariosSistema (
 ID_Usuario int identity(1,1) primary key,
 ID_Funcionarios int not null,
 Usuario varchar(50) not null unique,
 Senha varchar(255) not  null,
 NivelAcesso varchar(30) not null default 'Usuario',
 Ativo BIT not null default 1,
 DataCadastro DATETIME DEFAULT GETDATE() NOT NULL,
 UltimoLogin datetime,

 CONSTRAINT FK_Funcionarios
 FOREIGN KEY (ID_Funcionarios)
 REFERENCES Funcionarios(ID_Funcionarios)

 );
 GO

 INSERT INTO UsuariosSistema
   (ID_Funcionarios, Usuario, Senha, NivelAcesso, Ativo)
VALUES
    (1, 'joao.silva', 'HASH_JOAO_2026', 'Administrador', 1),   
    (2, 'maria.santos', 'HASH_MARIA_2026', 'GerenteRH', 1),       
    (3, 'carlos.oliveira', 'HASH_CARLOS_2026', 'Financeiro', 1), 
    (4, 'pedro.costa', 'HASH_PEDRO_2026', 'Vendedor', 1),        
    (5, 'rafael.lima', 'HASH_RAFAEL_2026', 'Vendedor', 1),        
    (6, 'fernanda.rocha', 'HASH_FERNANDA_2026', 'CoordenadoraVendas', 1),   
    (7, 'camila.rodrigues', 'HASH_CAMILA_2026', 'Vendedor', 1); 
GO

--===========================
--ATUALIZAÇÃO NOS ACESSOS
--===========================

USE Nexus_Comercial;
GO

UPDATE dbo.UsuariosSistema
SET Senha = CONVERT(VARCHAR(64), HASHBYTES('SHA2_256', Senha), 2);
GO

SELECT * FROM dbo.UsuariosSistema;
GO


select * from UsuariosSistema

CREATE ROLE RoleAdministrador;
CREATE ROLE RoleGerenteRH;
CREATE ROLE RoleFinanceiro;
CREATE ROLE RoleVendedor;
CREATE ROLE RoleCoordenadoraVendas;
 

 -- Administrador: acesso completo
GRANT SELECT, INSERT, UPDATE, DELETE ON Clientes TO RoleAdministrador;
GRANT SELECT, INSERT, UPDATE, DELETE ON Funcionarios TO RoleAdministrador;
GRANT SELECT, INSERT, UPDATE, DELETE ON Produtos TO RoleAdministrador;
GRANT SELECT, INSERT, UPDATE, DELETE ON Pedidos TO RoleAdministrador;
GRANT SELECT, INSERT, UPDATE, DELETE ON ItemPedido TO RoleAdministrador;
GRANT SELECT, INSERT, UPDATE, DELETE ON Pagamento TO RoleAdministrador;
GRANT SELECT, INSERT, UPDATE, DELETE ON UsuariosSistema TO RoleAdministrador;
GO

-- Acesso para o Vendedor
GRANT SELECT ON Clientes TO RoleVendedor;
GRANT SELECT ON Produtos TO RoleVendedor;
GRANT SELECT, INSERT, UPDATE ON Pedidos TO RoleVendedor;
GRANT SELECT, INSERT, UPDATE ON ItemPedido TO RoleVendedor;
GO

--Acesso para o Financeiro
GRANT SELECT ON Clientes TO RoleFinanceiro;
GRANT SELECT ON Pedidos TO RoleFinanceiro;
GRANT SELECT ON ItemPedido TO RoleFinanceiro;
GRANT SELECT, INSERT, UPDATE ON Pagamento TO RoleFinanceiro;
GO

--Acesso para o Gerente
GRANT SELECT ON Clientes TO RoleGerenteRH;
GRANT SELECT ON Funcionarios TO RoleGerenteRH;
GRANT SELECT ON Produtos TO RoleGerenteRH;
GRANT SELECT, INSERT, UPDATE ON Pedidos TO RoleGerenteRH;
GRANT SELECT, INSERT, UPDATE ON ItemPedido TO RoleGerenteRH;
GRANT SELECT ON Pagamento TO RoleGerenteRH;
GRANT SELECT ON UsuariosSistema TO RoleGerenteRH;
GO

-- Acesso Coodernadora de Vendas
GRANT SELECT, INSERT, UPDATE ON Clientes TO RoleCoordenadoraVendas;
GRANT SELECT ON Produtos TO RoleCoordenadoraVendas;
GRANT SELECT, INSERT, UPDATE, DELETE ON Pedidos TO RoleCoordenadoraVendas;      
GRANT SELECT, INSERT, UPDATE, DELETE ON ItemPedido TO RoleCoordenadoraVendas; 
GRANT SELECT ON Pagamento TO RoleCoordenadoraVendas;                            
GO

-- Cria usuários de banco sem login espelhando os nomes da UsuariosSistema
CREATE USER [joao.silva] WITHOUT LOGIN;
CREATE USER [maria.santos] WITHOUT LOGIN;
CREATE USER [carlos.oliveira] WITHOUT LOGIN;
CREATE USER [pedro.costa] WITHOUT LOGIN;
CREATE USER [rafael.lima] WITHOUT LOGIN;
CREATE USER [fernanda.rocha] WITHOUT LOGIN;
CREATE USER [camila.rodrigues] WITHOUT LOGIN;
GO

-- Associa cada usuário à role correspondente ao seu NivelAcesso
ALTER ROLE RoleAdministrador ADD MEMBER [joao.silva];
ALTER ROLE RoleGerenteRH ADD MEMBER [maria.santos];
ALTER ROLE RoleFinanceiro ADD MEMBER [carlos.oliveira];
ALTER ROLE RoleVendedor ADD MEMBER [pedro.costa];
ALTER ROLE RoleVendedor ADD MEMBER [rafael.lima];
ALTER ROLE RoleCoordenadoraVendas ADD MEMBER [fernanda.rocha];
ALTER ROLE RoleVendedor ADD MEMBER [camila.rodrigues];
GO

--Conferir se a ligação ficou certa
SELECT 
    r.name AS Nome_Role,
    m.name AS Usuario_Membro
FROM sys.database_role_members rm
JOIN sys.database_principals r ON rm.role_principal_id = r.principal_id
JOIN sys.database_principals m ON rm.member_principal_id = m.principal_id
WHERE r.name LIKE 'Role%'
ORDER BY r.name, m.name;

--==========================
--ATUALIZAÇÃO NOS ACESSOS
--==========================

-- Completa permissões da RoleAdministrador nas tabelas restantes
GRANT SELECT, INSERT, UPDATE ON dbo.Auditoria TO RoleAdministrador;
GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.Estoque TO RoleAdministrador;
GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.Salario TO RoleAdministrador;
GO

-- Remove permissão destrutiva de DELETE em Pedidos e ItemPedido para Coordenadora de Vendas
REVOKE DELETE ON dbo.Pedidos FROM RoleCoordenadoraVendas;
REVOKE DELETE ON dbo.ItemPedido FROM RoleCoordenadoraVendas;
GO

--================
-- INVESTIGAÇÃO
--================

--1
SELECT
    session_id,
    login_name,
    host_name,
    program_name,
    status
FROM sys.dm_exec_sessions;

-- 2
SELECT
    DB_NAME(database_id) AS banco,
    COUNT(*) AS quantidade_conexoes
FROM sys.dm_exec_sessions
WHERE database_id IS NOT NULL
GROUP BY database_id;

--3
SELECT
    session_id,
    status,
    command,
    database_id,
    wait_type
FROM sys.dm_exec_requests;


-- ==================
  -- Consultas
  -- ==================
--1
SELECT 
    p.ID_Pedidos AS Numero_Pedido,
    c.Nome AS Nome,
    p.Data_Pedido,
    p.Status,
    p.Valor AS Valor_Total
FROM Pedidos p
INNER JOIN Clientes c ON p.ID_Cliente = c.ID_Cliente;


-- 2
SELECT 
    pr.Nome_Produto,
    ip.Quantidade_item
FROM ItemPedido ip
INNER JOIN Produtos pr ON ip.ID_Produto = pr.ID_Produto;

--3 
SELECT 
    pr.Nome_Produto AS Produto,
    SUM(ip.Quantidade_item) AS Quantidade_Vendida
FROM Produtos pr
INNER JOIN ItemPedido ip ON pr.ID_Produto = ip.ID_Produto
GROUP BY pr.Nome_Produto
ORDER BY SUM(ip.Quantidade_item) DESC;

--4
SELECT
    session_id,
    status,
    command,
    database_id,
    wait_type,
    wait_time,
    blocking_session_id
FROM sys.dm_exec_requests;

--==============
-- DESAFIO
--==============

SELECT 
    s.session_id AS Sessao,
    s.login_name AS Usuario,
    db_name(s.database_id) AS Nome_Banco_Funcao,       -- Opção 1: Usando a função interna DB_NAME()
    d.name AS Nome_Banco_Join                         -- Opção 2: Fazendo JOIN com sys.databases
FROM sys.dm_exec_sessions s
LEFT JOIN sys.databases d ON s.database_id = d.database_id
WHERE s.is_user_process = 1; -- Filtra apenas sessões de usuários reais (ignora processos internos)


-- =================
-- INVESTIGAÇÃO 2
--==================
--1
SELECT SESSION_ID, login_name, HOST_NAME, PROGRAM_NAME, status
from sys.dm_exec_sessions;

--2
SELECT SESSION_ID, status, command, wait_type, wait_time, blocking_session_id 
from sys.dm_exec_requests;



--==========
--Backup
--==========
BACKUP DATABASE Nexus_Comercial
TO DISK = 'C:\backup.nexus\Nexus_Comercial.bak'
WITH format,
     MEDIANAME = 'SQLServerbackups',
	 NAME = 'Backup completo do banco de dados';



-- TEMPO DE EXECUSÃO DO SQL SERVER
	SET STATISTICS TIME ON;
	SET STATISTICS IO OFF;

--teste
/* Monitoramento em tempo real de transações ativas no SQL Server.
O script identifica processos em execução, mede o tempo de processamento
e deteta bloqueios entre sessões (blocking_session_id), auxiliando na resolução rápida de travamentos.*/

	SELECT
    session_id,
    status,
    command,
    cpu_time,
    total_elapsed_time,
    wait_type,
    blocking_session_id
FROM sys.dm_exec_requests
WHERE session_id <> @@SPID
ORDER BY total_elapsed_time DESC;


--teste2
/* Este relatório de diagnóstico extraído do cache do plano de execução do SQL Server evidencia as consultas
com maior tempo médio de processamento por execução. A análise revela a presença de instruções genéricas e não otimizadas (tais como SELECT * FROM Clientes), que forçam o servidor
a realizar leituras completas (Scans) em tabelas volumosas. Estes dados justificam a necessidade
de refatoração do código e aplicação de índices secundários direcionados para mitigar os gargalos de E/S e de CPU. */


SELECT TOP (10)
    qs.total_elapsed_time / qs.execution_count AS media_tempo_microsegundos,
    qs.execution_count,
    qs.total_elapsed_time,
    SUBSTRING(
        st.text,
        (qs.statement_start_offset / 2) + 1,
        (
            (
                CASE qs.statement_end_offset
                    WHEN -1 THEN DATALENGTH(st.text)
                    ELSE qs.statement_end_offset
                END - qs.statement_start_offset
            ) / 2
        ) + 1
    ) AS consulta
FROM sys.dm_exec_query_stats AS qs
CROSS APPLY sys.dm_exec_sql_text(qs.sql_handle) AS st
WHERE qs.execution_count > 0
ORDER BY media_tempo_microsegundos DESC;


/* O primeiro bloco executa uma auditoria nas tabelas do sistema
para mapear os índices principais e clusterizados (index_id 0 e 1).*/


SELECT
    t.name AS NomeTabela,
	i.name AS NomeIndice,
	i.type_desc AS TipoIndice
FROM sys.tables t
INNER JOIN sys.indexes i
    ON t.object_id = i.object_id
WHERE i.index_id  IN (0, 1)
ORDER BY t.name;


/* Este script realiza uma consulta na tabela de histórico do sistema (msdb.dbo.backupset) para listar todas as operações de salvamento de bases de dados executadas.
Ele retorna o nome do banco, a data e hora exatas de conclusão, o tamanho total ocupado em Megabytes (MB)
e o tipo de backup efetuado (onde D representa o backup Completo / Database), ordenados do mais recente para o mais
antigo, permitindo auditar e comprovar a integridade da rotina de salvamento */

  SELECT 
    database_name AS [Banco de Dados],
    backup_finish_date AS [Data Término],
    CAST(backup_size / 1024 / 1024 AS DECIMAL(10,2)) AS [Tamanho (MB)],
    type AS [Tipo (D=Completo)]
FROM msdb.dbo.backupset
ORDER BY backup_finish_date DESC;



--========================================================================================
-- Criando Tabela de Auditoria que após uma alteração salva o dado antigo, o dado novo,
--========================================================================================

CREATE OR ALTER TRIGGER dbo.trg_Auditoria_Clientes
ON dbo.Clientes
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.Auditoria (
        Tabela_Afetada,
        Acao,
        Detalhe_Modificacao
    )
    SELECT
        'Clientes',
        'UPDATE',
        'ID_Cliente ' + CAST(i.ID_Cliente AS VARCHAR(20)) +
        ': Telefone de "' + ISNULL(d.Telefone, 'NULL') + '" para "' + ISNULL(i.Telefone, 'NULL') + '"'
    FROM deleted AS d
    INNER JOIN inserted AS i
        ON d.ID_Cliente = i.ID_Cliente
    WHERE ISNULL(d.Telefone, '') <> ISNULL(i.Telefone, '');
END
GO


--testes

UPDATE dbo.Clientes
SET Telefone = '11988887777'
WHERE ID_Cliente = 1;


SELECT TOP 5 *
FROM dbo.Auditoria
ORDER BY ID_Log DESC;


/*EXPLICAÇÃO — TRIGGER DE AUDITORIA (trg_Auditoria_Clientes) + TABELA Auditoria
   ----------------------------------------------------------------------------
   Como funciona a integração:
   - A tabela "Auditoria" armazena o histórico centralizado de alterações no banco
     (Tabela_Afetada, Acao, Usuario, Data_Hora e Detalhe_Modificacao).
   - A trigger "trg_Auditoria_Clientes" é disparada automaticamente após um
     UPDATE na tabela "Clientes" (AFTER UPDATE).
   - Dentro da trigger, o SQL Server disponibiliza as pseudo-tabelas "deleted"
     (dados anteriores à alteração) e "inserted" (dados novos após a alteração).
   - Fazendo o JOIN entre "deleted" e "inserted" por ID_Cliente, a trigger
     compara o valor antigo e o novo (ex.: Telefone), grava o registro apenas
     quando houve mudança real e registra o usuário (SYSTEM_USER) e o momento
     (GETDATE()) na tabela "Auditoria".
*/


--=================================
--MASCARAMENTO
--=================================


USE Nexus_Comercial;
GO

-- CPF: prefixo 3 + máscara ".XXX.XXX-" + sufixo 2
ALTER TABLE dbo.Clientes
ALTER COLUMN CPF ADD MASKED WITH (FUNCTION = 'partial(3,".XXX.XXX-",2)');
GO

-- E-mail: função própria email()
ALTER TABLE dbo.Clientes
ALTER COLUMN Email ADD MASKED WITH (FUNCTION = 'email()');
GO

-- Telefone: prefixo 4 + máscara " XXXXX-" + sufixo 4
ALTER TABLE dbo.Clientes
ALTER COLUMN Telefone ADD MASKED WITH (FUNCTION = 'partial(4," XXXXX-",4)');
GO

GRANT SELECT ON dbo.Clientes TO RoleVendedor;
GO


-- Testa com o vendedor pedro.costa (deve retornar CPF, Email e Telefone mascarados)
EXECUTE AS USER = 'pedro.costa';
SELECT TOP 5 ID_Cliente, Nome, CPF, Email, Telefone
FROM dbo.Clientes;
REVERT;
GO


--============================
-- DEMOSTRAÇÃO PARA VÍDEO
--============================


--==============
--CONSULTAS
--==============

-- SELECTS

SELECT * FROM Clientes; 
SELECT * FROM Estoque; 
SELECT * FROM Financeiro;
SELECT * FROM Fornecedores; 
SELECT * FROM Funcionarios; 
SELECT * FROM ItemPedido; 
SELECT * FROM Pagamento; 
SELECT * FROM Pedidos;
SELECT * FROM Produtos; 
SELECT * FROM Salario;



SELECT 'Clientes' AS Tabela, COUNT(*) AS Total FROM dbo.Clientes
UNION ALL
SELECT 'Produtos', COUNT(*) FROM dbo.Produtos
UNION ALL
SELECT 'Pedidos', COUNT(*) FROM dbo.Pedidos
UNION ALL
SELECT 'ItemPedido', COUNT(*) FROM dbo.ItemPedido
UNION ALL
SELECT 'Pagamento', COUNT(*) FROM dbo.Pagamento
UNION ALL
SELECT 'Auditoria', COUNT(*) FROM dbo.Auditoria;


--EXECUTAR O CODIGO E MOSTRA OS DADOS NOVOS


-- TESTE DA TABELA AUDITORIA

USE Nexus_Comercial;
GO

-- 1. Mostra o estado atual do cliente antes da alteração
SELECT ID_Cliente, Nome, CPF, Email, Telefone
FROM dbo.Clientes
WHERE ID_Cliente = 1;
GO

-- 2. Executa o UPDATE no telefone do cliente (dispara a trigger trg_Auditoria_Clientes)
UPDATE dbo.Clientes
SET Telefone = '(11) 98765-4321'
WHERE ID_Cliente = 1;
GO

-- 3. Confere o dado atualizado na tabela Clientes
SELECT ID_Cliente, Nome, CPF, Email, Telefone
FROM dbo.Clientes
WHERE ID_Cliente = 1;
GO

-- 4. Mostra o registro gravado automaticamente na tabela Auditoria
SELECT TOP 5 *
FROM dbo.Auditoria
ORDER BY 1 DESC;
GO


--================
-- TESTE DO MASCARAMENTO

-- Conectado como Administrador
SELECT USER_NAME() AS Usuario_Atual;

-- Exibe os dados reais (sem máscara)
SELECT TOP 5 ID_Cliente, Nome, CPF, Email, Telefone
FROM dbo.Clientes;
GO


EXECUTE AS USER = 'pedro.costa';
SELECT TOP 5 ID_Cliente, Nome, CPF, Email, Telefone
FROM dbo.Clientes;
REVERT;
GO

EXECUTE AS USER = 'pedro.costa';

-- Tentativa de DELETE bloqueada (gera erro de permissão)
DELETE FROM dbo.Clientes
WHERE ID_Cliente = 1;

-- reverter o pedrocosta
REVERT;
--=======================
-- TESTE DE MONITORAMENTO 

/* Este script realiza uma consulta na tabela de histórico do sistema (msdb.dbo.backupset) para listar todas as operações de salvamento de bases de dados executadas.
Ele retorna o nome do banco, a data e hora exatas de conclusão, o tamanho total ocupado em Megabytes (MB)
e o tipo de backup efetuado (onde D representa o backup Completo / Database), ordenados do mais recente para o mais
antigo, permitindo auditar e comprovar a integridade da rotina de salvamento */

  SELECT 
    database_name AS [Banco de Dados],
    backup_finish_date AS [Data Término],
    CAST(backup_size / 1024 / 1024 AS DECIMAL(10,2)) AS [Tamanho (MB)],
    type AS [Tipo (D=Completo)]
FROM msdb.dbo.backupset
ORDER BY backup_finish_date DESC;


/* Este relatório de diagnóstico extraído do cache do plano de execução do SQL Server evidencia as consultas
com maior tempo médio de processamento por execução. A análise revela a presença de instruções genéricas e não otimizadas (tais como SELECT * FROM Clientes), que forçam o servidor
a realizar leituras completas (Scans) em tabelas volumosas. Estes dados justificam a necessidade
de refatoração do código e aplicação de índices secundários direcionados para mitigar os gargalos de E/S e de CPU. */


SELECT TOP (10)
    qs.total_elapsed_time / qs.execution_count AS media_tempo_microsegundos,
    qs.execution_count,
    qs.total_elapsed_time,
    SUBSTRING(
        st.text,
        (qs.statement_start_offset / 2) + 1,
        (
            (
                CASE qs.statement_end_offset
                    WHEN -1 THEN DATALENGTH(st.text)
                    ELSE qs.statement_end_offset
                END - qs.statement_start_offset
            ) / 2
        ) + 1
    ) AS consulta
FROM sys.dm_exec_query_stats AS qs
CROSS APPLY sys.dm_exec_sql_text(qs.sql_handle) AS st
WHERE qs.execution_count > 0
ORDER BY media_tempo_microsegundos DESC;


/* Monitoramento em tempo real de transações ativas no SQL Server.
O script identifica processos em execução, mede o tempo de processamento
e deteta bloqueios entre sessões (blocking_session_id), auxiliando na resolução rápida de travamentos.*/

	SELECT
    session_id,
    status,
    command,
    cpu_time,
    total_elapsed_time,
    wait_type,
    blocking_session_id
FROM sys.dm_exec_requests
WHERE session_id <> @@SPID
ORDER BY total_elapsed_time DESC;


--==========
--Backup
--==========
BACKUP DATABASE Nexus_Comercial
TO DISK = 'C:\backup.nexus\Nexus_Comercial.bak'
WITH format,
     MEDIANAME = 'SQLServerbackups',
	 NAME = 'Backup completo do banco de dados';

 --MELHORIAS
-- RESTORE e teste de select errado e resoluçaõ, log, e problemas que podem dar e solucao. por fim backup feito por codigo enviado por email e indice. plus: trigger que abaixa o estoque