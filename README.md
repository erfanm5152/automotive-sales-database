# Automotive Sales Database

PostgreSQL coursework for managing a car and spare-parts sales network. The nine SQL stages cover schema design, demonstration rows, triggers, views, queries, indexes, access control, and stored routines.

## Use a local PostgreSQL server

```powershell
psql -U postgres -d postgres -f sql/phase-2.sql
psql -U postgres -d irankhodro -f sql/phase-3.sql
```

The first script creates the `irankhodro` database. Inspect and run phases 4–8 and 10 against that database in numeric order. Several phases contain sample queries or data mutations because they are independent coursework stages. Run them on a local development database. Phase 9 creates the read-only demonstration role and reads its password through the psql variable `portfolio_reader_password`.

| Phases | Topics |
| --- | --- |
| 2–3 | Schema and example rows |
| 4–5 | Business rules and views |
| 6–8 | Data changes, queries, and indexes |
| 9–10 | Access control and stored routines |
