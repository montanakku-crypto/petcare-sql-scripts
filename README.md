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

## Observações
- Os scripts foram escritos para PostgreSQL. Pequenas adaptações são necessárias para MySQL (ex.: `SERIAL` -> `INT AUTO_INCREMENT`).
- Os `DELETE` devem ser usados com cautela; o script inclui exemplos e placeholders a ajustar para o seu caso real.
- Se quiser, eu posso gerar também:
  - versão para MySQL,
  - um arquivo `.sql` único com tudo,
  - instruções para criar um repositório GitHub e comandos `git` para enviar os arquivos.

## Arquivo de referência (modelo usado nos trabalhos):
`/mnt/data/Modelagem de Banco de Dados - Experiencia Pratica 3 - Documento Modelo.docx`

