CREATE DATABASE petshop_db;
USE petshop_db;

CREATE TABLE cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    cpf VARCHAR(11) NOT NULL UNIQUE,
    telefone VARCHAR(11) NOT NULL,
    email VARCHAR(120) NOT NULL
);

CREATE TABLE pet (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT,
    nome VARCHAR(120) NOT NULL,
    especie ENUM('gato', 'cachorro', 'peixe', 'passaro', 'hamester') NOT NULL,
    porte ENUM('pequeno', 'medio', 'grande') NOT NULL,
    nascimento DATE NOT NULL,
    CONSTRAINT fk_cliente_pet FOREIGN KEY (cliente_id) REFERENCES cliente(id)
);

CREATE TABLE servico (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL UNIQUE,
    preco DECIMAL(10,2) NOT NULL (preco >= 0),
    duracao_min INT NOT NULL (duracao_min > 0)
);

CREATE TABLE agendamento (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pet_id INT,
    servico_id INT,
    data_hora DATE TIME NOT NULL,
    status ENUM('agendado', 'concluido', 'cancelado'),
    observacoes VARCHAR(255),
    CONSTRAINT fk_agendamento_pet FOREIGN KEY (pet_id) REFERENCES pet(id),
    CONSTRAINT fk_agendamento_servico FOREIGN KEY (servico_id) REFERENCES servico(id)
);

INSERT INTO cliente (nome, cpf, telefone, email) VALUES
    ('João Silva', '12345678901', '11999999999', 'joao@email.com'),
    ('Maria Oliveira', '98765432100', '11988888888', 'maria@email.com'),
    ('Pedro Santos', '11122233344', '11977777777', 'pedro@email.com');

INSERT INTO pet (cliente_id, nome, especie, porte, nascimento) VALUES
    (1, 'Rex', 'cachorro', 'grande', '2018-05-10'),
    (2, 'Mimi', 'gato', 'pequeno', '2020-09-15'),
    (3, 'Loro', 'ave', 'pequeno', '2019-03-02');

INSERT INTO servico (nome, preco, duracao_min) VALUES
    ('Banho', 50.00, 30),
    ('Tosa', 70.00, 45),
    ('Vacina', 120.00, 20);

INSERT INTO agendamento (pet_id, servico_id, data_hora, status, observacoes) VALUES
    (1, 1, '2025-09-05 10:00:00', 'agendado', 'Banho simples'),
    (2, 2, '2025-09-06 14:00:00', 'agendado', 'Tosa higiênica'),
    (3, 3, '2025-09-07 09:30:00', 'agendado', 'Vacina anual');
