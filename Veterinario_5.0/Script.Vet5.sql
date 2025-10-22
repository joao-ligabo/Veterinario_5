CREATE DATABASE FocinhoBicoVet5;
USE FocinhoBicoVet5;

-- Tabela Tutor
CREATE TABLE Tutor (
    idTutor INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(150) NOT NULL,
    cpf VARCHAR(20),
    telefone VARCHAR(30),
    endereco VARCHAR(200),
    email VARCHAR(200)
);

-- Tabela Animal
CREATE TABLE Animal (
    idAnimal INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(200) NOT NULL,
    data_nascimento DATETIME,
    especie VARCHAR(45),
    raca VARCHAR(45),
    sexo VARCHAR(45),
    Tutor_idTutor INT,
    FOREIGN KEY (Tutor_idTutor) REFERENCES Tutor(idTutor)
);

-- Tabela Veterinário
CREATE TABLE Veterinario (
    idVeterinario INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(200) NOT NULL,
    CRMV VARCHAR(45),
    telefone VARCHAR(45),
    status ENUM('Ativo', 'Inativo') DEFAULT 'Ativo'
);

-- Tabela Consulta
CREATE TABLE Consulta (
    idConsulta INT PRIMARY KEY AUTO_INCREMENT,
    data DATETIME,
    diagnostico VARCHAR(45),
    observacao VARCHAR(45),
    Animal_idAnimal INT,
    Animal_Tutor_idTutor INT,
    Veterinario_idVeterinario INT,
    FOREIGN KEY (Animal_idAnimal) REFERENCES Animal(idAnimal),
    FOREIGN KEY (Animal_Tutor_idTutor) REFERENCES Tutor(idTutor),
    FOREIGN KEY (Veterinario_idVeterinario) REFERENCES Veterinario(idVeterinario)
);

-- Tabela AplicacaoVacina
CREATE TABLE AplicacaoVacina (
    idAplicacaoVacina INT PRIMARY KEY AUTO_INCREMENT,
    data_aplicacao DATETIME,
    dose_1_reforco VARCHAR(45),
    proxima_dose DATETIME,
    Animal_idAnimal INT,
    Animal_Tutor_idTutor INT,
    Veterinario_idVeterinario INT,
    Vacina_idVacina INT,
    FOREIGN KEY (Animal_idAnimal) REFERENCES Animal(idAnimal),
    FOREIGN KEY (Animal_Tutor_idTutor) REFERENCES Tutor(idTutor),
    FOREIGN KEY (Veterinario_idVeterinario) REFERENCES Veterinario(idVeterinario)
);

-- Tabela Vacina
CREATE TABLE Vacina (
    idVacina INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    intervalo_dias int,
    AplicacaoVacina_idAplicacaoVacina INT,
    FOREIGN KEY (AplicacaoVacina_idAplicacaoVacina) REFERENCES AplicacaoVacina(idAplicacaoVacina)
);

-- Tabela Agendamento
CREATE TABLE Agendamento (
    idAgendamento INT PRIMARY KEY AUTO_INCREMENT,
    data_hora DATETIME,
    status ENUM('pendente', 'confirmado', 'cancelado'),
    Animal_idAnimal INT,
    Animal_Tutor_idTutor INT,
    Veterinario_idVeterinario INT,
    FOREIGN KEY (Animal_idAnimal) REFERENCES Animal(idAnimal),
    FOREIGN KEY (Animal_Tutor_idTutor) REFERENCES Tutor(idTutor),
    FOREIGN KEY (Veterinario_idVeterinario) REFERENCES Veterinario(idVeterinario)
);

-- Tabela Prescricao
CREATE TABLE Prescricao (
    idPrescricao INT PRIMARY KEY AUTO_INCREMENT,
    medicamento VARCHAR(45),
    dosagem VARCHAR(45),
    instrucoes VARCHAR(200),
    Consulta_idConsulta INT,
    Consulta_Animal_idAnimal INT,
    Consulta_Animal_Tutor_idTutor INT,
    Consulta_Veterinario_idVeterinario INT,
    FOREIGN KEY (Consulta_idConsulta) REFERENCES Consulta(idConsulta),
    FOREIGN KEY (Consulta_Animal_idAnimal) REFERENCES Animal(idAnimal),
    FOREIGN KEY (Consulta_Animal_Tutor_idTutor) REFERENCES Tutor(idTutor),
    FOREIGN KEY (Consulta_Veterinario_idVeterinario) REFERENCES Veterinario(idVeterinario)
);

-- Tabela Especialidade
CREATE TABLE Especialidade (
    idEspecialidade INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45)
);

-- Tabela Procedimento
CREATE TABLE Procedimento (
    idProcedimento INT PRIMARY KEY AUTO_INCREMENT,
    tipo VARCHAR(200),
    descricao VARCHAR(45),
    valor VARCHAR(45),
    duracao_procedimento INT,
    Consulta_idConsulta INT,
    Consulta_Animal_idAnimal INT,
    Consulta_Animal_Tutor_idTutor INT,
    Consulta_Veterinario_idVeterinario INT,
    FOREIGN KEY (Consulta_idConsulta) REFERENCES Consulta(idConsulta),
    FOREIGN KEY (Consulta_Animal_idAnimal) REFERENCES Animal(idAnimal),
    FOREIGN KEY (Consulta_Animal_Tutor_idTutor) REFERENCES Tutor(idTutor),
    FOREIGN KEY (Consulta_Veterinario_idVeterinario) REFERENCES Veterinario(idVeterinario)
);

-- Tabela Exame
CREATE TABLE Exame (
    idExame INT PRIMARY KEY AUTO_INCREMENT,
    tipo VARCHAR(45),
    descricao VARCHAR(45),
    valor VARCHAR(45),
    Consulta_idConsulta INT,
    Consulta_Animal_idAnimal INT,
    Consulta_Animal_Tutor_idTutor INT,
    Consulta_Veterinario_idVeterinario INT,
    FOREIGN KEY (Consulta_idConsulta) REFERENCES Consulta(idConsulta),
    FOREIGN KEY (Consulta_Animal_idAnimal) REFERENCES Animal(idAnimal),
    FOREIGN KEY (Consulta_Animal_Tutor_idTutor) REFERENCES Tutor(idTutor),
    FOREIGN KEY (Consulta_Veterinario_idVeterinario) REFERENCES Veterinario(idVeterinario)
);

-- Tabela Fatura
CREATE TABLE Fatura (
    idFatura INT PRIMARY KEY AUTO_INCREMENT,
    data_emissao DATE,
    valor_total DECIMAL(10,2),
    Tutor_idTutor INT,
    FOREIGN KEY (Tutor_idTutor) REFERENCES Tutor(idTutor)
);

-- Tabela Pagamento
CREATE TABLE Pagamento (
    idPagamento INT PRIMARY KEY AUTO_INCREMENT,
    data_pagamento VARCHAR(45),
    valor DECIMAL(10,2),
    tipo ENUM('dinheiro','cartao','pix'),
    Fatura_idFatura INT,
    Fatura_Tutor_idTutor INT,
    FOREIGN KEY (Fatura_idFatura) REFERENCES Fatura(idFatura),
    FOREIGN KEY (Fatura_Tutor_idTutor) REFERENCES Tutor(idTutor)
);

-- TABELA TUTOR
INSERT INTO Tutor (nome, cpf, telefone, endereco, email) VALUES
('Carlos Pereira', '123.456.789-00', '(12) 98888-2233', 'Rua das Flores, 45', 'carlos.p@gmail.com'),
('Maria Souza', '987.654.321-00', '(12) 98777-1122', 'Av. Brasil, 101', 'maria.souza@gmail.com'),
('João Almeida', '111.222.333-44', '(12) 98666-3344', 'Rua João XXIII, 99', 'joao.almeida@hotmail.com'),
('Ana Ribeiro', '222.333.444-55', '(12) 98555-6677', 'Rua Bela Vista, 123', 'ana.rib@gmail.com'),
('Luiz Martins', '333.444.555-66', '(12) 98444-7788', 'Rua Rio Negro, 58', 'luiz.martins@gmail.com'),
('Patrícia Lima', '444.555.666-77', '(12) 98333-8899', 'Av. Central, 404', 'pat.lima@yahoo.com'),
('Bruno Oliveira', '555.666.777-88', '(12) 98222-7788', 'Rua dos Ipês, 10', 'bruno.oli@gmail.com'),
('Fernanda Costa', '666.777.888-99', '(12) 98111-5566', 'Rua da Praia, 12', 'fer.costa@gmail.com'),
('Ricardo Santos', '777.888.999-00', '(12) 98000-3344', 'Av. das Nações, 200', 'ricardo.s@gmail.com'),
('Juliana Farias', '888.999.000-11', '(12) 97988-4455', 'Rua Palmeiras, 85', 'juliana.f@gmail.com'),
('Gabriel Mendes', '999.000.111-22', '(12) 97877-2233', 'Rua São Paulo, 300', 'gabriel.m@gmail.com'),
('Camila Torres', '000.111.222-33', '(12) 97766-7788', 'Rua Esperança, 17', 'camila.t@gmail.com'),
('Eduardo Rocha', '111.333.555-77', '(12) 97655-8899', 'Rua Jardim América, 90', 'eduardo.r@gmail.com'),
('Tatiane Lopes', '222.444.666-88', '(12) 97544-9900', 'Av. Getúlio Vargas, 77', 'tatiane.l@gmail.com'),
('Felipe Araújo', '333.555.777-99', '(12) 97433-1100', 'Rua Morumbi, 25', 'felipe.a@gmail.com');


-- TABELA VETERINARIO
INSERT INTO Veterinario (nome, CRMV, telefone) VALUES
('Dr. Rafael Monteiro', 'SP12345', '(12) 98877-5566'),
('Dra. Lívia Castro', 'SP23456', '(12) 98766-4455'),
('Dr. Henrique Silva', 'SP34567', '(12) 98655-3344'),
('Dra. Paula Moura', 'SP45678', '(12) 98544-2233'),
('Dr. Rodrigo Nunes', 'SP56789', '(12) 98433-1122'),
('Dra. Beatriz Ramos', 'SP67890', '(12) 98322-0011'),
('Dr. André Tavares', 'SP78901', '(12) 98211-8899'),
('Dra. Helena Souza', 'SP89012', '(12) 98100-7788'),
('Dr. Gustavo Almeida', 'SP90123', '(12) 98099-6677'),
('Dra. Bianca Freitas', 'SP01234', '(12) 97988-5566'),
('Dr. Vitor Campos', 'SP13579', '(12) 97877-4455'),
('Dra. Marina Rocha', 'SP24680', '(12) 97766-3344'),
('Dr. Caio Luz', 'SP35791', '(12) 97655-2233'),
('Dra. Renata Torres', 'SP46802', '(12) 97544-1122'),
('Dr. Pedro Silva', 'SP57913', '(12) 97433-0011');


-- TABELA ANIMAL
INSERT INTO Animal (nome, data_nascimento, especie, raca, sexo, Tutor_idTutor) VALUES
('Rex', '2019-03-12', 'Cachorro', 'Labrador', 'Macho', 1),
('Mimi', '2020-07-25', 'Gato', 'Siamês', 'Fêmea', 2),
('Thor', '2018-11-05', 'Cachorro', 'Pastor Alemão', 'Macho', 3),
('Luna', '2021-02-14', 'Gato', 'Persa', 'Fêmea', 4),
('Bidu', '2017-09-30', 'Cachorro', 'Poodle', 'Macho', 5),
('Nina', '2020-04-22', 'Cachorro', 'Golden Retriever', 'Fêmea', 6),
('Tico', '2022-01-18', 'Pássaro', 'Calopsita', 'Macho', 7),
('Mel', '2019-08-09', 'Cachorro', 'Beagle', 'Fêmea', 8),
('Bob', '2016-05-27', 'Cachorro', 'Bulldog', 'Macho', 9),
('Frajola', '2021-06-03', 'Gato', 'Vira-lata', 'Macho', 10),
('Lili', '2020-10-19', 'Gato', 'Angorá', 'Fêmea', 11),
('Tobias', '2018-12-07', 'Cachorro', 'Husky Siberiano', 'Macho', 12),
('Amora', '2022-03-11', 'Gato', 'Maine Coon', 'Fêmea', 13),
('Spike', '2017-08-01', 'Cachorro', 'Rottweiler', 'Macho', 14),
('Dora', '2021-11-29', 'Cachorro', 'Shih Tzu', 'Fêmea', 15);

-- TABELA VACINA
INSERT INTO Vacina (nome, intervalo_dias) VALUES
('Antirrábica', '2025-01-01'),
('V10', '2025-02-01'),
('V4', '2025-03-01'),
('Leptospirose', '2025-04-01'),
('Gripe Canina', '2025-05-01'),
('Giárdia', '2025-06-01'),
('Panleucopenia', '2025-07-01'),
('Leucemia Felina', '2025-08-01'),
('Clamidiose', '2025-09-01'),
('Tríplice Felina', '2025-10-01'),
('Tosse dos Canis', '2025-11-01'),
('Corona Felina', '2025-12-01'),
('Raiva', '2026-01-01'),
('Hepatite Infecciosa', '2026-02-01'),
('Parvovirose', '2026-03-01');


-- TABELA CONSULTA
INSERT INTO Consulta (data, diagnostico, observacao, Animal_idAnimal, Animal_Tutor_idTutor, Veterinario_idVeterinario) VALUES
('2025-10-01 10:00:00', 'Otite', 'Receitou antibiótico', 1, 1, 1),
('2025-10-02 09:30:00', 'Virose felina', 'Receitou repouso', 2, 2, 2),
('2025-10-03 14:00:00', 'Vacinação anual', 'Animal saudável', 3, 3, 3),
('2025-10-04 15:00:00', 'Diarreia', 'Receitou dieta leve', 4, 4, 4),
('2025-10-05 08:30:00', 'Alergia', 'Aplicado antialérgico', 5, 5, 5),
('2025-10-06 10:15:00', 'Check-up', 'Sem alterações', 6, 6, 6),
('2025-10-07 11:00:00', 'Vacina raiva', 'Aplicado reforço', 7, 7, 7),
('2025-10-08 13:00:00', 'Otite', 'Repetiu antibiótico', 8, 8, 8),
('2025-10-09 09:45:00', 'Vômito', 'Mudança de ração', 9, 9, 9),
('2025-10-10 16:00:00', 'Vermifugação', 'Dose reforçada', 10, 10, 10),
('2025-10-11 08:00:00', 'Pulgas', 'Aplicado antipulgas', 11, 11, 11),
('2025-10-12 12:00:00', 'Consulta de rotina', 'Tudo certo', 12, 12, 12),
('2025-10-13 14:30:00', 'Gengivite', 'Tratamento dentário', 13, 13, 13),
('2025-10-14 15:30:00', 'Vacina', 'Reforço anual', 14, 14, 14),
('2025-10-15 17:00:00', 'Tosse', 'Receitou xarope', 15, 15, 15);


-- TABELA ESPECIALIDADE
INSERT INTO Especialidade (nome) VALUES
('Clínica Geral'),
('Cirurgia'),
('Dermatologia'),
('Oftalmologia'),
('Ortopedia'),
('Odontologia'),
('Cardiologia'),
('Anestesiologia'),
('Radiologia'),
('Neurologia'),
('Comportamental'),
('Nutrição Animal'),
('Patologia'),
('Oncologia'),
('Fisioterapia');


-- TABELA AGENDAMENTO
INSERT INTO Agendamento (data_hora, status, Animal_idAnimal, Animal_Tutor_idTutor, Veterinario_idVeterinario) VALUES
('2025-09-10 09:00:00', 'confirmado', 1, 1, 1),
('2025-09-11 10:00:00', 'pendente', 2, 2, 2),
('2025-09-12 11:00:00', 'cancelado', 3, 3, 3),
('2025-09-13 14:00:00', 'confirmado', 4, 4, 4),
('2025-09-14 15:00:00', 'confirmado', 5, 5, 5),
('2025-09-15 08:00:00', 'pendente', 6, 6, 6),
('2025-09-16 09:30:00', 'confirmado', 7, 7, 7),
('2025-09-17 10:30:00', 'confirmado', 8, 8, 8),
('2025-09-18 11:30:00', 'pendente', 9, 9, 9),
('2025-09-19 12:00:00', 'cancelado', 10, 10, 10),
('2025-09-20 14:30:00', 'confirmado', 11, 11, 11),
('2025-09-21 15:30:00', 'confirmado', 12, 12, 12),
('2025-09-22 16:30:00', 'pendente', 13, 13, 13),
('2025-09-23 17:00:00', 'cancelado', 14, 14, 14),
('2025-09-24 18:00:00', 'confirmado', 15, 15, 15);

-- TABELA APLICACAO_VACINA
INSERT INTO AplicacaoVacina (data_aplicacao, dose_1_reforco, proxima_dose, Animal_idAnimal, Animal_Tutor_idTutor, Veterinario_idVeterinario, Vacina_idVacina) VALUES
('2025-08-01 09:00:00', '1ª Dose', '2024-09-01 09:00:00', 1, 1, 1, 1),
('2025-08-02 10:00:00', '1ª Dose', '2024-09-02 10:00:00', 2, 2, 2, 2),
('2025-08-03 11:00:00', 'Reforço', '2024-09-03 11:00:00', 3, 3, 3, 3),
('2025-08-04 12:00:00', '1ª Dose', '2024-09-04 12:00:00', 4, 4, 4, 4),
('2025-08-05 13:00:00', 'Reforço', '2024-09-05 13:00:00', 5, 5, 5, 5),
('2025-08-06 14:00:00', '1ª Dose', '2024-09-06 14:00:00', 6, 6, 6, 6),
('2025-08-07 15:00:00', '1ª Dose', '2024-09-07 15:00:00', 7, 7, 7, 7),
('2025-08-08 16:00:00', 'Reforço', '2024-09-08 16:00:00', 8, 8, 8, 8),
('2025-08-09 17:00:00', '1ª Dose', '2024-09-09 17:00:00', 9, 9, 9, 9),
('2025-08-10 18:00:00', 'Reforço', '2024-09-10 18:00:00', 10, 10, 10, 10),
('2025-08-11 09:00:00', '1ª Dose', '2024-09-11 09:00:00', 11, 11, 11, 11),
('2025-08-12 10:00:00', 'Reforço', '2024-09-12 10:00:00', 12, 12, 12, 12),
('2025-08-13 11:00:00', '1ª Dose', '2024-09-13 11:00:00', 13, 13, 13, 13),
('2025-08-14 12:00:00', '1ª Dose', '2024-09-14 12:00:00', 14, 14, 14, 14),
('2025-08-15 13:00:00', 'Reforço', '2024-09-15 13:00:00', 15, 15, 15, 15);


-- TABELA PRESCRICAO
INSERT INTO Prescricao (medicamento, dosagem, instrucoes, Consulta_idConsulta, Consulta_Animal_idAnimal, Consulta_Animal_Tutor_idTutor, Consulta_Veterinario_idVeterinario) VALUES
('Amoxicilina', '1 comprimido/dia', 'Durante 7 dias', 1, 1, 1, 1),
('Dipirona', '5 gotas', 'De 8 em 8 horas', 2, 2, 2, 2),
('Antibiótico X', '1 ml', 'Aplicar IM', 3, 3, 3, 3),
('Omeprazol Pet', '1 cápsula', 'Antes da refeição', 4, 4, 4, 4),
('Prednisona', '1/2 comprimido', 'Durante 3 dias', 5, 5, 5, 5),
('Ração Gastro', '-', 'Substituir dieta', 6, 6, 6, 6),
('Vermífugo', '-', 'Aplicar reforço em 15 dias', 7, 7, 7, 7),
('Antialérgico', '-', '1 dose/dia', 8, 8, 8, 8),
('Xarope Canino', '2ml', 'De 12 em 12 horas', 9, 9, 9, 9),
('Colírio', '2 gotas', 'De 6 em 6 horas', 10, 10, 10, 10),
('Pomada', '-', 'Aplicar na lesão', 11, 11, 11, 11),
('Suplemento', '5ml', 'De 12 em 12 horas', 12, 12, 12, 12),
('Antipulgas', '-', 'Aplicar na pele', 13, 13, 13, 13),
('Vitaminas', '1 cápsula', 'Diária', 14, 14, 14, 14),
('Calmante', '2 gotas', 'Antes de dormir', 15, 15, 15, 15);

-- TABELA PROCEDIMENTO
INSERT INTO Procedimento (tipo, descricao, valor, duracao_procedimento, Consulta_idConsulta, Consulta_Animal_idAnimal, Consulta_Animal_Tutor_idTutor, Consulta_Veterinario_idVeterinario)
VALUES
('Consulta de Rotina', 'Avaliação geral do animal', '150.00', '30', 1, 1, 1, 1),
('Vacinação Antirrábica', 'Vacina contra raiva', '90.00', '20', 2, 2, 1, 1),
('Banho e Tosa Completa', 'Higiene e estética', '120.00', '90', 3, 3, 2, 2),
('Aplicação de Vermífugo', 'Eliminação de parasitas', '60.00', '15 ', 4, 4, 2, 2),
('Exame de Sangue', 'Hemograma completo', '180.00', '40', 5, 5, 3, 3),
('Ultrassom Abdominal', 'Exame de imagem', '250.00', '60', 6, 6, 3, 3),
('Cirurgia de Castração', 'Esterilização do animal', '400.00', '150', 7, 7, 4, 4),
('Limpeza Dental', 'Remoção de tártaro', '220.00', '70', 8, 8, 4, 4),
('Vacinação Polivalente', 'Vacina múltipla (V8 ou V10)', '130.00', '25', 9, 9, 5, 5),
('Curativo Simples', 'Pequena ferida superficial', '70.00', '20', 10, 10, 5, 5),
('Consulta de Rotina', 'Atendimento simples', '150.00', '30', 11, 11, 6, 6),
('Exame de Raio-X', 'Imagem radiográfica', '210.00', '45', 12, 12, 6, 6),
('Retorno Pós-Cirúrgico', 'Acompanhamento do pós-operatório', '100.00', '30', 13, 13, 7, 7),
('Coleta de Urina', 'Exame urinário', '80.00', '15', 14, 14, 7, 7),
('Consulta de Rotina', 'Avaliação dos dentes', '95.00', '25', 15, 15, 8, 8);

-- TABELA EXAME
INSERT INTO Exame (tipo, descricao, valor, Consulta_idConsulta, Consulta_Animal_idAnimal, Consulta_Animal_Tutor_idTutor, Consulta_Veterinario_idVeterinario)
VALUES
('Hemograma Completo', 'Análise de sangue geral', '120.00', 1, 1, 1, 2),
('Raio-X', 'Imagem de tórax', '200.00', 2, 3, 2, 1),
('Ultrassonografia', 'Avaliação abdominal', '250.00', 3, 4, 3, 5),
('Exame de Urina', 'Análise urinária completa', '90.00', 4, 2, 1, 4),
('Exame de Fezes', 'Detecção de parasitas', '80.00', 5, 6, 4, 3),
('Eletrocardiograma', 'Avaliação cardíaca', '180.00', 6, 7, 5, 2),
('Testes Alérgicos', 'Identificação de alergias', '300.00', 7, 8, 6, 1),
('Exame de Glicose', 'Nível de açúcar no sangue', '70.00', 8, 5, 7, 3),
('Exame Oftalmológico', 'Avaliação dos olhos', '150.00', 9, 9, 8, 4),
('Biópsia', 'Análise de tecido', '400.00', 10, 10, 9, 5),
('Cultura Bacteriana', 'Identificação de bactérias', '230.00', 2, 1, 10, 2),
('Exame Dermatológico', 'Avaliação da pele', '160.00', 3, 4, 8, 1),
('Teste de FIV/FELV', 'Doenças virais felinas', '140.00', 5, 6, 7, 4),
('Exame Hormonal', 'Dosagem hormonal', '260.00', 7, 8, 6, 5),
('Citologia', 'Análise celular', '190.00', 9, 9, 5, 3);

-- TABELA FATURA
INSERT INTO Fatura (data_emissao, valor_total, Tutor_idTutor) VALUES
('2025-10-01', 450.00, 1),
('2025-10-02', 320.50, 2),
('2025-10-03', 280.75, 3),
('2025-10-04', 500.00, 4),
('2025-10-05', 150.00, 5),
('2025-10-06', 620.90, 6),
('2025-10-07', 410.30, 7),
('2025-10-08', 330.00, 8),
('2025-10-09', 290.50, 9),
('2025-10-10', 470.75, 10),
('2025-10-11', 360.20, 1),
('2025-10-12', 540.00, 2),
('2025-10-13', 310.60, 3),
('2025-10-14', 400.40, 4),
('2025-10-15', 250.80, 5);

-- TABELA PAGAMENTO
-- TABELA PAGAMENTO COM VALORES IGUAIS ÀS FATURAS
INSERT INTO Pagamento (data_pagamento, valor, tipo, Fatura_idFatura, Fatura_Tutor_idTutor) VALUES
('2025-10-02', 450.00, 'dinheiro', 1, 1),
('2025-10-03', 320.50, 'cartao', 2, 2),
('2025-10-04', 280.75, 'pix', 3, 3),
('2025-10-05', 500.00, 'dinheiro', 4, 4),
('2025-10-06', 150.00, 'cartao', 5, 5),
('2025-10-07', 620.90, 'pix', 6, 6),
('2025-10-08', 410.30, 'dinheiro', 7, 7),
('2025-10-09', 330.00, 'cartao', 8, 8),
('2025-10-10', 290.50, 'pix', 9, 9),
('2025-10-11', 470.75, 'dinheiro', 10, 10),
('2025-10-12', 360.20, 'cartao', 11, 1),
('2025-10-13', 540.00, 'pix', 12, 2),
('2025-10-14', 310.60, 'dinheiro', 13, 3),
('2025-10-15', 400.40, 'cartao', 14, 4),
('2025-10-16', 250.80, 'pix', 15, 5);

-- VALOR TOTAL DAS FATURAS 
SELECT SUM(valor_total) AS 'Valor_total_da_Fatura' FROM Fatura;

-- SOMA DO PAGAMENTO DOS TUTORES
SELECT SUM(valor) AS 'Pagamento_dos_Tutores' FROM Pagamento;

-- TOTAL DE CUSTOS APLICADOS EM PROCEDIMENTOS
SELECT SUM(valor) AS 'consulta_procedimento' FROM Procedimento;

-- CUSTO TOTAL POR TIPO DE PROCEDIMENTO
SELECT tipo AS 'Procedimento', SUM(valor) AS 'Valor_Procedimento' FROM Procedimento GROUP BY tipo;

-- VALOR PAGO / FORMA DE PAGAMENTO
SELECT tipo AS 'Tipo_Pagamento' , SUM(valor) AS 'Valor_Pagamento' FROM Pagamento GROUP BY tipo;

-- MEDIA DOS PROCEDIMENTOS CADASTRADOS (Não consegui "TRUNCAR" o valor)
SELECT AVG(TRUNCATE(duracao_procedimento, 0)) AS 'Duração Média (min)' FROM Procedimento;

-- MEDIA DE IDADE DOS ANIMAIS
SELECT AVG(TIMESTAMPDIFF(YEAR, data_nascimento, CURDATE())) AS 'Média de Idade (anos)' FROM Animal;

-- VALOR MEDIO DAS FATURAS EMITIDAS
SELECT AVG(valor_total) AS 'Valor Médio das Faturas' FROM Fatura;

-- MEDIA DO CUSTO APLICADO POR PROCEDIMENTO
SELECT AVG(valor) AS 'Média de Custo por Consulta' FROM Procedimento;

-- MEDIA DE VALOR PAGO PARA CADA TIPO DE FORMA DE PAGAMENTO
SELECT tipo, AVG(valor) AS 'Média de Valor Pago' FROM Pagamento GROUP BY tipo;

-- QUANTIDADE DE TUTORES
SELECT COUNT(*) AS 'Total de Tutores' FROM Tutor;

-- NUMERO DE ANIMAIS CADASTRAOS POR ESPÉCIES
SELECT especie, COUNT(*) AS 'Total de Animais' FROM Animal GROUP BY especie;

-- TOTAL DE VETERINARIOS ATIVOS
SELECT COUNT(*) AS 'Total de Veterinários Ativos' FROM Veterinario WHERE status = 'Ativo';

-- NUMERO TOTAL DE CONSULTAS REALIZADAS
SELECT COUNT(*) AS 'Total de Consultas' FROM Consulta;

-- NUMERO DE VACINAS APLICADO POR VETERINARIO
SELECT Veterinario_idVeterinario AS 'ID do Veterinário', COUNT(*) AS 'Vacinas Aplicadas' FROM AplicacaoVacina GROUP BY Veterinario_idVeterinario;


-- MAIOR VALOR DA FATURA REGISTRADO
SELECT MAX(valor_total) AS 'Maior Valor de Fatura' FROM Fatura;

-- MENOR VALOR DE PAGAMENTO FEITO
SELECT MIN(valor) AS 'Menor Valor de Pagamento' FROM Pagamento;

-- ANIMAL MAIS NOVO E O MAIS VELHO
SELECT nome AS 'Animal Mais Velho', data_nascimento FROM Animal WHERE data_nascimento = (SELECT MIN(data_nascimento) FROM Animal) UNION SELECT nome AS 'Animal Mais Novo', data_nascimento FROM Animal WHERE data_nascimento = (SELECT MAX(data_nascimento) FROM Animal);

-- PROCEDIMENTO MAIS CARO E MAIS BARATO
SELECT tipo AS 'Procedimento',  valor AS 'Valor' FROM Procedimento WHERE valor = (SELECT MAX(valor) FROM Procedimento) UNION SELECT tipo, valor FROM Procedimento WHERE valor = (SELECT MIN(valor) FROM Procedimento);

-- DATA DA CONSULTA MAIS ANTIGA E MAIS RECENTE
SELECT MIN(data) AS 'Consulta Mais Antiga', MAX(data) AS 'Consulta Mais Recente' FROM Consulta;

-- DESAFIO FINAL
SELECT COUNT(f.idFatura) AS 'Total de Faturas', ROUND(AVG(f.valor_total), 2) AS 'Média dos Valores (R$)', MAX(f.valor_total) AS 'Maior Valor de Fatura (R$)', MIN(f.valor_total) AS 'Menor Valor de Fatura (R$)',
(SELECT COUNT(p.idPagamento) FROM Pagamento p) AS 'Total de Pagamentos' FROM Fatura f;
