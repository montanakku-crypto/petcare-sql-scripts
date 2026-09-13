# PetCare - SQL Scripts for Database Project (Experiência Prática)

Conteúdo deste repositório:
- `01_create_tables.sql` : DDL para criação das tabelas (PostgreSQL).
- `02_inserts.sql` : Script com INSERTs para popular as tabelas com dados de exemplo.
- `03_selects.sql` : Consultas SELECT demonstrando JOINs, WHERE, ORDER BY, LIMIT, ILIKE.
- `04_updates_deletes.sql` : Exemplos de UPDATEs e DELETEs.

## Como executar (PostgreSQL / pgAdmin)
1. Crie um banco de dados (ex: `petcare_db`).
2. No pgAdmin ou psql, conecte-se ao banco e execute, na ordem:
   - `01_create_tables.sql`
   - `02_inserts.sql`
   - `03_selects.sql` (apenas para testar consultas)
   - `04_updates_deletes.sql` (editar condições conforme necessário)

Exemplo via psql:
```bash
psql -U seu_usuario -d petcare_db -f 01_create_tables.sql
psql -U seu_usuario -d petcare_db -f 02_inserts.sql
psql -U seu_usuario -d petcare_db -f 03_selects.sql
psql -U seu_usuario -d petcare_db -f 04_updates_deletes.sql
```


