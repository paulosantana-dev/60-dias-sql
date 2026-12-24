# 60 Dias de SQL — Rumo à Engenharia de Dados

Jornada prática de 60 dias focada em **SQL analítico**, **modelagem dimensional** e **performance/qualidade de dados**, usando um servidor **PostgreSQL 18** dedicado no homelab Proxmox (`sql-lab`).

- **Ritmo:** mínimo viável de **20 min/dia**, máximo até aguentar.
- **Ferramentas:** **DBeaver** (exploração visual da base) + **VS Code** (queries versionadas).

## Estrutura

- `dias/` — queries e respostas dos desafios diários (`dia_01.sql`, `dia_02.sql`, ...)
- `staging/` — views/tabelas de limpeza e padronização (camada `staging`)
- `marts/` — modelos dimensionais / Star Schema (camada `marts`)
- `notas/` — anotações, aprendizados, armadilhas de negócio e benchmarks

## Ambiente (`sql-lab` — Proxmox LXC)

- **Host:** `192.168.18.130`
- **Porta:** `5432`
- **Banco:** `sql_lab`
- **Usuário:** `paulo` *(senha fora do repositório)*
- **Schema inicial:** `raw` (Olist Brazilian E-Commerce — 9 tabelas, ~1,55M linhas)

### Tabelas em `raw.*`

| Tabela | Linhas |
| :--- | ---: |
| `raw.geolocation` | 1.000.163 |
| `raw.order_items` | 112.650 |
| `raw.order_payments` | 103.886 |
| `raw.customers` | 99.441 |
| `raw.orders` | 99.441 |
| `raw.order_reviews` | 99.224 |
| `raw.products` | 32.951 |
| `raw.sellers` | 3.095 |
| `raw.category_translation` | 71 |

## Fases

1. **Dias 1–15:** SQL analítico sólido & granularidade (evitar *fan-out* em JOINs)
2. **Dias 16–30:** SQL avançado (CTEs, Window Functions, cohort/retenção, RFM, SLA, conciliação)
3. **Dias 31–45:** Modelagem (`raw` → `staging` → `marts`, Star Schema, SCD Type 2)
4. **Dias 46–60:** Escala, performance e qualidade (base de milhões de linhas, `EXPLAIN ANALYZE`, índices, particionamento)
