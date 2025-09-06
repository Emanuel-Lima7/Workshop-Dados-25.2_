CREATE DATABASE DESAFIO;
USE DESAFIO;

CREATE TABLE Clientes (
    cliente_id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    cidade VARCHAR(50),
    data_cadastro DATE
);

CREATE TABLE Pedidos (
    pedido_id INT PRIMARY KEY AUTO_INCREMENT,
    cliente_id INT,
    data_pedido DATE NOT NULL,
    status_pedido VARCHAR(30),
    valor_total DECIMAL(10, 2),
    FOREIGN KEY (cliente_id) REFERENCES Clientes(cliente_id)
);

INSERT INTO Clientes (nome, email, cidade, data_cadastro) VALUES
('João Silva', 'joao.silva@email.com', 'São Paulo', '2025-01-15'),
('Maria Oliveira', 'maria.o@email.com', 'Rio de Janeiro', '2025-02-20'),
('Carlos Pereira', 'carlos.p@email.com', 'Belo Horizonte', '2025-03-05'),
('Ana Costa', 'ana.costa@email.com', 'São Paulo', '2025-03-10'),
('Pedro Martins', 'pedro.m@email.com', 'Salvador', '2025-04-22'),
('Juliana Santos', 'juliana.s@email.com', 'Rio de Janeiro', '2025-05-30'),
('Lucas Souza', 'lucas.souza@email.com', 'Curitiba', '2025-06-11'),
('Beatriz Lima', 'beatriz.l@email.com', 'São Paulo', '2025-07-01'),
('Marcos Rocha', 'marcos.r@email.com', 'Recife', '2025-08-19'),
('Fernanda Alves', 'fernanda.a@email.com', 'Belo Horizonte', '2025-09-05');

INSERT INTO Pedidos (cliente_id, data_pedido, status_pedido, valor_total) VALUES
(1, '2025-01-20', 'Entregue', 150.75),
(2, '2025-02-25', 'Enviado', 299.99),
(1, '2025-03-10', 'Entregue', 89.50),
(4, '2025-03-15', 'Processando', 500.00),
(3, '2025-04-01', 'Entregue', 120.00),
(6, '2025-06-05', 'Enviado', 75.25),
(8, '2025-07-10', 'Cancelado', 210.40),
(5, '2025-08-01', 'Entregue', 345.60),
(2, '2025-08-15', 'Processando', 99.90),
(1, '2025-09-06', 'Enviado', 180.00);

UPDATE Clientes SET cidade = 'Fortaleza' WHERE cliente_id = 5;

SELECT * FROM Clientes WHERE cidade = 'São Paulo';

SELECT SUM(valor_total) AS 'Soma_Total_Pedidos', AVG(valor_total) AS 'Media_Valor_Pedidos', COUNT(pedido_id) AS 'Quantidade_Total_Pedidos' FROM Pedidos;

SELECT cliente_id, COUNT(pedido_id) AS 'Numero_de_Pedidos' FROM Pedidos GROUP BY cliente_id ORDER BY Numero_de_Pedidos DESC;

SELECT status_pedido, COUNT(pedido_id) AS 'Quantidade_por_Status' FROM Pedidos GROUP BY status_pedido;

SELECT
    C.nome,
    C.email,
    P.pedido_id,
    P.data_pedido,
    P.valor_total,
    P.status_pedido
FROM Clientes AS C
INNER JOIN Pedidos AS P ON C.cliente_id = P.cliente_id;