# dbt-analytics

A data modeling project using dbt and DuckDB built on NASA's public meteorite 
landings dataset (45,716 records). Covers the full modern analytics engineering 
workflow: raw source data → cleaned staging models → business-ready marts, with 
tests and auto-generated documentation throughout.

---

## Lineage Graph

![Lineage Graph](lineage_graph.png)

---

## What this project covers

- **Staging layer** — typed, renamed, and cleaned source data
- **Mart layer** — business-level fact table with derived fields (size category, era)
- **dbt tests** — not_null, unique, accepted_values on key columns
- **dbt docs** — auto-generated lineage graph and column-level documentation

## Stack

| Tool | Role |
|---|---|
| dbt Core 1.11 | Transformation and modeling |
| DuckDB | Local analytical database (zero setup) |
| SQL | Query logic |
| Git | Version control |

## Project structure    

dbt-analytics/

├── models/

│   ├── staging/

│   │   ├── sources.yml

│   │   ├── stg_meteorite_landings.yml

│   │   └── stg_meteorite_landings.sql

│   └── marts/

│       └── fct_meteorite_landings.sql

├── seeds/

│   └── meteorite_landings.csv

└── dbt_project.yml

## Key modeling decisions

- Null IDs filtered out at staging to ensure referential integrity
- Mass converted from grams to kg as a derived field in the mart
- Meteorites categorized by size (Micro / Small / Medium / Large)
- Landings grouped into historical eras for trend analysis
- Year capped at 2026 to exclude data entry errors

## Status

- [x] Dataset selected and loaded (45,716 NASA meteorite records)
- [x] Staging models complete
- [x] Mart models complete
- [x] dbt tests passing (4/4)
- [x] Docs generated and lineage graph captured

---

*Part of my data engineering portfolio — see 
[github.com/amritperera](https://github.com/amritperera) for more.*