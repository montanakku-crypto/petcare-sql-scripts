-- 03_selects.sql
-- Useful SELECT queries (uses JOIN, WHERE, ORDER BY, LIMIT)

-- 1) Listar tutores com seus pets (JOIN)
SELECT t.id_tutor, t.nome AS tutor, p.id_pet, p.nome AS pet, p.especie, p.raca
FROM TUTOR t
JOIN PET p ON p.id_tutor = t.id_tutor
ORDER BY t.nome, p.nome;

-- 2) Consultas agendadas por data (WHERE, ORDER BY)
SELECT a.id_atend, a.data, a.horario, p.nome AS pet, v.nome AS veterinario
FROM ATENDIMENTO a
JOIN PET p ON p.id_pet = a.id_pet
JOIN VETERINARIO v ON v.id_vet = a.id_vet
WHERE a.data >= CURRENT_DATE - INTERVAL '30 days'
ORDER BY a.data DESC, a.horario;

-- 3) Últimos 5 atendimentos registrados (LIMIT)
SELECT a.id_atend, a.data, p.nome AS pet, t.nome AS tutor
FROM ATENDIMENTO a
JOIN PET p ON p.id_pet = a.id_pet
JOIN TUTOR t ON t.id_tutor = p.id_tutor
ORDER BY a.data DESC
LIMIT 5;

-- 4) Exames com resultado que contenham 'bactéria' (WHERE ... LIKE)
SELECT e.id_exame, e.tipo, e.resultado, p.nome AS pet, a.data
FROM EXAME e
JOIN ATENDIMENTO a ON a.id_atend = e.id_atend
JOIN PET p ON p.id_pet = a.id_pet
WHERE e.resultado ILIKE '%bactéria%';

-- 5) Pets com vacinas aplicadas (INNER JOIN)
SELECT p.id_pet, p.nome, v.tipo, v.data_aplic
FROM PET p
JOIN ATENDIMENTO a ON a.id_pet = p.id_pet
JOIN VACINA v ON v.id_atend = a.id_atend
ORDER BY p.nome, v.data_aplic DESC;
