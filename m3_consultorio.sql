-- ALUNOS:
-- Inácio Radin Rigatti
-- Nilson Hoffmann Neto

-- QUESTÃO 1 
CREATE DATABASE consultorio;
USE consultorio;

CREATE TABLE Especialidade (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE Medico (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    celular VARCHAR(15),
    id_especialidade INT NOT NULL,
    FOREIGN KEY (id_especialidade) REFERENCES Especialidade(id)
);

CREATE TABLE Paciente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    celular VARCHAR(15)
);

CREATE TABLE Consulta (
    id INT AUTO_INCREMENT PRIMARY KEY,
    data_hora_inicio DATETIME NOT NULL,
    data_hora_fim DATETIME NOT NULL,
    id_medico INT NOT NULL,
    id_paciente INT NOT NULL,
    FOREIGN KEY (id_medico) REFERENCES Medico(id),
    FOREIGN KEY (id_paciente) REFERENCES Paciente(id)
);

-- QUESTÃO 2 

-- QUESTÃO 2.1 
INSERT INTO Especialidade (nome) VALUES 
('Cardiologia'),
('Oftalmologia'),
('Pediatria');

-- QUESTÃO 2.2
INSERT INTO Medico (nome, celular, id_especialidade) VALUES
('Beatriz', '(47) 99123-4567', 1),
('José', '(47) 99234-5678', 3),
('Ana', '(47) 99345-6789', 1),
('Gustavo', '(47) 99456-7890', 2),
('Paulo', '(47) 99567-8901', 1),
('Carlos', '(47) 99678-9012', 3);

-- QUESTÃO 2.3 
INSERT INTO Paciente (nome, celular) VALUES
('Marina', '(47) 99111-1111'),
('Marcos', '(47) 99222-2222'),
('Maicon', '(47) 99333-3333'),
('Roberta', '(47) 99444-4444'),
('Joaquim', '(47) 99555-5555'),
('Bianca', '(47) 99666-6666'),
('Pedro', '(47) 99777-7777');

-- QUESTÃO 2.4 

-- QUESTÃO 2.4.a
INSERT INTO Consulta (data_hora_inicio, data_hora_fim, id_medico, id_paciente) VALUES
('2024-12-08 10:00:00', '2024-12-08 11:30:00', 1, 4),
('2024-12-08 11:30:00', '2024-12-08 12:00:00', 1, 5),
('2024-12-08 13:30:00', '2024-12-08 14:30:00', 1, 6);

-- QUESTÃO 2.4.a 
INSERT INTO Consulta (data_hora_inicio, data_hora_fim, id_medico, id_paciente) VALUES
('2024-12-08 08:00:00', '2024-12-08 10:00:00', 2, 2),
('2024-12-08 10:00:00', '2024-12-08 11:00:00', 2, 3),
('2024-12-08 11:00:00', '2024-12-08 12:00:00', 2, 1);

-- QUESTÃO 2.4.b 
INSERT INTO Consulta (data_hora_inicio, data_hora_fim, id_medico, id_paciente) VALUES
('2024-12-09 08:30:00', '2024-12-09 09:00:00', 5, 7);

-- QUESTÃO 2.4.b 
INSERT INTO Consulta (data_hora_inicio, data_hora_fim, id_medico, id_paciente) VALUES
('2024-12-09 09:00:00', '2024-12-09 10:00:00', 4, 7),
('2024-12-09 11:00:00', '2024-12-09 12:00:00', 4, 5),
('2024-12-09 13:30:00', '2024-12-09 14:30:00', 4, 6),
('2024-12-09 14:30:00', '2024-12-09 15:00:00', 4, 2);

-- QUESTÃO 3 

UPDATE Paciente SET celular = '(47) 99888-8888' WHERE nome = 'Bianca';
UPDATE Paciente SET celular = '(47) 99999-9999' WHERE nome = 'Marcos';

-- QUESTÃO 4 

DELETE FROM Consulta 
WHERE id_medico = 1 
  AND id_paciente = 6 
  AND DATE(data_hora_inicio) = '2024-12-08';

-- QUESTÃO 6.1
SELECT 
    m.nome,
    COUNT(c.id) AS quantidade_consultas
FROM Medico m
LEFT JOIN Consulta c ON m.id = c.id_medico
GROUP BY m.id, m.nome
ORDER BY m.nome;

-- QUESTÃO 6.2
SELECT 
    e.nome AS especialidade,
    COUNT(c.id) AS quantidade_consultas
FROM Especialidade e
INNER JOIN Medico m ON e.id = m.id_especialidade
LEFT JOIN Consulta c ON m.id = c.id_medico
GROUP BY e.id, e.nome;

-- QUESTÃO 6.3
SELECT 
    DATE_FORMAT(data_hora_inicio, '%d/%m') AS dia_mes,
    MAX(TIMESTAMPDIFF(MINUTE, data_hora_inicio, data_hora_fim)) AS maior_duracao_minutos
FROM Consulta
GROUP BY DATE(data_hora_inicio);

-- QUESTÃO 6.4
SELECT 
    COUNT(c.id) AS quantidade,
    e.nome AS especialidade,
    m.nome AS medico
FROM Consulta c
INNER JOIN Medico m ON c.id_medico = m.id
INNER JOIN Especialidade e ON m.id_especialidade = e.id
GROUP BY m.id, m.nome, e.nome
ORDER BY quantidade DESC
LIMIT 1;

-- QUESTÃO 6.5
SELECT 
    c.data_hora_inicio,
    c.data_hora_fim,
    m.nome AS medico,
    p.nome AS paciente
FROM Consulta c
INNER JOIN Medico m ON c.id_medico = m.id
INNER JOIN Paciente p ON c.id_paciente = p.id
WHERE DATE(c.data_hora_inicio) = '2024-12-08'
ORDER BY c.data_hora_inicio;

-- QUESTÃO 6.6
SELECT 
    m.nome AS medico,
    p.nome AS paciente,
    c.data_hora_inicio,
    c.data_hora_fim,
    TIMESTAMPDIFF(MINUTE, c.data_hora_inicio, c.data_hora_fim) AS duracao_minutos
FROM Consulta c
INNER JOIN Medico m ON c.id_medico = m.id
INNER JOIN Paciente p ON c.id_paciente = p.id
WHERE DATE(c.data_hora_inicio) = '2024-12-09';

-- QUESTÃO 6.7
SELECT 
    c.data_hora_inicio,
    c.data_hora_fim,
    p.nome AS paciente,
    m.nome AS medico
FROM Consulta c
INNER JOIN Medico m ON c.id_medico = m.id
INNER JOIN Paciente p ON c.id_paciente = p.id
WHERE m.nome = 'Gustavo'
ORDER BY c.data_hora_inicio;

-- QUESTÃO 6.8
SELECT 
    m.nome AS medico,
    DATE(c.data_hora_inicio) AS data_consulta,
    COUNT(c.id) AS quantidade_consultas
FROM Consulta c
INNER JOIN Medico m ON c.id_medico = m.id
GROUP BY m.id, m.nome, DATE(c.data_hora_inicio)
ORDER BY m.nome, data_consulta;

-- QUESTÃO 6.9 
SELECT 
    c.*,
    m.nome AS medico,
    p.nome AS paciente
FROM Consulta c
INNER JOIN Medico m ON c.id_medico = m.id
INNER JOIN Paciente p ON c.id_paciente = p.id
WHERE TIME(c.data_hora_inicio) > '13:00:00';

-- QUESTÃO 6.10 
SELECT 
    p.nome AS paciente,
    DATE(c.data_hora_inicio) AS data,
    c.data_hora_inicio,
    c.data_hora_fim,
    m.nome AS medico
FROM Consulta c
INNER JOIN Paciente p ON c.id_paciente = p.id
INNER JOIN Medico m ON c.id_medico = m.id
WHERE p.nome = 'Pedro'
ORDER BY c.data_hora_inicio;

-- QUESTÃO 6.11
SELECT 
    nome,
    LENGTH(nome) AS total_caracteres
FROM Paciente;

-- QUESTÃO 6.12 
SELECT * FROM Medico WHERE nome LIKE 'P%';

-- QUESTÃO 6.13 
SELECT 
    CONCAT(m.nome, ' (', e.nome, ')') AS medico_especialidade
FROM Medico m
INNER JOIN Especialidade e ON m.id_especialidade = e.id;

-- QUESTÃO 6.14 
UPDATE Especialidade 
SET nome = 'Cardiologia' 
WHERE nome = 'Cardiologista';

-- QUESTÃO 15
ALTER TABLE Medico 
ADD COLUMN is_ativo BOOLEAN DEFAULT TRUE;

-- QUESTÃO 16 
ALTER TABLE Medico MODIFY COLUMN celular VARCHAR(25);
ALTER TABLE Paciente MODIFY COLUMN celular VARCHAR(25);

-- QUESTÃO 17 
ALTER TABLE Medico CHANGE COLUMN celular telefone VARCHAR(25);
ALTER TABLE Paciente CHANGE COLUMN celular telefone VARCHAR(25);

-- QUESTÃO 18 
ALTER TABLE Paciente ADD UNIQUE (telefone);

-- QUESTÃO 19 
ALTER TABLE Medico DROP COLUMN is_ativo;

-- QUESTÃO 20 
CREATE TABLE Medico_endereco (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cep VARCHAR(10),
    numero VARCHAR(10),
    complemento VARCHAR(100)
);

-- QUESTÃO 21 
ALTER TABLE Medico ADD COLUMN id_endereco INT;
ALTER TABLE Medico ADD FOREIGN KEY (id_endereco) REFERENCES Medico_endereco(id);

-- QUESTÃO 22 
ALTER TABLE Medico 
MODIFY COLUMN id_especialidade INT NOT NULL;

ALTER TABLE Medico_endereco 
MODIFY COLUMN cep VARCHAR(10) NOT NULL;

ALTER TABLE Medico_endereco 
MODIFY COLUMN numero VARCHAR(10) NOT NULL;
