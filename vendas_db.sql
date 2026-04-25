DROP TABLE IF EXISTS vendas;
DROP TABLE IF EXISTS produtos;
DROP TABLE IF EXISTS clientes;


create table clientes (
	ID SERIAL PRIMARY KEY,
	nome VARCHAR(100),
	cidade VARCHAR(100)
);

CREATE TABLE produtos (
	ID SERIAL primary key,
	nome varchar(100),
	preco NUMERIC(10,2)
);

CREATE TABLE vendas (
	ID SERIAL PRIMARY KEY,
	cliente_id INT,
	produto_id INT,
	quantidade INT,
	data DATE,
	FOREIGN KEY(cliente_id) references clientes(id),
	FOREIGN KEY(produto_id) references produtos(id)
);


INSERT INTO clientes (nome, cidade) VALUES
('Gustavo', 'Orleans'),
('Ana', 'Criciuma'),
('Carlos', 'Florianopolis');

INSERT INTO produtos (nome, preco) VALUES
('Notebook', 4000),
('Mouse', 300),
('Teclado', 550);


INSERT INTO vendas (cliente_id, produto_id, quantidade, data) VALUES
(1,2,2,'2026-03-12'),
(2,2,1,'2026-03-16'),
(3,3,2,'2026-04-20');



SELECT p.nome, SUM(v.quantidade) AS total_vendido
FROM vendas v
JOIN produtos p ON v.produto_id = p.id
GROUP BY p.nome 
ORDER BY total_vendido DESC;


SELECT c.nome, SUM(v.quantidade) AS total
FROM vendas v
JOIN clientes c ON v.cliente_id = c.id
GROUP BY c.nome
ORDER BY total DESC;

SELECT DATE_TRUNC('month', data) as mes,
		SUM(quantidade) AS total_vendas
FROM vendas
GROUP BY mes
ORDER BY mes;










