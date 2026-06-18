# dbt-analytics

A data modeling project using dbt and DuckDB built on NASA's public meteorite
landings dataset (45,716 records). Covers the full modern analytics engineering
workflow: raw source data → cleaned staging models → business-ready marts, with
tests and auto-generated documentation throughout.

---

## Lineage Graph

![Lineage Graph](lineage_graph.png)

---

## Models

### Staging
| Model | Description |
|---|---|
| `stg_meteorite_landings` | Cleaned and typed source data — 45,716 records |

### Marts
| Model | Description |
|---|---|
| `fct_meteorite_landings` | Business-ready fact table with size category and era fields |
| `dim_classifications` | Summary statistics grouped by meteorite classification type |
| `fct_landings_by_era` | Aggregated counts and mass stats by historical era and size |

---

## Key findings

- **L chondrites** are the most common meteorite classification by far
- The majority of recorded landings are **Found** rather than witnessed falling
- **Large meteorites (10kg+)** are disproportionately represented in pre-1900 records
- Modern era (2000+) shows a spike in total recorded landings driven by improved
  detection and Antarctic search programs

---

## Stack

| Tool | Role |
|---|---|
| dbt Core 1.11 | Transformation and modeling |
| DuckDB | Local analytical database (zero setup) |
| SQL | Query logic |
| Git + GitHub | Version control |

## Project structure
dbt-analytics/

├── models/

│   ├── staging/

│   │   ├── sources.yml

│   │   ├── stg_meteorite_landings.yml

│   │   └── stg_meteorite_landings.sql

│   └── marts/

│       ├── schema.yml

│       ├── fct_meteorite_landings.sql

│       ├── dim_classifications.sql

│       └── fct_landings_by_era.sql

├── seeds/

│   └── meteorite_landings.csv

└── dbt_project.yml

## Tests

13/13 passing across all models covering uniqueness, nullability,
and accepted value constraints.

## Status

- [x] Dataset selected and loaded (45,716 NASA meteorite records)
- [x] Staging models complete
- [x] Mart models complete (3 marts)
- [x] dbt tests passing (13/13)
- [x] Docs generated and lineage graph captured

---

*Part of my data engineering portfolio — see
[github.com/amritperera](https://github.com/amritperera) for more.*