# Automotive Sales Database

PostgreSQL coursework for a car and spare-parts sales network. A car belongs to a model; `pieces_model` links models to parts and records the quantity used. The supply table links a part to its producer and records stock and supply dates. Car and part orders both link back to a customer, while customer and producer records use the same address table.

## Schema

![Ten-table PostgreSQL schema showing the order, model, and supply relationships](docs/schema.png)

The diagram follows the foreign keys in [the schema script](sql/phase-2.sql). An arrow points from the table that holds a foreign key to the table it references. In this design each car has at most one car order because `car_orders.id_car` is also the primary key, while part orders have their own order IDs and quantities.

## Problem and solution by phase

Design a relational database that can sell individual cars and parts while tracking their producers, model compatibility and stock. Use foreign keys to preserve those relationships, and use views, transactions, indexes and triggers for the later exercises.

| Phase | Problem | How the script addresses it |
| --- | --- | --- |
| [2](sql/phase-2.sql) | Define the domain and relationships | Creates the address, customer, producer, model, car, part, supply and order tables, with keys for the relationships. |
| [3](sql/phase-3.sql) | Populate linked examples | Inserts parent records before rows that reference them. |
| [4](sql/phase-4.sql) | Clean up an address on customer deletion | Shows an example deletion and creates a customer-delete trigger that uses the old row's address ID. |
| [5](sql/phase-5.sql) | Read combined business records | Defines views for supplier inventories, car and part orders, and car model and brand lookups. |
| [6](sql/phase-6.sql) | Keep the order and inventory changes together | Uses transaction examples that add an order and update car availability or part stock. |
| [7](sql/phase-7.sql) | Check sales constraints | Uses counts and grouped order rows to inspect how the sample orders meet the checks in the exercise. |
| [8](sql/phase-8.sql) | Support common lookups | Adds indexes on supply dates, inventory quantity, phone number and brand. |
| [9](sql/phase-9.sql) | Give a reporting role read access | Creates a demonstration role and grants table selection. |
| [10](sql/phase-10.sql) | Track model brands as rows change | Uses insert and update triggers to maintain a brand log. |

## Set up a local example

Run the first command from a role allowed to create databases. Phase 2 creates `irankhodro` and switches the current psql session to that database before creating the tables.

```powershell
psql -U postgres -d postgres -v ON_ERROR_STOP=1 -f sql/phase-2.sql
psql -U postgres -d irankhodro -v ON_ERROR_STOP=1 -f sql/phase-3.sql
psql -U postgres -d irankhodro -v ON_ERROR_STOP=1 -f sql/phase-5.sql
```

Phase 3 loads the coursework data. Phase 5 creates views for supplier inventory, customer orders and car models and then runs example queries.

## Sample results from the seed data

The car-order view joins each car order to its vehicle and model. Group by brand and model to inspect the order mix without projecting customer columns.

```sql
SELECT brand, name_model, COUNT(*) AS car_orders
FROM customer_orders_cars
GROUP BY brand, name_model
ORDER BY brand, name_model;
```

| Brand | Model | Car orders |
| --- | --- | ---: |
| pejo | tip5 | 2 |
| pejo | tip6 | 2 |
| pride | sx | 2 |

A part order has a quantity. Summing `number` gives ordered units, while counting rows gives the number of order records.

```sql
SELECT id_piece, name_piece, SUM(number) AS units_ordered
FROM customer_orders_pieces
GROUP BY id_piece, name_piece
ORDER BY id_piece;
```

| Part ID | Part | Units ordered |
| ---: | --- | ---: |
| 1 | cheragh tormoz | 3 |
| 2 | lent tormoz | 8 |
| 4 | lastic | 4 |
| 7 | safhe klaj | 2 |
| 8 | disc | 1 |

Both tables were reproduced by running phases 2, 3 and 5 in an isolated PostgreSQL-compatible PGlite instance using the bundled rows.

| Phases | What to inspect |
| --- | --- |
| [2](sql/phase-2.sql)–[3](sql/phase-3.sql) | Table definitions, foreign keys and seed rows |
| [4](sql/phase-4.sql)–[5](sql/phase-5.sql) | An address-cleanup trigger and views for inventory, orders and car models |
| [6](sql/phase-6.sql)–[8](sql/phase-8.sql) | Data mutations, reporting queries and indexes on supply dates, inventory, phone numbers and brands |
| [9](sql/phase-9.sql)–[10](sql/phase-10.sql) | A read-only demo role and routines that maintain a brand table |

Several scripts contain example mutations. Use a disposable development database when exploring them. Phase 9 expects the local psql variable `portfolio_reader_password` for the read-only demonstration role.
