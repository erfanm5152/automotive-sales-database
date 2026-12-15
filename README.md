# Automotive Sales Database

PostgreSQL coursework for a car and spare-parts sales network. A car belongs to a model; `pieces_model` links models to parts and records the quantity used. The supply table links a part to its producer and records stock and supply dates. Car and part orders both link back to a customer, while customer and producer records use the same address table.

## Schema

![Ten-table PostgreSQL schema showing the order, model, and supply relationships](docs/schema.png)

The diagram follows the foreign keys in [the schema script](sql/phase-2.sql). An arrow points from the table that holds a foreign key to the table it references. In this design each car has at most one car order because `car_orders.id_car` is also the primary key, while part orders have their own order IDs and quantities.

## Set up a local example

Run the first command from a role allowed to create databases. Phase 2 creates `irankhodro` and switches the current psql session to that database before creating the tables.

```powershell
psql -U postgres -d postgres -v ON_ERROR_STOP=1 -f sql/phase-2.sql
psql -U postgres -d irankhodro -v ON_ERROR_STOP=1 -f sql/phase-3.sql
psql -U postgres -d irankhodro -v ON_ERROR_STOP=1 -f sql/phase-5.sql
```

Phase 3 loads the coursework data. Phase 5 creates views for supplier inventory, customer orders and car models and then runs example queries. To inspect the order view afterward:

```sql
SELECT *
FROM customer_orders
LIMIT 10;
```

| Phases | What to inspect |
| --- | --- |
| [2](sql/phase-2.sql)–[3](sql/phase-3.sql) | Table definitions, foreign keys and seed rows |
| [4](sql/phase-4.sql)–[5](sql/phase-5.sql) | An address-cleanup trigger and views for inventory, orders and car models |
| [6](sql/phase-6.sql)–[8](sql/phase-8.sql) | Data mutations, reporting queries and indexes on supply dates, inventory, phone numbers and brands |
| [9](sql/phase-9.sql)–[10](sql/phase-10.sql) | A read-only demo role and routines that maintain a brand table |

Several scripts contain example mutations. Use a disposable development database when exploring them. Phase 9 expects the local psql variable `portfolio_reader_password` for the read-only demonstration role.
