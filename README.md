
# dbt-analytics

> 🚧 **In progress** — check back for updates as this builds out.

A data modeling project using dbt and DuckDB. Covers the full modern analytics engineering workflow: raw source data → cleaned staging models → business-ready marts, with tests and auto-generated documentation throughout.

---

## What this project covers

- **Staging layer** — typed, renamed, and cleaned source data
- **Mart layer** — business-level fact and dimension tables
- **dbt tests** — not_null, unique, accepted_values on key columns
- **dbt docs** — auto-generated lineage graph and column-level documentation

## Stack

| Tool | Role |
|---|---|
| dbt Core | Transformation and modeling |
| DuckDB | Local analytical database (zero setup) |
| SQL | Query logic |
| Git | Version control |

## Project structure

```
dbt-analytics/
├── models/
│   ├── staging/        # cleaned source models
│   └── marts/          # business-ready tables
├── tests/              # custom data tests
├── seeds/              # static reference data
└── dbt_project.yml
```

## Status

- [ ] Dataset selected and loaded
- [ ] Staging models complete
- [ ] Mart models complete
- [ ] dbt tests passing
- [ ] Docs generated and screenshotted

---

*Part of my data engineering portfolio — see [github.com/amritperera](https://github.com/amritperera) for more.*
    
