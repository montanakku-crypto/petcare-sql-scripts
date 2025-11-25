-- 02_inserts.sql
-- Sample INSERT statements to populate the database

BEGIN;

-- Tutors
INSERT INTO TUTOR (nome, telefone, endereco) VALUES
('Mariana Silva', '11998877665', 'Rua das Flores, 123'),
('João Pereira', '11997766554', 'Av. Brasil, 456'),
('Ana Costa', '11995544332', 'Praça Central, 10');

-- Veterinarians
INSERT INTO VETERINARIO (nome, crmv, especialidade) VALUES
('Dr. Carlos Souza', 'SP-12345', 'Clínico Geral'),
('Dra. Paula Mendes', 'SP-67890', 'Cirurgia');

-- Pets
INSERT INTO PET (nome, especie, raca, idade, id_tutor) VALUES
('Toby', 'Canina', 'Labrador', 5, 1),
('Mimi', 'Felina', 'Siames', 3, 2),
('Bolt', 'Canina', 'Poodle', 2, 1),
('Luna', 'Felina', 'SRD', 4, 3);

-- Atendimentos
INSERT INTO ATENDIMENTO (data, horario, id_pet, id_vet, descricao) VALUES
('2025-11-01', '09:00', 1, 1, 'Consulta de rotina — vacinação e controle de peso'),
('2025-11-05', '14:30', 2, 2, 'Suspeita de otite; exame solicitado'),
('2025-11-10', '11:00', 3, 1, 'Castracao - pré-op e agendamento'),
('2025-11-15', '10:00', 4, 2, 'Curativo e acompanhamento');

-- Exames
INSERT INTO EXAME (tipo, resultado, id_atend) VALUES
('Hemograma', 'Resultados dentro da normalidade', 1),
('Cultura de ouvido', 'Crescimento de bactéria X', 2);

-- Vacinas
INSERT INTO VACINA (tipo, data_aplic, id_atend) VALUES
('Raiva', '2025-11-01', 1),
('V8', '2025-11-15', 4);

-- Procedimentos
INSERT INTO PROCEDIMENTO (tipo, descricao, id_atend) VALUES
('Cirurgia', 'Castracao realizada com sucesso', 3),
('Curativo', 'Troca de curativo e orientação', 4);

COMMIT;
