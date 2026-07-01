USE master;
GO
IF EXISTS (SELECT * FROM sys.databases WHERE name = 'ControleEstoque')
BEGIN
    ALTER DATABASE ControleEstoque SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE ControleEstoque;
END
GO

CREATE DATABASE ControleEstoque;
GO
USE ControleEstoque;
GO

CREATE TABLE Fornecedores (
    id_fornecedor INT IDENTITY(1,1) PRIMARY KEY,
    razao_social VARCHAR(150) NOT NULL,
    cnpj VARCHAR(20) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE,
    telefone VARCHAR(20)
);
GO

CREATE TABLE Categorias (
    id_categoria INT IDENTITY(1,1) PRIMARY KEY,
    nome_categoria VARCHAR(50) UNIQUE NOT NULL
);
GO

CREATE TABLE Funcionarios (
    id_funcionario INT IDENTITY(1,1) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE
);
GO

CREATE TABLE Produtos (
    id_produto INT IDENTITY(1,1) PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    codigo_barras VARCHAR(50) UNIQUE NOT NULL,
    preco DECIMAL(10,2),
    quantidade_estoque INT DEFAULT 0,
    id_categoria INT,
    id_fornecedor INT,
    FOREIGN KEY (id_categoria) REFERENCES Categorias(id_categoria),
    FOREIGN KEY (id_fornecedor) REFERENCES Fornecedores(id_fornecedor)
);
GO

CREATE TABLE Movimentacoes (
    id_movimentacao INT IDENTITY(1,1) PRIMARY KEY,
    id_produto INT,
    id_funcionario INT,
    tipo_movimentacao VARCHAR(10) CHECK (tipo_movimentacao IN ('ENTRADA', 'SAIDA')),
    quantidade INT NOT NULL,
    data_movimentacao DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (id_produto) REFERENCES Produtos(id_produto),
    FOREIGN KEY (id_funcionario) REFERENCES Funcionarios(id_funcionario)
);
GO

CREATE TABLE PedidosCompra (
    id_pedido INT IDENTITY(1,1) PRIMARY KEY,
    id_fornecedor INT,
    data_pedido DATE,
    valor_total DECIMAL(10,2) CHECK (valor_total > 0),
    FOREIGN KEY (id_fornecedor) REFERENCES Fornecedores(id_fornecedor)
);
GO

CREATE TABLE ItensPedido (
    id_item INT IDENTITY(1,1) PRIMARY KEY,
    id_pedido INT,
    id_produto INT,
    quantidade INT CHECK (quantidade > 0),
    valor_unitario DECIMAL(10,2),
    FOREIGN KEY (id_pedido) REFERENCES PedidosCompra(id_pedido),
    FOREIGN KEY (id_produto) REFERENCES Produtos(id_produto)
);
GO

INSERT INTO Fornecedores (razao_social, cnpj, email, telefone) VALUES 
('Distribuidora Tech Ltda', '11.111.111/0001-11', 'contato@tech.com', '1111-1111'),
('Atacad�o de Bebidas', '22.222.222/0001-22', 'vendas@atacadao.com', '2222-2222'),
('M�veis Office S/A', '33.333.333/0001-33', 'comercial@office.com', '3333-3333');

INSERT INTO Categorias (nome_categoria) VALUES 
('Eletr�nicos'),
('Bebidas'),
('M�veis'),
('Acess�rios');

INSERT INTO Funcionarios (nome, cpf, email) VALUES 
('Carlos Souza', '111.111.111-11', 'carlos@empresa.com'),
('Mariana Lima', '222.222.222-22', 'mariana@empresa.com'),
('Roberto Alves', '333.333.333-33', 'roberto@empresa.com');

INSERT INTO Produtos (nome_produto, codigo_barras, preco, quantidade_estoque, id_categoria, id_fornecedor) VALUES 
('Teclado Sem Fio', '78901', 150.00, 20, 1, 1),
('Mouse Gamer', '78902', 90.00, 35, 1, 1),
('Monitor 24 Pol', '78903', 850.00, 10, 1, 1),
('Suco de Uva 1L', '78904', 12.50, 100, 2, 2),
('Refrigerante Lata', '78905', 5.00, 200, 2, 2),
('Cadeira Ergon�mica', '78906', 650.00, 5, 3, 3),
('Mesa de Escrit�rio', '78907', 450.00, 8, 3, 3),
('Suporte para Monitor', '78908', 75.00, 15, 4, 1);

INSERT INTO Movimentacoes (id_produto, id_funcionario, tipo_movimentacao, quantidade) VALUES 
(1, 1, 'ENTRADA', 10),
(1, 2, 'SAIDA', 2),
(2, 1, 'ENTRADA', 15),
(3, 3, 'ENTRADA', 5),
(4, 2, 'SAIDA', 10),
(5, 2, 'SAIDA', 50),
(6, 1, 'ENTRADA', 3),
(7, 3, 'ENTRADA', 2),
(8, 2, 'SAIDA', 5),
(2, 3, 'SAIDA', 4);
GO

SELECT * FROM Fornecedores;
SELECT * FROM Categorias;
SELECT * FROM Funcionarios;
SELECT * FROM Produtos;
SELECT * FROM Movimentacoes;

Alter Table Produtos
add produto_vendido INT;

EXEC sp_rename 'Produtos.produto_vendido', 'vendido', 'COLUMN';

		Alter table Produtos
       Alter Column Vendido varchar (10);