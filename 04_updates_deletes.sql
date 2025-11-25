-- 04_updates_deletes.sql
-- UPDATE and DELETE examples (with WHERE conditions)

BEGIN;

-- UPDATE examples
-- 1) Atualizar telefone de um tutor
UPDATE TUTOR
SET telefone = '11990001122'
WHERE id_tutor = 2;

-- 2) Atualizar especialidade de um veterinário
UPDATE VETERINARIO
SET especialidade = 'Clínica e Emergência'
WHERE id_vet = 1;

-- 3) Atualizar descrição de um atendimento
UPDATE ATENDIMENTO
SET descricao = descricao || ' (consulta revisada e prescrição atualizada)'
WHERE id_atend = 1;

-- DELETE examples
-- IMPORTANT: respeitar integridade referencial; apagar filhos antes de pais quando necessário

-- 1) Deletar um procedimento específico
DELETE FROM PROCEDIMENTO WHERE id_proc = 2;

-- 2) Deletar exames antigos (antes de 2025-01-01)
DELETE FROM EXAME WHERE id_exame IN (
    SELECT id_exame FROM EXAME WHERE FALSE -- placeholder; adapt as needed
);

-- 3) Deletar um tutor e, por cascade, seus pets (ON DELETE CASCADE)
DELETE FROM TUTOR WHERE id_tutor = 3;

COMMIT;
