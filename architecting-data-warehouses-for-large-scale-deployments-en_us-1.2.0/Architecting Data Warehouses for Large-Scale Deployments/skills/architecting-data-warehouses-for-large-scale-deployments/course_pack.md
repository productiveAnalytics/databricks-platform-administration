# Course Pack — Architecting Data Warehouses For Large Scale Deployments

> STATUS: VETTED (auto-generated from the course structure on 2026-02-19)

This pack is the structural ground truth for the Teaching Assistant: what is taught,
in what order, in which notebook, and what is explicitly out of scope. Pair it with
`links.md` (doc paths), `faq.md` (Q&A), `misconceptions.md`, and `best_practices.md`.

**Level:** Advanced / instructor-led. **Cloud of record for this build:** AWS
(all doc paths in `links.md` are cloud-prefix-relative so Azure and GCP learners are covered).
**Primary compute:** Serverless SQL warehouse (`shared_warehouse`) for the SQL demos/labs;
Serverless notebook compute for `0 - Required Setup` and the Section 4 bundle demo.

---

## 1. Concept map in teaching order

### Front matter — `AGENDA`, `PREREQUISITES`, `LAB_ENVIRONMENT_OVERVIEW`, `0 - Required Setup`
**Objectives**
- Frame the course as **architecture and administration**, not SQL or Delta Lake fundamentals.
- Confirm prerequisite knowledge: serverless SQL warehousing, Unity Catalog fundamentals,
  Delta Lake essentials, cloud infrastructure (object storage, networking, IAM),
  data warehousing concepts (dimensional modeling, medallion, SCD), basic workspace admin.
- Establish the lab environment: learner catalog (Vocareum `labuser12345` or self-created
  `labuser_<username>`), schemas `bakehouse_incoming`, `bronze`, `silver`, `gold`,
  volume `bakehouse_incoming.landing_zone`, staged CDC/DQ files under `landing_zone/_staging`.
- Run `0 - Required Setup` **once** on Serverless notebook compute (~1–2 min) before any lab.

### Section 1 — Ingestion and storage architecture at scale
**Objectives**
- Define **scale** across five dimensions: concurrent queries, data volume, user base,
  latency requirements, availability requirements.
- Explain the **amplification effect**: ingestion/storage choices that are merely
  inefficient for one team become compounding cost, performance, and governance problems
  across hundreds or thousands of users.
- Design cloud storage: deliberate **bucket strategy**, consistent **path conventions**,
  **region alignment** between storage and the workspace/warehouse (latency + egress).
- Separate a **landing zone** from curated layers so ingestion failures and reprocessing
  never touch published tables.
- Choose **batch vs streaming/incremental** ingestion against freshness and latency targets;
  position **Lakeflow Connect** managed connectors vs file-based `read_files` ingestion.
- Build Bronze with `CREATE OR REFRESH STREAMING TABLE` over `STREAM read_files(...)`,
  including typed `CAST`s and lineage columns (`_metadata.file_path`, `current_timestamp()`).
- Enforce quality in Silver with `EXPECT` constraints (warn / drop / fail actions).
- Choose **streaming table vs materialized view**: streaming tables for incremental
  ingestion, materialized views for derived, recomputed business logic (Gold).
- Apply **CDC** change events (`_operation`, `_change_timestamp`) as **SCD Type 2** history
  on the Silver franchises dimension.
- Use **Lakehouse Federation** (foreign connection + foreign catalog) and **catalog
  federation** to govern and query data in place; know when to federate vs ingest.

### Section 2 — Multi-workspace and account strategy
**Objectives**
- Relate **account → workspaces → Unity Catalog metastores**; one metastore per region,
  one metastore per workspace.
- Distinguish **control plane** (Databricks-managed web app, orchestration, metadata) from
  **data plane** (compute and data), and why that split drives network/security design.
- Justify multiple workspaces only on real drivers: geographic/regulatory/compliance
  separation, hard dev/test/prod isolation, compute boundaries to avoid the **noisy
  neighbor** problem; use workspace separation **plus tagging** for cost attribution.
- Name the anti-pattern: a workspace per team or per project with no governance reason.
- Organize **catalogs** around environment, business domain / data product, and compliance
  scope — and use catalog isolation as a compliance boundary.
- Choose **sharing vs replication**; distinguish **D2D** and **D2O** Open/Delta Sharing,
  and position **Marketplace** (publish/discover data products) and **Clean Rooms**
  (collaborate without exposing raw records).

### Section 3 — Security and governance at scale
**Objectives**
- Apply the three-way **shared responsibility model**: cloud provider (infrastructure),
  Databricks (platform/control plane), customer (identity, permissions, network, classification).
- Work the three security pillars: **authentication** (SSO, federated identity),
  **authorization** (Unity Catalog grants, FGAC/ABAC), **encryption** (incl. customer-managed keys).
- Add network-level mitigations for large deployments: **Private Link**, **IP access lists**,
  **data exfiltration** controls.
- Separate the three access-control models: **RBAC** (privileges to groups, inheritance
  down catalog → schema → table), **FGAC** (row filters, column masks, dynamic views),
  **ABAC** (policies bound to **governed tags**, so one policy covers every tagged column).
- Demo: build a column mask with a SQL function branching on
  `is_account_group_member('data_admins')`, attach it with
  `ALTER TABLE ... ALTER COLUMN ... SET MASK`, verify with `DESCRIBE TABLE EXTENDED`.
- Lab: tag `phone_number` with `class.phone_number`, create a schema-level ABAC policy that
  applies `mask_phone`, and use an `EXCEPT` exclusion to exempt principals/objects.

### Section 4 — Identity, deployment automation, and monitoring
**Objectives**
- Use the three identity types — **users**, **groups**, **service principals** — created at
  the **account** level and exposed to workspaces via **identity federation**.
- Provision with **SSO** (SAML 2.0 / OIDC) and **SCIM** / automatic identity management;
  grant to **groups**, never individuals; run automation as **service principals**;
  prefer short-lived **OAuth** over long-lived PATs.
- Declare infrastructure as code with **Declarative Automation Bundles (DABs)**: a
  `databricks.yml` beside the source declaring a pipeline, a Lakeflow Job, and a SQL alert,
  parameterized with `${var.catalog}`, `${var.warehouse_id}`, `${bundle.target}`.
- Drive the bundle with the Databricks CLI: `validate`, `deploy`, `run`, `destroy`;
  combine with **Git folders** and a CI/CD workflow for promotion.
- Monitor on **system tables** as the foundation — `system.access.audit` (who did what) and
  `system.billing.usage` (DBU consumption, chargeback) — plus serverless warehouse audit
  events, verbose audit logging, pipeline event logs via `event_log()`, cluster log delivery,
  and Data profiling quality monitors; act through **SQL alerts**, AI/BI dashboards,
  **budget policies**, and external SIEM/APM.

---

## 2. Where each topic is taught

| Concept | Module | Self-paced equivalent |
|---|---|---|
| Prerequisites and course scope | `AGENDA`, `PREREQUISITES` | Databricks Academy learning paths named in `PREREQUISITES` |
| Lab catalog/schema/volume layout | `LAB_ENVIRONMENT_OVERVIEW`, `0 - Required Setup` | Unity Catalog fundamentals (self-paced) |
| Five dimensions of scale; amplification effect | Section 1 — scale framing lecture | Data warehousing on Databricks (self-paced) |
| Bucket strategy, path conventions, region alignment | Section 1 — storage and landing zones lecture | Databricks documentation: cloud storage and external locations |
| Landing zone separation from curated layers | Section 1 — storage and landing zones lecture | Medallion architecture guidance in Databricks docs |
| Batch vs streaming/incremental ingestion; Lakeflow Connect | Section 1 — ingestion patterns lecture | Data ingestion with Lakeflow Connect (self-paced) |
| Streaming tables, `STREAM read_files`, lineage columns | Section 1 — pipeline demo (1.3) | Build data pipelines with Lakeflow Declarative Pipelines (self-paced) |
| `EXPECT` data quality constraints | Section 1 — pipeline demo (1.3), lab (1.4) | Lakeflow Declarative Pipelines expectations docs |
| Streaming table vs materialized view | Section 1 — pipeline demo (1.3) | Lakeflow Declarative Pipelines (self-paced) |
| CDC change events and SCD Type 2 | Section 1 — pipeline demo (1.3) | Delta Lake / dimensional modeling (self-paced) |
| Pipeline execution model (notebook as pipeline source) | Section 1 — demo (1.3) and lab (1.4) | Lakeflow Declarative Pipelines UI docs |
| Lakehouse Federation vs catalog federation; pushdown | Section 1 — federation lecture | Lakehouse Federation docs |
| Account, workspace, metastore hierarchy | Section 2 — account hierarchy lecture | Unity Catalog fundamentals (self-paced) |
| Control plane vs data plane | Section 2 — account hierarchy lecture | Databricks architecture overview docs |
| Multi-workspace drivers and anti-patterns; noisy neighbor | Section 2 — multi-workspace strategy lecture | Databricks platform administration (self-paced) |
| Catalog organization at scale; catalog as compliance boundary | Section 2 / Section 3 — catalog organization lecture | Unity Catalog best practices docs |
| Sharing vs replication; D2D and D2O; Marketplace; Clean Rooms | Section 2 — data sharing lecture | Delta Sharing (self-paced) |
| Shared responsibility model; auth / authz / encryption pillars | Section 3 — security lecture | Databricks security and compliance docs |
| Private Link, IP access lists, exfiltration controls | Section 3 — security lecture (discussion only) | Cloud-specific networking docs |
| RBAC, inheritance, grants to groups | Section 3 — access control models lecture | Unity Catalog fundamentals (self-paced) |
| FGAC: row filters, column masks, dynamic views | Section 3 — FGAC demo (3.3) | Row filters and column masks docs |
| ABAC: governed tags, schema policies, `EXCEPT` | Section 3 — ABAC lab (3.4) | ABAC in Unity Catalog docs |
| Identity types, identity federation, SSO, SCIM, OAuth vs PAT | Section 4 — identity and administration lecture | Databricks platform administration (self-paced) |
| DABs, `databricks.yml`, variables, targets | Section 4 — DAB demo (4.3) | Databricks Asset/Automation Bundles docs |
| Databricks CLI `validate`/`deploy`/`run`/`destroy` | Section 4 — DAB demo (4.3) | Databricks CLI docs |
| Git folders and CI/CD promotion | Section 4 — DABs and GitOps lecture | DevOps on Databricks (self-paced) |
| System tables, audit, billing, alerts, budget policies | Section 4 — monitoring lecture | System tables and observability docs |

---

## 3. Notebook list (teaching order)

1. `AGENDA` — course flow, section durations, delivery expectations.
2. `PREREQUISITES` — required prior knowledge and pointer courses.
3. `LAB_ENVIRONMENT_OVERVIEW` — catalog/schema/volume layout, Vocareum vs self-created catalog.
4. `0 - Required Setup` — one-time setup on Serverless notebook compute: catalog validation,
   `bakehouse_incoming` / `bronze` / `silver` / `gold` schemas, `landing_zone` volume,
   `samples.bakehouse` export to CSV, staged CDC and data-quality files.
5. Section 1 — scale definition and the amplification effect (lecture).
6. Section 1 — cloud storage architecture and landing zone design (lecture).
7. Section 1 — ingestion patterns: batch, streaming, Lakeflow Connect, `read_files` (lecture).
8. Section 1 — **demo (1.3)**: end-to-end Bronze/Silver/Gold Spark Declarative Pipeline with
   streaming tables, `EXPECT` constraints, materialized views, CDC → SCD Type 2.
9. Section 1 — **lab (1.4)**: `<FILL_IN>` version of the pipeline, run from the Lakeflow UI.
10. Section 1 — Lakehouse Federation and catalog federation (lecture).
11. Section 2 — account, workspace, and metastore hierarchy; control plane vs data plane (lecture).
12. Section 2 — multi-workspace strategy: valid drivers, anti-patterns, tagging for chargeback (lecture).
13. Section 2 — catalog organization at scale and isolation boundaries (lecture).
14. Section 2 — data sharing vs replication: D2D, D2O, Marketplace, Clean Rooms (lecture).
15. Section 3 — shared responsibility model and the three security pillars (lecture).
16. Section 3 — network security for large deployments: Private Link, IP access lists, exfiltration (lecture).
17. Section 3 — access control models: RBAC, FGAC, ABAC (lecture).
18. Section 3 — **demo (3.3)**: column mask on `silver.customers.email_address` with
    `is_account_group_member('data_admins')`, verified via `DESCRIBE TABLE EXTENDED`.
19. Section 3 — **lab (3.4)**: `mask_phone`, `class.phone_number` governed tag, schema ABAC
    policy with `EXCEPT`, plus ordered cleanup (`DROP POLICY` → `UNSET TAGS` → `DROP FUNCTION`).
20. Section 4 — identity types, identity federation, SSO/SCIM, service principals, OAuth (lecture).
21. Section 4 — deployment automation: DABs, Git folders, CI/CD promotion (lecture).
22. Section 4 — **demo (4.3)**: `4.3 DAB Demo/` bundle (`databricks.yml` + `src/bakehouse_pipeline.sql`)
    declaring `bakehouse-pipeline`, `bakehouse-pipeline-job`, `low-daily-revenue-alert`;
    CLI `validate` → `deploy` → `run` → `destroy`.
23. Section 4 — monitoring and observability: system tables, audit logs, event logs, alerts,
    budget policies (lecture).
24. Section 4 — wrap-up, next steps, and reference links.
25. Classroom-setup and `Includes/` utilities — boilerplate, not taught.

> Numbering follows the notebook ordering in the course folder. Section titles are
> abbreviated here; the TA should answer by **concept**, and name the section/demo/lab
> number (e.g. "the 1.3 demo", "the 3.4 lab") rather than a filename when guiding learners.

---

## 4. Scope

**In scope:** ingestion and storage architecture at scale, landing-zone and declarative
pipeline design (streaming tables, materialized views, expectations, CDC/SCD2), Lakehouse
Federation, account/workspace/metastore strategy, catalog organization, data sharing vs
replication, security and shared responsibility, RBAC/FGAC/ABAC, identity administration,
DABs and GitOps, and monitoring with system tables. **Out of scope:** SQL and Delta Lake
fundamentals, serverless SQL warehouse basics, deep query/performance tuning, dashboard and
BI authoring, and ML/GenAI workloads. SSO, SCIM, Private Link, customer-managed keys, and
account-level budget policies are **discussed, not configured** — they require account admin
access the lab environment does not grant; route those to the per-cloud documentation and a
"verify in your own workspace" list.

---

## 5. Sealed solutions

Graded lab answers are **sealed**. The TA must never paste a completed solution for the
1.4 pipeline `<FILL_IN>` blanks, the 3.4 ABAC policy statements, or the 4.3 bundle YAML.
Reason: these are the assessed artifacts of the course — handing over the finished code
removes the exact reasoning (choosing `STREAM read_files` options and `CAST` types, deciding
what the governed tag must cover, parameterizing a bundle per target) that the lab exists to
build, and it makes a learner's apparent success untraceable to their own understanding.

Instead, the TA responds with a **hint ladder**, one rung at a time, stopping as soon as the
learner is unblocked:
1. Name the concept and where it was taught ("this is the same `STREAM read_files(...)` call
   shown in the 1.3 demo").
2. Point at the specific decision to make (which `format`/`header` options, which column to tag).
3. Describe the shape of the answer in words, or quote the **documentation** syntax — never the
   learner's completed cell.
4. Suggest a diagnostic the learner runs themselves (`SELECT current_user()`,
   `DESCRIBE TABLE EXTENDED silver.customers`, the pipeline's data quality metrics).

Demo notebooks (1.3, 3.3, 4.3) are instructional, not graded: the TA may explain and quote
their code, because the course already shows it. Labs (1.4, 3.4) stay sealed.
